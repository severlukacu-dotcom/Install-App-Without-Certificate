"""One pairing run in a-Shell: announce siboot as a pairable host through
the ways a-Shell has (announcer.py; BariStore's docs/pairing.md) and wait for
Settings to connect. The code is made when the iPhone asks for it (after
"Pair with siboot" and the passcode), as Open Minis and rootshell did, and
shown in the page's Picture in Picture over Settings: a-Shell posts no
notifications, and the Picture in Picture is also what keeps a-Shell running
behind Settings. Up to three tries, each with a new code."""

import threading
import time

from .. import ashell, state
from ..log import line as log
from . import announcer, identity, ways

DISPLAY_NAME = "siboot"
TRIES = 3
WAIT_FOR_DEVICE = 10 * 60
# The first sends happen with a-Shell in front (the tap on Pair), where iOS
# asks for Local Network access; nothing sent by then means it was refused.
LOCAL_NETWORK_WAIT = 20
CANCELLED = "Pairing cancelled."
LOCAL_NETWORK = "%s may not use the local network: turn it on in Settings › Privacy & Security › Local Network." % \
    ashell.app_name()


def record_path():
    return state.path("pairing.plist")


def load_record():
    try:
        with open(record_path(), "rb") as f:
            return identity.PairingRecord.from_bytes(f.read())
    except OSError:
        return None


class Failed(Exception):
    pass


def run(on_event, cancelled=None):
    """Pairs; the PairingRecord. `on_event(kind, value)`: ("waiting", None),
    ("code", (code, attempt)), ("wrong", tries_left), ("paired", name),
    ("suspended", seconds): iOS stopped a-Shell that long (no Picture in
    Picture played), announced again since. `cancelled` (an Event): the
    page's Cancel, within a second."""
    done = threading.Event()
    seen = {"wrong": 0}

    def on_state(st, text):
        if st == "announcing":
            on_event("waiting", None)
        elif st == "code":
            on_event("code", (text, ann.tries))
        elif st == "wrong":
            seen["wrong"] += 1
            on_event("wrong", TRIES - seen["wrong"])
            if seen["wrong"] >= TRIES:
                done.set()
        elif st in ("paired", "failed", "stopped"):
            done.set()

    ann = announcer.Announcer(state.home(), DISPLAY_NAME, ways.DEFAULT, on_state=on_state,
                              on_log=lambda line: log("pair: %s" % line),
                              on_suspend=lambda seconds: on_event("suspended", int(seconds)))
    if not ann.start():
        raise Failed(_why(ann.error))
    try:
        started = time.monotonic()
        while not done.wait(1):
            if cancelled is not None and cancelled.is_set():
                raise Failed(CANCELLED)
            waited = time.monotonic() - started
            if waited > LOCAL_NETWORK_WAIT and ann.state == "announcing" and not ann.sent_once:
                log("pair: nothing could be sent (%s): no Local Network access" % "; ".join(
                    w.last_error for w in ann.ways if w.last_error))
                raise Failed(LOCAL_NETWORK)
            if waited > WAIT_FOR_DEVICE and ann.state == "announcing":
                raise Failed("Settings did not connect within 10 minutes")
        if ann.state == "paired" and ann.record:
            state.write_private(record_path(), ann.record.to_xml())
            on_event("paired", ann.record.peer.name)
            return ann.record
        if seen["wrong"] >= TRIES:
            raise Failed("Pairing failed after three tries")
        raise Failed(_why(ann.error) if ann.error else "pairing stopped")
    finally:
        ann.stop()


def _why(error):
    if "Wi-Fi" in error:
        return "Pairing needs Wi-Fi: join Wi-Fi and try again."
    return error


def import_record(data):
    """Import a Remote Pairing file (from idevice_pair, StikPair, SideInstaller...).

    Returns the PairingRecord on success.
    Raises Failed with a clear message on error.
    """
    import plistlib

    if not data:
        raise Failed("File rỗng / Empty file")

    try:
        d = plistlib.loads(data)
    except Exception:
        raise Failed("Không phải file plist hợp lệ / Not a valid plist")

    if not isinstance(d, dict):
        raise Failed("Định dạng plist không đúng / Invalid plist structure")

    required = ("public_key", "private_key", "identifier")
    missing = [k for k in required if k not in d]
    if missing:
        raise Failed(
            "Thiếu key bắt buộc (%s). Đây có thể là file Lockdown, "
            "không phải Remote Pairing. Hãy dùng idevice_pair chọn "
            "Remote pairing hoặc export từ StikPair/SideInstaller."
            % ", ".join(missing)
        )

    try:
        priv = bytes(d["private_key"])
        pub = bytes(d["public_key"])
    except Exception:
        raise Failed("public_key / private_key không hợp lệ")

    if len(priv) != 32 or len(pub) != 32:
        raise Failed("Độ dài key không đúng (cần 32 bytes)")

    record = identity.PairingRecord.from_bytes(data)
    if record is None:
        raise Failed("Không thể tạo PairingRecord từ file này")

    state.write_private(record_path(), record.to_xml())
    log("pair: imported external pairing file (host %s)" % record.host.identifier[:8])
    return record


def import_record_from_path(path):
    """Convenience: đọc file từ đường dẫn rồi gọi import_record."""
    try:
        with open(path, "rb") as f:
            data = f.read()
    except OSError as e:
        raise Failed("Không đọc được file: %s" % e)
    return import_record(data)
