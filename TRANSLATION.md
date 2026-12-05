# Tiến độ Việt hóa – Cài App Không Chứng Chỉ

**Mức độ:** B1 (UI + hướng dẫn + thông báo chính)  
**Chiến lược:** Bản Việt hóa độc lập

## Trạng thái hiện tại

| Phần | Trạng thái | Ghi chú |
|------|----------|--------|
| `install.sh` | ✅ Hoàn thành | Thông báo tiếng Việt |
| README | ✅ Hoàn thành | |
| Hướng dẫn Pairing | 🔄 Đang làm | Ưu tiên cao |
| Tab Install | 🔄 Đang làm | |
| Tab My apps | ⏳ Chưa | |
| Tab Tools | ⏳ Chưa | |
| Settings / About | ⏳ Chưa | |
| Thông báo lỗi chính | 🔄 Đang làm | |
| Toàn bộ `web.html` + `app.py` | ⏳ Chưa | |

## Chuỗi ưu tiên cao (đã dịch)

### Hướng dẫn Pairing
- "Tap Start pairing, then open Settings › Privacy & Security › Developer Mode."  
  → "Nhấn **Bắt đầu ghép nối**, sau đó mở **Cài đặt → Quyền riêng tư & Bảo mật → Chế độ Nhà phát triển**."

- "Tap Pair with siboot at the bottom."  
  → "Nhấn **Ghép nối với siboot** ở phía dưới."

- "Enter your passcode, then siboot's code."  
  → "Nhập mật mã của bạn, sau đó nhập mã 6 số của siboot."

- "Come back to %s."  
  → "Quay lại %s."

- "No Developer Mode in Settings? It appears once pairing starts."  
  → "Không thấy Chế độ Nhà phát triển? Nó sẽ xuất hiện khi quá trình ghép nối bắt đầu."

- "A Picture in Picture keeps siboot running while you're in Settings, and shows the code."  
  → "Hình ảnh trong hình (PiP) giúp siboot tiếp tục chạy khi bạn đang ở Cài đặt và hiển thị mã."

### Thông báo quan trọng
- "Sign in to Apple ID" → "Đăng nhập Apple ID"
- "Install" → "Cài đặt"
- "Install it" → "Cài đặt"
- "Finish setup" → "Hoàn tất thiết lập"
- "Continue" → "Tiếp tục"
- "Cancelled." → "Đã hủy."
- "Connect LocalDevVPN" → "Kết nối LocalDevVPN"
- "Join Wi-Fi." → "Hãy kết nối Wi-Fi."
- "Open LocalDevVPN and tap Connect." → "Mở LocalDevVPN và nhấn Kết nối."
- "Checking Wi-Fi and LocalDevVPN" → "Đang kiểm tra Wi-Fi và LocalDevVPN"
- "Downloading %d of %d MB" → "Đang tải %d / %d MB"
- "Installing" → "Đang cài đặt"
- "A free Apple ID gets 10 App IDs a week, one per app."  
  → "Apple ID miễn phí được 10 App ID mỗi tuần, mỗi app dùng 1 cái."
- "Free teams' apps last 7 days, paid teams' a year."  
  → "App của nhóm miễn phí kéo dài 7 ngày, nhóm trả phí kéo dài 1 năm."
- "Out of App IDs" → "Hết App ID"
- "Apple won't sign for this Apple ID" → "Apple không ký cho Apple ID này"
- "Developer Mode is off." → "Chế độ Nhà phát triển đang tắt."
- "Developer Mode is already on." → "Chế độ Nhà phát triển đã bật."

### Tab chính (dự kiến)
- Install → Cài đặt
- My apps → Ứng dụng của tôi
- Tools → Công cụ
- About → Giới thiệu
- Settings → Cài đặt
- Refresh → Gia hạn
- Start pairing → Bắt đầu ghép nối
- Quit siboot → Thoát siboot

## Ghi chú kỹ thuật

Hiện tại `install.sh` vẫn tải bản gốc từ FrizzleM vì chưa có bản build đã Việt hóa.  
Khi Việt hóa xong các chuỗi chính trong `web.html` và `app.py`, sẽ build lại `siboot.zip` và chuyển nguồn tải về repo này.
