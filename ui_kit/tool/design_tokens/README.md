# Design tokens (mobile) — ui_kit

Nguồn gốc: Figma **"Vietlife-Design-system"**, bản export SCSS `vietlife-tokens`
(2026-10-04). SCSS là **output web**, không phải nguồn chuẩn cho mobile.

## Nguồn chuẩn trong repo (`source/`)
- `colors.json` — primitives + light/dark color tokens (đã prune + re-hue cho mobile).
- `values.json` — spacing, radius, typography (mobile), elevation (shadows + inset).
  Gồm 3 bản vá typography (title 23.4, caption 16.8/0.2, label-small 13/18.2).

Từ nay đổi design token = sửa JSON rồi regenerate. Không sửa file generated.
Đi tiếp (khuyến nghị): xin designer export **DTCG JSON** (Figma Variables / Tokens
Studio) thay cho bước import SCSS một lần — cùng schema.

## Sinh code
```bash
cd ui_kit
python3 tool/design_tokens/build.py          # ghi files
python3 tool/design_tokens/build.py --check   # CI: fail nếu generated lệch source
```

Sinh ra toàn bộ (DO NOT EDIT):
- `lib/src/tokens/design/token_primitives.dart`
- `lib/src/tokens/design/generated/token_color_data.dart`
- `lib/src/tokens/design/generated/token_color_accessors.dart`
- `lib/src/tokens/design/generated/token_data.dart` (spacing/radius/typography/elevation)

## Đã rút gọn
- Color getter: **275 → 105** (chỉ giữ token được reference).
- Primitive: **147 → 50 → 28** (giữ subset bước mỗi family, map bước còn lại về gần nhất).
- Cùng một hue family nên giao diện vẫn đúng vai trò; ít màu hơn đáng kể.

## Đã dọn
- Xoá hệ token legacy `AppSpacing/AppRadius/AppShadows/AppTypography` — tất cả dùng
  thống nhất `context.tokens` (`space/radius/elevation/text`).

## TODO (việc riêng)
- Muốn palette ít/khác hơn nữa: chỉnh `source/colors.json` (primitives) rồi build.
