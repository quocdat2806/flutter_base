# Nguồn SVG của icon

File `.svg` ở đây là nguồn để sinh `assets/svgs/<tên>.svg.vec` (app chỉ bundle `.vec`).
Thư mục này không nằm trong `flutter: assets:` nên không vào bản build.

Nguồn: bộ **Iconsax**, kiểu `linear` (npm `iconsax@0.1.1`, license MIT, https://github.com/iconsax/iconsax-npm).
Đã chỉnh: bỏ `clip-path`/`defs` thừa, `stroke="white"` → `stroke="#000000"` (màu thật do `AppSvgIcon(color:)` tô qua `ColorFilter`).

| File | Icon Iconsax |
|---|---|
| close.svg | close-circle |
| delete.svg | SVG Repo (người dùng thêm), stroke `#000000` |
| edit.svg | SVG Repo (người dùng thêm), fill `#000000` |
| eye_open.svg | eye |
| eye_close.svg | eye-slash |
| filter.svg | filter |
| fingerprint.svg | finger-scan |
| location.svg | location |
| lock.svg | lock |
| medical_records.svg | document-text |
| notifi.svg | notification |
| phone.svg | call |
| qr_code.svg | Tự vẽ theo kiểu linear (Iconsax không có biểu tượng QR): 3 ô định vị bo góc + các nét dữ liệu, stroke 1.5 |
| user_square.svg | user-square |

Sinh lại (chạy trong `mobile/`, không xoá nguồn):

```bash
.fvm/flutter_sdk/bin/dart run vector_graphics_compiler --input-dir assets/svgs-src --out-dir assets/svgs
git add -f assets/svgs/*.svg.vec   # *.vec đang bị .gitignore
```
