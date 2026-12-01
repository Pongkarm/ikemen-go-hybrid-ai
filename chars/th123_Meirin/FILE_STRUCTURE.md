# FILE_STRUCTURE - Hong Meiling (th123_Meirin)

> **คำอธิบายสำหรับเพื่อนๆ ในคลาส**: เอกสารโครงสร้างไฟล์ (File Structure) ของตัวละคร **Hong Meiling (`th123_Meirin`)** บนระบบ **Ikemen GO / MUGEN** ใช้สำหรับศึกษาโครงสร้างโค้ด การทำงานของ State ต่างๆ และใช้อ้างอิงในการเขียนสคริปต์ AI Controller / State Machine เพื่อทดสอบหรือสู้กับตัวละครนี้

---

## State Files

- **`Meirin.cns`** : Character constants (`[Data]`, `[Size]`, `[Velocity]`, `[Movement]`, etc.); กำหนดค่าสถานะพื้นฐานของตัวละคร เช่น พลังชีวิตเริ่มต้น (Life = 1000), ขนาดตัว, Hitbox พื้นฐาน, ความเร็วในการเดินและการกระโดด ใช้เป็น `cns` หลักในไฟล์ `.def`
- **`Meirin_common.st`** : Movement, guard, hit reactions, round setup, intro, win poses, and character-specific basic actions; จัดการระบบการยืน (0), การเดิน (20), เริ่มกระโดด (40), ไฮจัมพ์ (41), แดชหน้า (100), แบ็คสเต็ป (105), การตั้งการ์ด (120-140), ท่าเปิดตัว (190-198) และท่าชนะ (180-183)
- **`Meirin_NA.st`** : Normal attacks and air normals (การโจมตีปกติและกลางอากาศ); จัดการคอมโบหมัด 5A (200-205), หมัดแย็บ 4A (206), ฝ่ามือไกล 5A (210), หมัดหนัก 6A/H6A (220/225), นั่งต่อย 2A (400), นั่งกวาดล่าง 3A (410), พุ่งชกขณะวิ่ง Dash A/B/C (230-250), โจมตีกลางอากาศ JA/J6A/J2A/J8A (600-630) และระบบจับทุ่มพื้น (260-267)
- **`Meirin_NP.st`** : Normal projectiles and Chi blast attacks (การปล่อยกระสุนพลังปราณชี่); บอลพลังปราณชี่ติดตาม 5B/H5B (300/305), คลื่นปราณ 6B (310), ปราณเลียดพื้น 2B (320), ระเบิดพลังปราณ 5C (350), ลำแสงเลเซอร์เจาะเกราะ 6C/H6C (360/365) และกระสุนพลังกลางอากาศทั้งหมด JB, J6B, J2B, JC, J6C, J2C (700-775)
- **`Meirin_Skill.st`** : Special moves and skill supporting states (ท่าไม้ตายสกิล);
  - *236 Commands*: ฝ่ามือคลื่นกระแทก 芳波 (Houha 1000-1010), ตั้งการ์ดสะท้อน 水形太極拳 (Taikyokuken 1020-1031), ปราณโปรยปราย 彩雨 (Saiu 1040-1057)
  - *623 Commands*: หมัดมังกรทะยานฟ้าต่อต้านอากาศยาน 紅砲 (Kouhou 1100-1110), หมัดหนึ่งนิ้วทำลายการ์ด 紅寸勁 (Kousunkei 1120-1130), ท่าบัฟเกราะซูเปอร์อาร์เมอร์ 虎勁 (Koukei 1140-1150)
  - *214 Commands*: แดชพุ่งทะลวง 螺光歩 (Rakkouho 1200-1212), หมัดรัวสายรุ้ง 烈虹拳 (Rekkouken 1220-1232), ขวานเตะผ่าเวหา 降華蹴 (Koukashuu 1240-1256)
  - *22 Commands*: กระทืบแผ่นดินไหว 黄震脚 (Koushin脚 1300-1315), เสาหินมังกรพุ่ง 地龍波 (Chiryuuha 1320-1335), เตะกงล้อสวรรค์ 天龍脚 (Tenryuukyaku 1340-1350)
- **`Meirin_Spell.st`** : Super attacks and Spell Cards (สเปลการ์ด / ท่าไม้ตายใหญ่ 1 ถึง 5 การ์ด);
  - *1 Card*: 彩符「極彩颱風」 (Colorful Typhoon - State 2000)
  - *2 Cards*: 彩光風鈴 (Saikou Fuurin 2200), 星脈弾 (Seimyakudan 2300)
  - *3 Cards*: 大鵬拳 (Taihouken 2400), 地龍天龍脚 (Chiryuu Tenryuukyaku 2500)
  - *4 Cards*: 猛虎内勁 (Moukonaikei 2700), 彩光乱舞 (Saikou Ranbu 2800)
  - *5 Cards (Ultimate)*: 星脈地転弾 (Seimyaku Chitendan 2900), 華符「彩光蓮華掌」 (Lotus Palm 3000-3025)
