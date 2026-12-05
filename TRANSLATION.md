# Tiến độ Việt hóa – Cài App Không Chứng Chỉ

**Mức độ:** B1 (UI + hướng dẫn + thông báo chính)  
**Chiến lược:** Bản Việt hóa độc lập  
**Cập nhật:** 2026-12-05

## Trạng thái

| Phần | Trạng thái |
|------|----------|
| `install.sh` | ✅ Hoàn thành |
| README | ✅ Hoàn thành |
| Hướng dẫn Pairing | ✅ Đã dịch đầy đủ |
| Thông báo quan trọng | ✅ Đã dịch phần lớn |
| Tên tab / nút chính | ✅ Đã dịch |
| Chỉnh thật `app.py` + `web.html` | 🔄 Đang chuẩn bị |
| Build `siboot.zip` bản Việt | ⏳ Chưa |

---

## 1. Hướng dẫn Pairing (ưu tiên cao nhất)

| Tiếng Anh | Tiếng Việt |
|-----------|-----------|
| Tap Start pairing, then open Settings › Privacy & Security › Developer Mode. | Nhấn **Bắt đầu ghép nối**, sau đó mở **Cài đặt → Quyền riêng tư & Bảo mật → Chế độ Nhà phát triển**. |
| Tap Pair with siboot at the bottom. | Nhấn **Ghép nối với siboot** ở phía dưới. |
| Enter your passcode, then siboot's code. | Nhập mật mã của bạn, sau đó nhập mã 6 số của siboot. |
| Come back to %s. | Quay lại %s. |
| No Developer Mode in Settings? It appears once pairing starts. | Không thấy Chế độ Nhà phát triển? Nó sẽ xuất hiện khi quá trình ghép nối bắt đầu. |
| A Picture in Picture keeps siboot running while you're in Settings, and shows the code. | Hình ảnh trong hình (PiP) giúp siboot tiếp tục chạy khi bạn đang ở Cài đặt và hiển thị mã. |
| Enter the code in Settings | Nhập mã trong Cài đặt |
| Enter the new code in Settings | Nhập mã mới trong Cài đặt |
| Start pairing | Bắt đầu ghép nối |
| Pairing | Ghép nối |

## 2. Thông báo & trạng thái quan trọng

| Tiếng Anh | Tiếng Việt |
|-----------|-----------|
| Sign in to Apple ID | Đăng nhập Apple ID |
| Install | Cài đặt |
| Install it | Cài đặt |
| Install %s | Cài đặt %s |
| Finish setup | Hoàn tất thiết lập |
| Continue | Tiếp tục |
| Cancelled. | Đã hủy. |
| Install cancelled. | Đã hủy cài đặt. |
| Connect LocalDevVPN | Kết nối LocalDevVPN |
| Connect the VPN | Kết nối VPN |
| Join Wi-Fi. | Hãy kết nối Wi-Fi. |
| Open LocalDevVPN and tap Connect. | Mở LocalDevVPN và nhấn Kết nối. |
| Checking Wi-Fi and LocalDevVPN | Đang kiểm tra Wi-Fi và LocalDevVPN |
| Downloading %d of %d MB | Đang tải %d / %d MB |
| Downloading %s · %d of %d MB | Đang tải %s · %d / %d MB |
| Installing | Đang cài đặt |
| Finding the newest %s | Đang tìm phiên bản mới nhất của %s |
| Asking Apple for %s | Đang yêu cầu Apple cấp %s |
| Checking the certificate | Đang kiểm tra chứng chỉ |
| Handing over the pairing | Đang bàn giao file ghép nối |
| Get pairing file | Lấy file ghép nối |
| Choose an IPA first. | Hãy chọn file IPA trước. |
| Come back and tap Continue. | Quay lại và nhấn Tiếp tục. |

## 3. Thông báo lỗi / giới hạn Apple ID

| Tiếng Anh | Tiếng Việt |
|-----------|-----------|
| A free Apple ID gets 10 App IDs a week, one per app. | Apple ID miễn phí được cấp 10 App ID mỗi tuần, mỗi ứng dụng dùng 1 cái. |
| Free teams' apps last 7 days, paid teams' a year. | Ứng dụng của nhóm miễn phí có hiệu lực 7 ngày, nhóm trả phí có hiệu lực 1 năm. |
| Out of App IDs | Đã hết App ID |
| Apple won't sign for this Apple ID | Apple không ký ứng dụng cho Apple ID này |
| Apple's developer services aren't available to this Apple ID. | Dịch vụ nhà phát triển của Apple không khả dụng với Apple ID này. |
| Apple wouldn't register this iPhone | Apple không đăng ký được iPhone này |
| A team can register 100 devices a year. | Một nhóm chỉ được đăng ký tối đa 100 thiết bị mỗi năm. |
| Developer Mode is off. | Chế độ Nhà phát triển đang tắt. |
| Developer Mode is already on. | Chế độ Nhà phát triển đã được bật. |
| Developer Mode is now in Settings › Privacy & Security. | Chế độ Nhà phát triển hiện nằm trong Cài đặt → Quyền riêng tư & Bảo mật. |
| Couldn't reach this iPhone (%s). Check LocalDevVPN and try again. | Không thể kết nối với iPhone này (%s). Hãy kiểm tra LocalDevVPN rồi thử lại. |

## 4. Tên tab & nút chính

| Tiếng Anh | Tiếng Việt |
|-----------|-----------|
| Install | Cài đặt |
| My apps | Ứng dụng của tôi |
| Tools | Công cụ |
| About | Giới thiệu |
| Settings | Cài đặt |
| Refresh | Gia hạn |
| Start pairing | Bắt đầu ghép nối |
| Quit siboot | Thoát siboot |
| Go to Install | Đến mục Cài đặt |
| Load apps | Tải danh sách ứng dụng |

## 5. Ghi chú kỹ thuật

- Các chuỗi trên chủ yếu nằm trong `ashell/siboot/app.py`.
- `web.html` chủ yếu nhận dữ liệu từ API và hiển thị, nên dịch ở phía Python sẽ có hiệu quả cao hơn.
- Bước tiếp theo: áp dụng các bản dịch này vào `app.py`, sau đó build lại `siboot.zip`.
