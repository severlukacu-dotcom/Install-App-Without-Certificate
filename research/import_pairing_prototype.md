# Prototype: Import Remote Pairing File

## Mục tiêu
Cho phép siboot nhận file pairing do máy tính / công cụ khác tạo (idevice_pair, StikPair, SideInstaller export…) để hỗ trợ iOS 26.4+ mà không cần tự ghép nối trên máy.

## Kết quả phân tích format

### File siboot tạo (`pairing.plist`)
```xml
public_key, private_key, identifier, alt_irk
+ peer_udid, peer_identifier, peer_name, peer_model, peer_alt_irk, peer_public_key
```

### File Remote Pairing từ bên ngoài (idevice_pair / StikPair)
```xml
public_key, private_key, identifier
(+ alt_irk tùy chọn)
```

→ **Tương thích cao**. `HostIdentity.from_dict()` và `PairingRecord.from_bytes()` đã có thể đọc được.

### File Lockdown cổ điển
Không có 3 key trên → bị từ chối rõ ràng.

## Hàm prototype đề xuất thêm vào `pairing/flow.py`

```python
def import_record(data: bytes):
    """Import a Remote Pairing file.

    Returns the PairingRecord on success.
    Raises Failed with a clear message on error.
    """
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


def import_record_from_path(path: str):
    try:
        with open(path, "rb") as f:
            data = f.read()
    except OSError as e:
        raise Failed("Không đọc được file: %s" % e)
    return import_record(data)
```

## Giới hạn hiện tại của prototype

- Chỉ hỗ trợ **Remote Pairing** (iOS 26.4+ và 27).
- Chưa hỗ trợ Lockdown (iOS 17.4–26.3).
- Chưa có giao diện (nút Import trên UI).
- Chưa test thực tế trên thiết bị với file do idevice_pair tạo.

## Bước tiếp theo nếu muốn tiếp tục

1. Thêm 2 hàm trên vào `pairing/flow.py`
2. Thêm nút / luồng "Import pairing file" trên UI (tab Tools hoặc Pairing)
3. Test với file thật từ idevice_pair (Remote pairing)
4. Xử lý trường hợp thiếu `alt_irk` và thiếu thông tin peer
