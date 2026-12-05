# Tiến độ Việt hóa – Cài App Không Chứng Chỉ

**Mức độ:** B1 (UI + hướng dẫn + thông báo chính)  
**Chiến lược:** Bản Việt hóa độc lập  
**Cập nhật:** 2026-12-05

## Trạng thái

| Phần | Trạng thái |
|------|----------|
| `install.sh` | ✅ Hoàn thành |
| README | ✅ Hoàn thành |
| Hướng dẫn Pairing | ✅ Đã áp dụng vào code |
| Thông báo lỗi Apple ID | ✅ Đã áp dụng vào code |
| Một số trạng thái cài đặt | ✅ Đã áp dụng vào code |
| Tên tab / nút chính còn lại | ⏳ Chưa |
| Build `siboot.zip` bản Việt | ⏳ Chưa |

## Bản vá đã tạo

File: [`patches/app_vi.patch`](patches/app_vi.patch)

Đã thay thế các chuỗi ưu tiên cao trong `app.py`:
- Toàn bộ hướng dẫn Pairing
- Thông báo hết App ID / không ký được / đăng ký thiết bị
- Trạng thái kiểm tra Wi-Fi + LocalDevVPN
- Hướng dẫn kết nối LocalDevVPN
- Một số thông báo khác

## Cách áp dụng (khi bạn có mã nguồn đầy đủ)

```sh
# Lấy mã nguồn gốc
git clone https://github.com/FrizzleM/siboot.git
cd siboot

# Áp dụng bản vá
patch -p0 < /đường/dẫn/đến/app_vi.patch

# Sau đó build
python3 ashell/build.py
```

## Bước tiếp theo

1. Dịch thêm các chuỗi còn lại (tên tab, nút, thông báo khác)
2. Hoàn thiện bản `app.py` đã Việt hóa
3. Build `siboot.zip` và đưa lên repo này
4. Cập nhật `install.sh` để tải từ repo của bạn