- **`Meirin_Helper.st`** : Helpers, projectile physics, and UI state machines; ควบคุม Entity กระสุนพลัง (7000-7110), กระสุนเล็งเป้า (7351), ระบบเกจพลังวิญญาณ/การ์ด และไอคอนสภาพอากาศ (4040-4950)
- **`Meirin_-2.st`** : Global -2 controllers and background monitoring; รันตลอดเวลาทุกเฟรม คอยตรวจจับ Hit Count, ตัวจับเวลา, ตัวแปรระบบ, ล้างสถานะเมื่อเริ่มยกใหม่ (Round Reset State 5900)
- **`Meirin_-3.st`** : Global -3 controllers; รันเบื้องหลังสำหรับระบบฟื้นฟูเกจวิญญาณ (Spirit Regeneration), เช็คสถานะสภาพอากาศ (Weather System) และเกจพลังการ์ด
- **`common1.cns`** : MUGEN/Ikemen standard engine state definitions (ไฟล์ระบบกลาง); จัดการสถานะ Hitstun จากการโดนโจมตี (5000, 5010, 5020), โดนตีกลางอากาศ (5030, 5050), โดนปัดขาล้ม (5070), ล้มนอนบนพื้น (5100, 5110), จังหวะฟื้นตัวลุกขึ้นยืน (5120) และสถานะหมดสภาพพ่ายแพ้ (5150)

---

## Command Files

- **`Meirin.cmd`** : Unified command, key mapping, and AI trigger file; รวมการกำหนดคำสั่งทั้งหมดไว้ในไฟล์เดียว แบ่งออกเป็น 3 ส่วนหลัก:
  - `[Remap]` & `[Defaults]` : กำหนดปุ่มกด (`x, y, z, a, b, c, s`) และความยาว Buffer time
  - `[Command]` : กำหนดท่ากดจอยสติ๊กของผู้เล่น เช่น ควงหน้า (`236`), หน้า-ลง-เฉียง (`623`), ถอยหลัง (`214`), ลง-ลง (`22`), แดช (`FF`, `BB`) รวมถึงชุดคำสั่งจำลองสำหรับ AI (`AI0` ถึง `AI10`)
  - `[State -1]` : State -1 Command Controllers ที่คอยตรวจจับเงื่อนไขปุ่มกดและเงื่อนไขตัวละคร (`Ctrl`, `StateType`, `Power`) เพื่อสั่ง `ChangeState` ไปยังท่าต่างๆ
- **`movelist.dat`** : Ikemen GO interactive command list; ไฟล์ข้อมูลรายการท่าไม้ตายสำหรับเปิดดูวิธีเล่นในเมนู Pause ระหว่างเล่นเกม

---

## Configuration & Documentation Files

- **`Meirin_profile.txt`** : Character settings and behavior parameters (โหลดเป็น `st9` ใน DEF); ใช้ตั้งค่า Option พิเศษ เช่น เปิด/ปิดโหมด AI เบื้องต้น, การปรับแต่งค่าความเสียหาย
- **`State_Index_th123_Meirin.md`** : Complete State ID Index (สารบัญตาราง State ID ฉบับสมบูรณ์); ตารางจับคู่ State ID $\leftrightarrow$ ไฟล์ $\leftrightarrow$ คำอธิบาย $\leftrightarrow$ จังหวะการใช้งาน ครบทุกท่า
- **`text/`** : แหล่งเอกสารอ้างอิงจากผู้พัฒนาต้นฉบับ:
  - `美鈴メモ.txt` : Frame data, ความเสียหาย, อัตราคอมโบ, ระยะแดช และระยะเวลา Hitstun
  - `変数表.txt` : รายการตัวแปร `Var(...)` และ `FVar(...)` ที่ตัวละครใช้งาน
  - `更新履歴.txt` : ประวัติการอัปเดตและแพตช์ของตัวละคร
  - `サウンドアドレス.txt` : ดัชนีเสียงพากย์และเอฟเฟกต์ในไฟล์ `.snd`

---

## Other Engine Files

