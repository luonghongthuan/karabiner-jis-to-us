# Karabiner: bàn phím JIS gõ như US

Config Karabiner-Elements cho MacBook bàn phím Nhật (JIS), để gõ ký tự theo vị trí bàn phím US. Đã chạy trên MacBook M1 Pro, Karabiner-Elements 17.0.0, macOS 2026.

## Cài nhanh

```bash
git clone git@github.com:luonghongthuan/karabiner-jis-to-us.git
cd karabiner-jis-to-us
./install.sh
```

`install.sh` làm các việc sau:
1. Cài Karabiner-Elements bằng Homebrew nếu máy chưa có. Lần đầu cần mở app, cấp quyền rồi chạy lại script.
2. Chép `jis-to-us.json` vào `~/.config/karabiner/assets/complex_modifications/`.
3. Backup `karabiner.json` thành `karabiner.json.bak-<timestamp>`.
4. Bật toàn bộ rule trong profile đang chọn, xóa Simple Modifications cũ của `caps_lock`/`left_control` (tránh xung đột), đặt Virtual Keyboard là `ansi`.

Karabiner tự nạp lại config, không cần khởi động lại.

## Điều kiện để hoạt động

- **Virtual Keyboard = ANSI** (script đã đặt). Nhờ đó các phím cùng vị trí tự ra ký tự US: phím `@` ra `[`, `[` ra `]`, `:` ra `'`, `^` ra `=`.
- **Input source** dùng layout kiểu US: ABC, U.S. hoặc Australian (System Settings → Keyboard → Input Sources). Không dùng layout "Japanese".
- **Quyền**: System Settings → Privacy & Security, bật Karabiner trong **Input Monitoring** và **Accessibility**, cho phép driver nếu macOS hỏi.

## Phím được map

| JIS key | Karabiner key_code | Kết quả |
|---|---|---|
| ¥ | `international3` | `` ` ~ `` |
| `]` cạnh Enter | `non_us_pound` | `\ \|` |
| `_` | `international1` | Right Shift |
| 英数 | `japanese_eisuu` | Tap: input Australian. Hold: Left Command |
| かな | `japanese_kana` | Tap: input Vietnamese Telex. Hold: Right Command |
| Control (cạnh A) | `left_control` | Tap: Escape. Hold: Left Control |
| Caps Lock (góc dưới trái) | `caps_lock` | Left Control |

Không còn phím Caps Lock. Cần viết hoa liên tục thì giữ Shift.

## Tinh chỉnh macOS (`macos-defaults.sh`)

```bash
./macos-defaults.sh          # apply
./macos-defaults.sh --undo   # restore macOS defaults
```

Đăng xuất rồi đăng nhập lại để có hiệu lực.

| Setting | Giá trị | Lợi ích |
|---|---|---|
| KeyRepeat / InitialKeyRepeat | `2` / `15` | Giữ phím lặp nhanh, ít chờ |
| ApplePressAndHoldEnabled | `false` | Giữ phím thì lặp ký tự, không hiện popup dấu (Telex vẫn gõ dấu bình thường) |
| NSAutomaticCapitalization / PeriodSubstitution / SpellingCorrection | `false` | Không tự viết hoa, tự thêm dấu chấm hay tự sửa chính tả |
| NSAutomaticQuote / DashSubstitution | `false` | Không đổi `"` thành `“` và `--` thành `—` khi gõ lệnh hoặc code |

## Tùy chỉnh

- **Đổi input source khi tap 英数/かな**: sửa `input_source_id` / `input_mode_id` trong `jis-to-us.json`. Xem ID đang có bằng:
  ```bash
  defaults read com.apple.HIToolbox AppleEnabledInputSources
  ```
  Layout thường có ID `com.apple.keylayout.<Name>` (ví dụ `ABC`, `US`, `Australian`); bộ gõ như Telex dùng `input_mode_id`.
- **Kiểm tra keycode thực tế**: mở Karabiner-EventViewer và bấm phím. Nếu phím `]` báo `backslash` thay vì `non_us_pound` thì không cần map, vì nó đã ra `\`.
- Có thể bật/tắt từng rule trong Karabiner Settings → Complex Modifications.

## Quay lại như cũ

```bash
cd ~/.config/karabiner
ls karabiner.json.bak-*
cp karabiner.json.bak-<timestamp> karabiner.json
```

Hoặc tắt các rule trong tab Complex Modifications.
