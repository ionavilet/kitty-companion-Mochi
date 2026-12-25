# Mochi Terminal Companion

Mochi is a tiny ghost that lives in the bottom-right corner of [Kitty](https://sw.kovidgoyal.net/kitty/). It taps along as you type, thinks while commands run, and reacts when they finish. Leave the prompt idle and Mochi dozes off.

[Quick start](#quick-start) · [Install](#install-in-your-kitty-config) · [Customize](#customize-mochi) · [ภาษาไทย](#ภาษาไทย)

## Quick start

You'll need **Kitty 0.51 or later**, **Fish**, and the **Slang shader compiler** (`slangc`) available on your `PATH`.

Clone or download this repository, open a terminal in the project directory, and run the bundled preset in a separate Kitty window.

```sh
KITTY_CONFIG_DIRECTORY="$PWD" kitty --config "$PWD/kitty.conf"
```

| Try this | What Mochi does |
| --- | --- |
| Type at the Fish prompt | Taps along on its keyboard |
| Run `sleep 2` | Thinks while the command runs, then celebrates |
| Run `sleep 10` | Starts swaying, tapping alternate paws, and watching bouncing dots after 5 seconds |
| Run `false` | Looks disappointed |
| Press **Ctrl+C** during `sleep 10` | Startles when the command is interrupted |
| Leave the prompt idle for about 9 seconds | Dozes off with floating Zs. Moving the mouse or typing wakes Mochi. The wake-up animation finishes before the next typing pose. |
| Press **Ctrl+Shift+M** | Toggles between full size and 60% size |

Mochi hides while an application uses Kitty's alternate screen, as many full-screen editors and pagers do.

## Install in your Kitty config

Run these commands from the project directory. If you use a custom Kitty config directory, set `kitty_config` to that path.

```sh
kitty_config="${KITTY_CONFIG_DIRECTORY:-${XDG_CONFIG_HOME:-$HOME/.config}/kitty}"
mkdir -p "$kitty_config/shaders"
cp mochi_watcher.py "$kitty_config/"
cp shaders/*.slang shaders/*.pipeline "$kitty_config/shaders/"
```

Add these settings to your existing `kitty.conf`. Keep any other shaders on the same `custom_shaders` line, and replace the old `typing` entry if you're upgrading from an earlier version of Mochi.

```conf
shell fish
shell_integration enabled
mouse_hide_wait -1
watcher mochi_watcher.py
custom_shaders mochi
map ctrl+shift+m shader_event mochi-compact
```

Open a fresh Kitty instance to load the shaders and watcher.

## Customize Mochi

| To change… | Edit… |
| --- | --- |
| Compact-mode shortcut | Change the key combination in the `shader_event mochi-compact` mapping in [kitty.conf](kitty.conf). |
| Size, corner spacing, and colors | Edit `scale`, `margin`, and the color values in [mochi.slang](shaders/mochi.slang). The two scale values are for full size and compact mode. |
| When the long-wait pose begins | In [mochi.slang](shaders/mochi.slang), adjust the `5.0` and `5.6` in `longWait` and the matching `5.0` offset in `waitPhase`. These are seconds. |
| Sleep and wake timing | In [mochi-wake.slang](shaders/mochi-wake.slang), edit `smoothstep(8.0, 9.0, idleAge)` for the sleep transition or set `WAKE_SECONDS` to change how long Mochi takes to wake. |
| How long reactions last | In [mochi.pipeline](shaders/mochi.pipeline), edit the millisecond value on the `animation_stop` line for the success, failure, or interrupt group. |
| Which exit codes trigger a reaction | Edit `on_cmd_startstop` in [mochi_watcher.py](mochi_watcher.py). |

For example, set `WAKE_SECONDS` to `0.8` for a slightly longer yawn. After editing, open a fresh demo window with the quick-start command. If you installed Mochi by copying the files, copy the edited files to your Kitty config directory and open a fresh Kitty instance.

If Mochi appears but never reacts when a command finishes, check that Fish is running, shell integration is enabled, and `watcher mochi_watcher.py` points to a file in your Kitty config directory.

---

## ภาษาไทย

Mochi คือผีน้อยที่ลอยอยู่มุมขวาล่างของ Kitty พิมพ์ตามเรา ทำท่าคิดระหว่างรันคำสั่ง และแสดงอารมณ์เมื่อคำสั่งจบ ถ้าพักที่ prompt สักครู่ก็จะฟุบหลับ

### เริ่มใช้งาน

ต้องมี **Kitty 0.51 ขึ้นไป**, **Fish** และ **`slangc`** ใน `PATH` หลังโคลนหรือดาวน์โหลดโปรเจกต์ ให้รันจากโฟลเดอร์โปรเจกต์เพื่อเปิดหน้าต่างเดโม

```sh
KITTY_CONFIG_DIRECTORY="$PWD" kitty --config "$PWD/kitty.conf"
```

ลองพิมพ์ที่ prompt เพื่อดูท่าเคาะแป้น รัน `sleep 2` เพื่อดูท่าคิดและดีใจ หรือ `sleep 10` เพื่อดูท่ารอนานหลังครบ 5 วินาที ลอง `false` เพื่อดูท่าผิดหวัง หรือกด **Ctrl+C** ระหว่างรันเพื่อดูท่าสะดุ้ง พักประมาณ 9 วินาทีเพื่อดูท่าหลับ แล้วขยับเมาส์หรือพิมพ์เพื่อปลุก Mochi จะเล่นท่าตื่นจนจบก่อนเริ่มเคาะแป้น กด **Ctrl+Shift+M** เพื่อสลับระหว่างขนาดปกติกับขนาด 60% Mochi จะซ่อนระหว่างที่โปรแกรมใช้ alternate screen

### ติดตั้งกับ Kitty ที่ใช้ประจำ

รันจากโฟลเดอร์โปรเจกต์ หากใช้โฟลเดอร์คอนฟิก Kitty ตำแหน่งอื่น ให้เปลี่ยนค่า `kitty_config` เป็นตำแหน่งที่ใช้อยู่

```sh
kitty_config="${KITTY_CONFIG_DIRECTORY:-${XDG_CONFIG_HOME:-$HOME/.config}/kitty}"
mkdir -p "$kitty_config/shaders"
cp mochi_watcher.py "$kitty_config/"
cp shaders/*.slang shaders/*.pipeline "$kitty_config/shaders/"
```

เพิ่มค่าด้านล่างใน `kitty.conf` เดิม หากมี shader อื่น ให้เก็บชื่อไว้ในบรรทัด `custom_shaders` เดียวกัน และเปลี่ยนชื่อ `typing` เป็น `mochi` หากอัปเกรดจากรุ่นเก่า จากนั้นเปิด Kitty ใหม่เพื่อโหลด shader และ watcher

```conf
shell fish
shell_integration enabled
mouse_hide_wait -1
watcher mochi_watcher.py
custom_shaders mochi
map ctrl+shift+m shader_event mochi-compact
```

### ปรับแต่ง Mochi

- **คีย์ลัดย่อขนาด** แก้ปุ่มในบรรทัด `shader_event mochi-compact` ใน [kitty.conf](kitty.conf)
- **ขนาด ตำแหน่ง และสี** แก้ `scale`, `margin` และค่าสีใน [mochi.slang](shaders/mochi.slang)
- **เวลาเริ่มท่ารอนาน** แก้ `5.0` และ `5.6` ใน `longWait` และแก้ `5.0` ใน `waitPhase` ให้ตรงกับเวลาเริ่ม
- **เวลาหลับและตื่น** แก้ `smoothstep(8.0, 9.0, idleAge)` หรือ `WAKE_SECONDS` ใน [mochi-wake.slang](shaders/mochi-wake.slang)
- **ระยะเวลาท่าตอบสนอง** แก้ค่า `animation_stop` ของกลุ่มอีเวนต์ใน [mochi.pipeline](shaders/mochi.pipeline) หน่วยเป็นมิลลิวินาที
- **การแยกผลคำสั่ง** แก้ `on_cmd_startstop` ใน [mochi_watcher.py](mochi_watcher.py)

หลังแก้ไฟล์ให้เปิดเดโมใหม่เพื่อตรวจผล หากติดตั้งด้วยการคัดลอกไฟล์ ให้คัดลอกไฟล์ที่แก้ไปยังโฟลเดอร์คอนฟิก Kitty แล้วเปิด Kitty ใหม่ ถ้า Mochi แสดงอยู่แต่ไม่ตอบสนองตอนคำสั่งจบ ให้ตรวจว่าใช้ Fish เปิด shell integration แล้ว และ Kitty หาไฟล์ watcher เจอ
