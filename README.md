# Cài App Không Chứng Chỉ

**Bản Việt hóa độc lập của [siboot](https://github.com/FrizzleM/siboot)**

Công cụ giúp bạn cài đặt ứng dụng (SideStore, LiveContainer, SideInstaller, AltStore, Madeira hoặc bất kỳ file IPA nào) trực tiếp trên iPhone **không cần máy tính**, **không cần chứng chỉ doanh nghiệp**.

> Đây là bản Việt hóa (B1) – ưu tiên giao diện, hướng dẫn và thông báo chính.  
> Bản gốc do FrizzleM phát triển. Bản này độc lập, không đồng bộ tự động với upstream.

## Yêu cầu

- iPhone / iPad chạy **iOS 26.4 đến 27**
- Kết nối Wi-Fi
- Ứng dụng **a-Shell** hoặc **a-Shell mini** (miễn phí trên App Store)
- Ứng dụng **LocalDevVPN** (miễn phí trên App Store)
- Tài khoản Apple ID (tài khoản miễn phí vẫn dùng được)

## Cách sử dụng

1. Bật **Chế độ Nhà phát triển** (Settings → Privacy & Security → Developer Mode) rồi khởi động lại máy.
2. Mở **LocalDevVPN** và nhấn **Connect**.
3. Mở **a-Shell** (hoặc a-Shell mini), dán dòng lệnh bên dưới rồi nhấn Return:

```sh
curl -fsSL https://raw.githubusercontent.com/severlukacu-dotcom/Install-App-Without-Certificate/main/install.sh | sh
```

Script sẽ tải về, kiểm tra SHA256 và khởi chạy ứng dụng.  
Lần sau chỉ cần gõ `siboot` trong a-Shell.

### Các lệnh hữu ích

| Lệnh | Mô tả |
|------|--------|
| `quocchienn` | Mở giao diện chính |
| `siboot refresh` | Gia hạn tất cả app đã cài (rất hữu ích với Apple ID miễn phí – 7 ngày) |
| `siboot update` | Cập nhật bản mới nhất |
| `siboot log` | Xem nhật ký khi gặp lỗi |
| `siboot --version` | Xem phiên bản |

## Tiến độ Việt hóa

Xem file [TRANSLATION.md](TRANSLATION.md) để biết chi tiết tiến độ và danh sách chuỗi đã dịch.

Hiện tại phần giao diện chính vẫn đang dùng bản gốc tiếng Anh. Các chuỗi quan trọng (pairing, thông báo lỗi, tab) đang được Việt hóa dần.

## Lưu ý quan trọng

- Chỉ chạy script từ nguồn chính thức của repo này.
- Ứng dụng sẽ yêu cầu đăng nhập Apple ID. Mật khẩu chỉ gửi tới Apple, không lưu lại.
- Với Apple ID miễn phí, app chỉ có hiệu lực 7 ngày. Dùng `siboot refresh` hoặc tạo Lối tắt tự động để gia hạn.

## Nguồn gốc

Dựa trên [FrizzleM/siboot](https://github.com/FrizzleM/siboot).  
Bản Việt hóa này được duy trì độc lập.

## Giấy phép

Giữ nguyên giấy phép của bản gốc (xem repo gốc để biết chi tiết).
