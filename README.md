# quocchienn — Cài App Không Chứng Chỉ

Bản Việt hóa độc lập của [siboot](https://github.com/FrizzleM/siboot).

Cài **SideInstaller**, **SideStore**, **LiveContainer**, **AltStore**, **Madeira** hoặc mọi file **IPA** trên iPhone, trong **a-Shell**, không cần chứng chỉ doanh nghiệp.

| | |
|---|---|
| Lệnh | `quocchienn` |
| Telegram | [@quocchienn](https://t.me/quocchienn) |
| Kênh | [t.me/shadowrocketunlockproappss](https://t.me/shadowrocketunlockproappss) |
| Nhóm chat | [t.me/shadowrocketunlockproapps](https://t.me/shadowrocketunlockproapps) |
| YouTube | [@quocchienn](https://youtube.com/@quocchienn) |

---

## Tương thích iOS

| iOS | Trạng thái | Ghi chú |
|-----|------------|--------|
| **27+** | ✅ Khuyến nghị | Ghép nối ngay trên máy (không cần máy tính) |
| **26.4 – 26.x** | ⚠️ Thử nghiệm | Cần **Remote Pairing** file (tạo 1 lần trên máy tính) → **Import pairing file** |
| **17.4 – 26.3** | ⚠️ Thử nghiệm | Cần file pairing (Lockdown) tạo trên máy tính. Engine gốc tối ưu cho RPPairing; trên dải này nên ưu tiên SideInstaller nếu import không ổn |
| **Dưới 17.4** | ❌ Không hỗ trợ | Dùng công cụ khác |

**Lưu ý thẳng thắn:** lõi kỹ thuật kế thừa siboot (Remote Pairing / RPPairing). Tự ghép nối không máy tính ổn định nhất trên **iOS 27+**. iOS 17.4–26.x phụ thuộc file pairing import; không phải mọi máy/mọi file đều thành công.

---

## Yêu cầu

- iPhone / iPad **iOS 17.4 trở lên** (27+ là tốt nhất)
- Wi‑Fi
- [a-Shell](https://apps.apple.com/app/id1473805438) hoặc [a-Shell mini](https://apps.apple.com/app/id1543537943) (miễn phí)
- LocalDevVPN (miễn phí) — bật **Connect**
- Apple ID (tài khoản miễn phí dùng được; app khoảng 7 ngày, cần refresh)

---

## Cài đặt

1. Bật **Chế độ Nhà phát triển** (Cài đặt → Quyền riêng tư và Bảo mật), khởi động lại nếu được hỏi.
2. Mở **LocalDevVPN** → **Connect**.
3. Mở **a-Shell**, dán lệnh rồi Return:

```sh
curl -fsSL https://raw.githubusercontent.com/severlukacu-dotcom/Install-App-Without-Certificate/main/install.sh | sh
```

4. Lần sau chỉ cần:

```sh
quocchienn
```

(`siboot` vẫn chạy được để tương thích.)

---

## Ghép nối (Pairing)

### iOS 27+

Trong app: **Công cụ → Ghép nối → Bắt đầu ghép nối**, làm theo hướng dẫn (mã 6 số trong Cài đặt).

### iOS 17.4 – 26.x (cần máy tính 1 lần)

1. Trên máy tính, dùng **idevice_pair** (hoặc công cụ tương đương):
   - **iOS 26.4+:** chọn **Remote pairing**
   - **iOS 17.4 – 26.3:** file pairing chuẩn (Lockdown) — chỉ import Remote có thể không đủ
2. Lưu file `.plist`, gửi sang iPhone (AirDrop / Files).
3. Trong **quocchienn**: **Công cụ → Ghép nối → Import pairing file**.

---

## Lệnh hữu ích

| Lệnh | Mô tả |
|------|--------|
| `quocchienn` | Mở giao diện |
| `siboot refresh` | Gia hạn app đã cài (Apple ID free khoảng 7 ngày) |
| `siboot log` | Xem nhật ký khi lỗi |
| `siboot --version` | Phiên bản |

Cập nhật trong app (Check for updates) **đã tắt** trên bản này để không ghi đè bản Việt hóa. Cài lại bằng lệnh curl ở trên khi có bản mới trên repo.

---

## Tạo Shortcut iOS

1. App **Phím tắt** → **+** → thêm thao tác chạy lệnh a-Shell (hoặc mở a-Shell).
2. Lệnh: `quocchienn`
3. Đặt tên, thêm ra Màn hình chính.

Trong app (tab Giới thiệu) cũng có nút **Sao chép lệnh**.

---

## Lưu ý

- Chỉ cài từ repo này; kiểm tra SHA256 trong `install.sh`.
- Apple ID chỉ dùng để ký app trên máy; không gửi về server của bản này.
- Giữ **a-Shell** mở khi đang cài — iOS dừng app nền.
- Bản này **độc lập**, không đồng bộ tự động với upstream FrizzleM.

---

## Nguồn và giấy phép

Dựa trên [FrizzleM/siboot](https://github.com/FrizzleM/siboot). Giữ giấy phép và ghi công bản gốc. Giao diện / thông báo / hướng dẫn tiếng Việt và branding **quocchienn** do repo này duy trì.