- **`th123_Meirin.def`** : Character definition entry point; ไฟล์หลักที่ตัวเกม Ikemen GO อ่านเป็นจุดแรกเพื่อโหลดตัวละคร กำหนดชื่อ, ผู้สร้าง, ลำดับการโหลดไฟล์ State ทั้งหมด และแมปไฟล์ Palette สี
- **`th123_Meirin.air`** : Animation sequences and collision boxes; เก็บชุดแอนิเมชันทุกเฟรม พร้อมกล่อง Hitbox (สีแดง Clsn1 สำหรับโจมตี) และ Hurtbox (สีน้ำเงิน Clsn2 สำหรับรับดาเมจ)
- **`th123_Meirin.sff`** : Sprite archive file; ไฟล์รวมภาพกราฟิกทั้งหมดของ Meiling (สไปรต์การต่อสู้, ท่าทาง, เอฟเฟกต์ และภาพ Portrait)
- **`th123_Meirin.snd`** : Sound effects and voices; ไฟล์รวมเสียงเอฟเฟกต์การโจมตี ลมปราณ และเสียงพากย์ของตัวละคร
- **`act/`** : Palettes folder; ไฟล์พาเล็ตต์สีชุดของตัวละคร 12 แบบ (`Meirin-1P.act` ถึง `10P.act` และชุดพิเศษ `Shin-1P.act`)

---

## AI & Bot Testing Guide (คู่มือสำหรับเพื่อนๆ ที่จะนำไปทดสอบ / เขียน AI)

เมื่อเพื่อนๆ ต้องการนำบอท AI ของตนเองมาทดสอบสู้กับ **Hong Meiling** หรือเขียน AI ควบคุม Meiling ให้ดูข้อมูลต่อไปนี้:

### 1. วิธีอ่านค่า Telemetry จากตัวละคร
สคริปต์ Telemetry (`shared_telemetry.lua` $\rightarrow$ `shared_telemetry.json` หรือ `ai_telemetry.tsv`) จะส่งข้อมูลสำคัญดังนี้:
- `x, y` : พิกัดตำแหน่งของตัวละคร (ใช้คำนวณระยะห่าง $\Delta x = |x_1 - x_2|$)
- `state_no` : รหัส State ปัจจุบันที่ Meiling กำลังทำอยู่
- `facing` : ทิศทางที่หันหน้า (`1` = หันขวา, `-1` = หันซ้าย)
- `hp` : พลังชีวิตที่เหลือ (เต็ม 1000)
- `ctrl` : ค่าสถานะว่าตัวละครสามารถรับคำสั่งควบคุมได้หรือไม่ (`true` / `false`)

### 2. จุดเด่นและระยะทำการของ Meiling
- **ระยะประชิด ($d < 70$ px)**: Meiling มีเฟรมสตาร์ทอัพหมัด 5A (State `200`) ที่เร็วมาก สามารถทำคอมโบต่อเนื่อง `201` $\rightarrow$ `202` $\rightarrow$ `203` หรือตัดเข้าทุ่ม `260` ได้
- **ระยะกลาง ($70 \le d \le 160$ px)**: อันตรายจากท่าเตะกวาด 6A (State `220`), สไลด์กวาดล่าง 3A (State `410`) และสกิลพุ่งชกเกราะทะลวง 螺光歩 (State `1200`)
- **ระยะไกล ($d > 160$ px)**: สามารถยิงกระสุนปราณชี่นำวิถี 5B (State `300`) และลำแสงเลเซอร์ความเร็วสูง 6C (State `360`)

### 3. State สำคัญที่ AI ฝั่งตรงข้ามควรตรวจจับ
- **จังหวะที่ Meiling ไร้การป้องกัน (Punish Window)**:
  - `state_no in [40, 50, 51]` : Meiling กำลังกระโดดขึ้นหรือลงกลางอากาศ จังหวะนี้การป้องกันจะช้า เหมาะแก่การดักตีด้วยท่า Anti-Air
  - `state_no in [1110, 1130, 1342]` : จังหวะ Recovery / พลาดเป้าของท่าหมัดมังกรหรือเตะกงล้อ (เปิดช่องว่างขนาดใหญ่)
- **จังหวะที่ Meiling มี Invincible / Super Armor (ห้ามเข้าปะทะตรงๆ)**:
  - `state_no == 105` : แบ็คสเต็ปถอยหลัง (อมตะ 8 เฟรมแรก)
  - `state_no in [1100, 1110]` : หมัดมังกร 紅砲 จังหวะทะยานขึ้นฟ้ามีสถานะ Invincible
  - `state_no in [1140, 1150, 2700]` : เปิดใช้งานบัฟพยัคฆ์ 虎勁 มี Super Armor ป้องกันการชะงัก
- **จังหวะที่ Meiling ติด Hitstun / ล้ม**:
  - `state_no in [5000, 5010, 5020, 5030, 5070, 5100, 5110]` : บอทฝ่ายตรงข้ามสามารถเดินหน้ากดคอมโบซ้ำได้ทันที
  - `state_no == 5120` : กำลังลุกขึ้นยืน (มีจังหวะอมตะสั้นๆ ให้ถอยมารอระยะ Okizeme)
