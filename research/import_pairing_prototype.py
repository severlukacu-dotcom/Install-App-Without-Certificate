"""
Prototype: Import Remote Pairing file vào siboot.
Chạy thử: python3 research/import_pairing_prototype.py
"""

import plistlib

class HostIdentity:
    def __init__(self, seed, identifier, alt_irk):
        self.seed = seed
        self.identifier = identifier
        self.alt_irk = alt_irk

    @classmethod
    def from_dict(cls, d):
        try:
            seed = bytes(d["private_key"])
            identifier = d["identifier"]
        except (KeyError, TypeError):
            return None
        if len(seed) != 32:
            return None
        irk = bytes(d.get("alt_irk") or b"\x00" * 16)
        return cls(seed, identifier, irk)


class Peer:
    def __init__(self, udid="", identifier="", name="", model="", alt_irk=b"", public_key=b""):
        self.udid = udid
        self.identifier = identifier
        self.name = name
        self.model = model
        self.alt_irk = alt_irk
        self.public_key = public_key


class PairingRecord:
    def __init__(self, host, peer):
        self.host = host
        self.peer = peer

    @classmethod
    def from_bytes(cls, data):
        try:
            d = plistlib.loads(data)
        except Exception:
            return None
        if not isinstance(d, dict):
            return None
        host = HostIdentity.from_dict(d)
        if host is None:
            return None
        text = lambda k: d.get(k) if isinstance(d.get(k), str) else ""
        raw = lambda k: bytes(d.get(k)) if isinstance(d.get(k), (bytes, bytearray)) else b""
        return cls(host, Peer(
            text("peer_udid"), text("peer_identifier"), text("peer_name"),
            text("peer_model"), raw("peer_alt_irk"), raw("peer_public_key")
        ))


def validate_and_import(data: bytes):
    if not data:
        return False, "File rỗng", None

    try:
        d = plistlib.loads(data)
    except Exception as e:
        return False, f"Không phải file plist hợp lệ: {e}", None

    if not isinstance(d, dict):
        return False, "Plist không phải dạng dictionary", None

    required = ["public_key", "private_key", "identifier"]
    missing = [k for k in required if k not in d]
    if missing:
        return False, f"Thiếu key bắt buộc: {', '.join(missing)} (có thể là file Lockdown)", None

    try:
        priv = bytes(d["private_key"])
        pub = bytes(d["public_key"])
    except Exception:
        return False, "public_key hoặc private_key không phải dạng data", None

    if len(priv) != 32:
        return False, f"private_key phải dài 32 bytes (hiện tại {len(priv)})", None
    if len(pub) != 32:
        return False, f"public_key phải dài 32 bytes (hiện tại {len(pub)})", None

    record = PairingRecord.from_bytes(data)
    if record is None:
        return False, "Parse được plist nhưng không tạo được PairingRecord", None

    info = {
        "identifier": record.host.identifier,
        "has_alt_irk": bool(d.get("alt_irk")),
        "peer_name": record.peer.name or "(không có)",
    }
    return True, f"Import thành công. Host ID: {info['identifier'][:8]}… | Peer: {info['peer_name']}", record


if __name__ == "__main__":
    print("=== Prototype Import Pairing File ===\n")

    good = {
        "public_key": b"\x11" * 32,
        "private_key": b"\x22" * 32,
        "identifier": "A1B2C3D4-E5F6-7890-ABCD-EF1234567890",
        "alt_irk": b"\x33" * 16,
        "peer_name": "iPhone của Test",
        "peer_udid": "00008030-001A2B3C4D5E6F70",
    }
    good_data = plistlib.dumps(good, fmt=plistlib.FMT_XML)

    bad_lockdown = {
        "DeviceCertificate": b"fake",
        "HostID": "some-host-id",
        "SystemBUID": "buid",
    }
    bad_data = plistlib.dumps(bad_lockdown, fmt=plistlib.FMT_XML)

    print("1. File Remote Pairing hợp lệ:")
    ok, msg, rec = validate_and_import(good_data)
    print(f"   → {msg}")
    print(f"   → Kết quả: {'OK' if ok else 'FAIL'}\n")

    print("2. File Lockdown (không hỗ trợ):")
    ok, msg, rec = validate_and_import(bad_data)
    print(f"   → {msg}")
    print(f"   → Kết quả: {'OK' if ok else 'FAIL'}\n")

    print("3. File rỗng:")
    ok, msg, rec = validate_and_import(b"")
    print(f"   → {msg}")
    print(f"   → Kết quả: {'OK' if ok else 'FAIL'}")
