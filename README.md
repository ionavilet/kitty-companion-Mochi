# Mochi Terminal Companion

[English](#english) · [ภาษาไทย](#ภาษาไทย)

## English

Mochi is a little ghost that floats in the lower-right corner of Kitty. A custom shader draws Mochi's expressions, gestures, and keyboard. The project requires Kitty 0.51 or later, Fish, and `slangc` available to Kitty.

### Open a demo window

Run this from the project directory.

```sh
KITTY_CONFIG_DIRECTORY="$PWD" kitty --config "$PWD/kitty.conf"
```

To use your existing Kitty theme, load your usual `kitty.conf` first and the project config second.

```sh
KITTY_CONFIG_DIRECTORY="$PWD" kitty \
    --config "$HOME/.config/kitty/kitty.conf" \
    --config "$PWD/kitty.conf"
```

Type at the prompt to see Mochi tap the keyboard. Run `sleep 2` to see Mochi think and then celebrate, try `false` to see the disappointed reaction, or press Ctrl+C during `sleep 10` to see Mochi startle. Mochi hides while a full-screen program uses the alternate screen.

Run `sleep 10` to see the long-wait animation. After 5 seconds, Mochi eases out of the thinking pose, sways, taps the keyboard with alternating paws, and glances at three dots bouncing in sequence.

Leave the prompt idle and Mochi will blink, then doze off after about 9 seconds with soft breathing and floating Zs. Move the mouse or type to wake Mochi. The little ghost lifts its head, yawns, and opens its eyes before it starts tapping again. The wake-up animation takes about 0.6 seconds. Press **Ctrl+Shift+M** to shrink Mochi to 60% of its original size. Press it again to restore the original size.

### Use Mochi in your regular Kitty setup

Place `mochi_watcher.py` in your Kitty configuration directory. Copy the files from the project's `shaders/` directory into the `shaders/` subdirectory of your Kitty configuration. Add these settings to your existing `kitty.conf`.

```conf
shell_integration enabled
mouse_hide_wait -1
watcher mochi_watcher.py
custom_shaders mochi
map ctrl+shift+m shader_event mochi-compact
```

If your `custom_shaders` list already contains `typing`, replace that entry with `mochi`. If you use other shaders, keep their names on the same line. Open a new Kitty window to load the watcher.

### Project files

- `shaders/mochi.slang` draws Mochi and reads Kitty's command state. The thinking pose starts after about 300 ms.
- `shaders/mochi-wake.slang` stores the sleeping pose and wake-up progress between frames.
- `shaders/mochi.pipeline` and `shaders/mochi-reaction.slang` pass reaction and size information to the shader that draws Mochi.
- `mochi_watcher.py` reads the exit status of commands in the active pane and sends the corresponding shader event through Kitty.

---

## ภาษาไทย

Mochi เป็นผีตัวเล็กที่ลอยอยู่มุมขวาล่างของ Kitty ใช้ custom shader วาดสีหน้า ท่าทาง และคีย์บอร์ด ต้องใช้ Kitty 0.51 ขึ้นไป, Fish และ `slangc` ที่ Kitty เรียกได้

### เปิดหน้าต่างทดลอง

รันจากโฟลเดอร์โปรเจกต์

```sh
KITTY_CONFIG_DIRECTORY="$PWD" kitty --config "$PWD/kitty.conf"
```

ถ้าต้องการใช้ธีมจาก `kitty.conf` เดิม ให้โหลดไฟล์เดิมก่อนแล้วตามด้วยไฟล์ของโปรเจกต์

```sh
KITTY_CONFIG_DIRECTORY="$PWD" kitty \
    --config "$HOME/.config/kitty/kitty.conf" \
    --config "$PWD/kitty.conf"
```

พิมพ์ที่ prompt เพื่อดูท่าเคาะแป้น จากนั้นลอง `sleep 2` เพื่อดูท่าคิดและท่าดีใจ, `false` เพื่อดูท่าผิดหวัง หรือกด Ctrl+C ระหว่าง `sleep 10` เพื่อดูท่าสะดุ้ง เมื่อโปรแกรมเต็มจอใช้ alternate screen ตัว Mochi จะซ่อนชั่วคราว

ลอง `sleep 10` เพื่อดูท่ารอนาน หลังคำสั่งรันครบ 5 วินาที Mochi จะค่อย ๆ เปลี่ยนจากท่าคิดเป็นโยกตัว แตะคีย์บอร์ดสลับมือ และเหลือบมองจุดสามจุดที่เด้งไล่กัน

ถ้าพักที่ prompt Mochi จะกะพริบตา แล้วฟุบหลับหายใจเบา ๆ พร้อมตัว Z ลอยขึ้นหลังประมาณ 9 วินาที ขยับเมาส์หรือพิมพ์เพื่อปลุก Mochi จะเงยหน้า หาว และลืมตาให้จบในประมาณ 0.6 วินาทีก่อนเริ่มเคาะแป้น กด **Ctrl+Shift+M** เพื่อย่อ Mochi เหลือ 60% และกดอีกครั้งเพื่อกลับขนาดเดิม

### ใช้กับ Kitty ที่เปิดตามปกติ

วาง `mochi_watcher.py` ในโฟลเดอร์คอนฟิก Kitty และวางไฟล์จาก `shaders/` ในโฟลเดอร์ `shaders/` ของ Kitty แล้วตั้งค่าต่อไปนี้ใน `kitty.conf` เดิม

```conf
shell_integration enabled
mouse_hide_wait -1
watcher mochi_watcher.py
custom_shaders mochi
map ctrl+shift+m shader_event mochi-compact
```

หากมี `custom_shaders typing` ให้เปลี่ยนเป็น `custom_shaders mochi` แล้วเปิดหน้าต่าง Kitty ใหม่เพื่อให้โหลด watcher

### ไฟล์ในโปรเจกต์

- `shaders/mochi.slang` วาดตัวละครและอ่านสถานะกำลังรันจาก Kitty โดยท่าคิดเริ่มหลังประมาณ 300 ms
- `shaders/mochi-wake.slang` เก็บท่าหลับและความคืบหน้าของท่าตื่นระหว่างเฟรม
- `shaders/mochi.pipeline` และ `shaders/mochi-reaction.slang` ส่งความคืบหน้าของท่าตอบสนองและการย่อขนาดไปยัง shader ที่วาด Mochi
- `mochi_watcher.py` รับ exit status ของคำสั่งใน pane ที่กำลังใช้งาน แล้วส่งอีเวนต์ให้ shader ผ่าน Kitty
