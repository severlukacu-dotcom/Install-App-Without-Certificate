# Tiến độ Việt hóa – Cài App Không Chứng Chỉ

**Phiên bản:** 2.1.0-vi  
**SHA256:** `9cd3ac62d378ad0adb2e60868cff61e8ac7a5ca40106ca31733b07b07898e57f`

## Tính năng mới

- **Import pairing file** trong Tools › Pairing
- Hỗ trợ file Remote Pairing từ idevice_pair / StikPair / SideInstaller
- (Vẫn yêu cầu iOS 26.4+ cho file Remote Pairing; iOS 27+ vẫn tự ghép nối được)

## Đã Việt hóa

- Hướng dẫn Pairing
- Một số thông báo trạng thái / lỗi
- `install.sh` tiếng Việt

## Cách cài

```sh
curl -fsSL https://raw.githubusercontent.com/severlukacu-dotcom/Install-App-Without-Certificate/main/install.sh | sh
```

Sau khi cài: mở **Tools → Pairing → Import pairing file** để chọn file `.plist`.
