# quocchienn — Cài App Không Chứng Chỉ

Bản Việt hóa độc lập của [siboot](https://github.com/FrizzleM/siboot).

Cài **SideInstaller**, **SideStore**, **LiveContainer**, **AltStore**, **Madeira** hoặc mọi file **IPA** trên iPhone, trong **a-Shell**.

| | |
|---|---|
| Lệnh | `quocchienn` |
| Telegram | [@quocchienn](https://t.me/quocchienn) |
| Kênh | [t.me/shadowrocketunlockproappss](https://t.me/shadowrocketunlockproappss) |
| Nhóm chat | [t.me/shadowrocketunlockproapps](https://t.me/shadowrocketunlockproapps) |
| YouTube | [@quocchienn](https://youtube.com/@quocchienn) |

---

## Tương thích iOS

| iOS | Trạng thái | Cách ghép nối |
|-----|------------|----------------|
| **27+** | ✅ Khuyến nghị | Ghép ngay trên máy (không cần máy tính) |
| **18** | ⚠️ Hỗ trợ qua import | Máy tính 1 lần: **idevice_pair → Remote pairing** → Import trong app |
| **26.4 – 26.x** | ⚠️ Thử nghiệm | **Remote pairing** file → Import |
| **17.4 – 17.x / 19–26.3** | ⚠️ Thử nghiệm | Ưu tiên **Remote pairing**; file Lockdown thường không đủ cho engine này |
| **Dưới 17.4** | ❌ Không hỗ trợ | — |

Engine dùng **Remote Pairing (RPPairing)**. Trên **iOS 18** không tự pair như iOS 27; bắt buộc có file Remote Pairing từ máy tính.

---

## Yêu cầu

- iPhone / iPad **iOS 17.4+** (iOS 18: import Remote Pairing; iOS 27+: tốt nhất)
- Wi‑Fi + **LocalDevVPN** (Connect)
- [a-Shell](https://apps.apple.com/app/id1473805438) hoặc a-Shell mini
- Apple ID

---

## Cài đặt

```sh
curl -fsSL https://raw.githubusercontent.com/severlukacu-dotcom/Install-App-Without-Certificate/main/install.sh | sh
```

Lần sau:

```sh
quocchienn
```

---

## iOS 18 — từng bước

1. Cài **LocalDevVPN**, bật Connect; mở **a-Shell**, cài quocchienn như trên.
2. Trên **máy tính**, cắm iPhone, mở **idevice_pair**:
   - Chọn máy → **Remote pairing** → Create → Save file `.plist`
3. Gửi file sang iPhone (AirDrop / Files).
4. Trong quocchienn: **Công cụ → Ghép nối → Import pairing file**.
5. Cài app bình thường trên tab Cài.

Nếu import báo file **Lockdown**: tạo lại và chọn đúng **Remote pairing** (không phải Lockdown).

---

## iOS 27+

**Công cụ → Ghép nối → Bắt đầu ghép nối**, làm theo mã 6 số trong Cài đặt.

---

## Lệnh

| Lệnh | Mô tả |
|------|--------|
| `quocchienn` | Mở app |
| `siboot refresh` | Gia hạn app (~7 ngày với Apple ID free) |
| `siboot log` | Nhật ký |

---

## Lưu ý

- Mỗi lần đổi `ashell/bin/siboot.zip` trên GitHub phải cập nhật `SHA256=` trong `install.sh`.
- Giữ a-Shell mở khi đang cài.
- Bản độc lập, không auto-update từ upstream FrizzleM.

## Nguồn

Dựa trên [FrizzleM/siboot](https://github.com/FrizzleM/siboot).
