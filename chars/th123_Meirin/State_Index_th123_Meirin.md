# State Index - Hong Meiling (th123_Meirin)

Reference index for character State IDs in Ikemen GO / MUGEN.
- **Description**: Identifies the move name, action role, and Japanese original name (พร้อมคำอธิบายภาษาไทย).
- **Usage / timing**: Gives the input command, state condition, animation ID, cancel rules, or trigger phase.

---

## 1. System & Engine Control States (สถานะระบบและตัวละคร)

| State ID | File | Description | Usage / timing |
|:---|:---|:---|:---|
| **-3** | `Meirin_-3.st` | Character System State (-3) | Always active; processes spirit gauge (霊力), weather effects (天候), and card gauge |
| **-2** | `Meirin_-2.st` | Character System State (-2) | Always active; background checks, timers, counter hits, variable resets, and helper monitoring |
| **5900** | `Meirin_-2.st` | Round Initialize State | Executed at the start of each round to reset character parameters |
| **10000** | `Meirin_-3.st` | System Aura / Effect Trigger | Background visual helper for spirit/weather states |

---

## 2. Common Movement & Defense (การเคลื่อนไหวพื้นฐานและการป้องกัน)

| State ID | File | Description | Usage / timing |
|:---|:---|:---|:---|
| **0** | `Meirin_common.st` | Stand (ยืนปกติ / ท่าตั้งหลัก) | Ground neutral state; `Ctrl = 1`; Anim 0 |
| **10** | `common1.cns` | Stand to Crouch (เริ่มย่อตัวนั่ง) | Transition state when pressing Down; Anim 10 |
| **11** | `common1.cns` | Crouching (นั่งย่อตัว) | Ground crouch state; low profile; Anim 11 |
| **12** | `common1.cns` | Crouch to Stand (ลุกขึ้นยืน) | Transition state when releasing Down; Anim 12 |
| **20** | `Meirin_common.st` | Walk Forward / Backward (เดินหน้า / ถอยหลัง) | Activated by `HoldFwd` / `HoldBack`; Anim 20 (Fwd), Anim 21 (Back) |
| **40** | `Meirin_common.st` | Jump Start (เริ่มกระโดดปกติ) | Activated by `Up` / `UF` / `UB`; takes 5 frames prep; Anim 40 |
| **41** | `Meirin_common.st` | High Jump Start (เริ่มไฮจัมพ์ / Super Jump) | Command: `28`, `29`, `27` or cancel jump; Anim 40; higher velocity |
| **45** | `common1.cns` | Air Jump (กระโดดสองจังหวะกลางอากาศ) | Activated in air; second jump; Anim 45 |
| **50** | `common1.cns` | Jump Up (ลอยตัวขึ้นสู่จุดสูงสุด) | Airborne rising phase; Anim 41 |
| **51** | `common1.cns` | Jump Down (ทิ้งตัวลงสู่พื้น) | Airborne falling phase; Anim 42 |
| **52** | `Meirin_common.st` | Jump Land (แตะพื้น / ลงสู่พื้น) | Landing recovery; Anim 47; 3-6 frames lag before `Ctrl = 1` |
| **100** | `Meirin_common.st` | Forward Dash / Run (วิ่ง / พุ่งไปข้างหน้า) | Command: `FF` (Double tap Forward); Graze ability enabled; Anim 100 |
| **105** | `Meirin_common.st` | Back Dash / Backstep (แดชถอยหลัง / ฮ็อปถอย) | Command: `BB` (Double tap Back); Invulnerable frames 1-8; Anim 105 |
| **110** | `Meirin_common.st` | Air Dash Forward (แดชพุ่งไปข้างหน้ากลางอากาศ) | Air command: `FF` or `6D`; Graze property; Anim 110 |
| **112** | `Meirin_common.st` | Air Dash Forward End (สิ้นสุดแดชหน้ากลางอากาศ) | Recovery from forward air dash; transition to fall |
| **115** | `Meirin_common.st` | Air Dash Backward (แดชถอยหลังกลางอากาศ) | Air command: `BB` or `4D`; Graze property; Anim 115 |
| **117** | `Meirin_common.st` | Air Dash Backward End (สิ้นสุดแดชหลังกลางอากาศ) | Recovery from backward air dash; transition to fall |
| **120** | `Meirin_common.st` | Guard Start (เริ่มตั้งการ์ดป้องกัน) | Automatically enters when holding back while opponent attacks |
| **130** | `common1.cns` | Stand Guard (การ์ดยืน) | Blocking High / Mid attacks; Anim 120 |
| **131** | `common1.cns` | Crouch Guard (การ์ดนั่ง) | Blocking Low attacks; Anim 121 |
| **132** | `common1.cns` | Air Guard (การ์ดกลางอากาศ) | Blocking attacks while airborne; Anim 122 |
| **140** | `common1.cns` | Guard End (คลายการ์ด / สิ้นสุดการป้องกัน) | Guard release recovery |
| **150** | `common1.cns` | Stand Guard Hit (ชะงักจากการกันยืน) | Blockstun while standing; frames depend on attack level |
| **152** | `common1.cns` | Crouch Guard Hit (ชะงักจากการกันนั่ง) | Blockstun while crouching |
| **154** | `common1.cns` | Air Guard Hit (ชะงักจากการกันกลางอากาศ) | Blockstun in air |
| **260** | `Meirin_NA.st` | Ground Normal Throw (ทุ่มพื้น) | Command: `a + b` (Close range); Anim 260 |
| **265** | `Meirin_NA.st` | Ground Throw Success (จับทุ่มสำเร็จ) | Grab connecting; throws opponent across screen |
| **266-267** | `Meirin_NA.st` | Opponent Throw State (สถานะศัตรูถูกทุ่ม) | Target control state during Meiling\'s throw |
| **810** | `Meirin.cmd` / `.st` | Ryuugyo no Hagoromo (龍魚の羽衣 / Guard Counter) | Command: Guard Counter during blockstun; consumes 1 Card & Spirit |
| **950** | `Meirin.cmd` / `.st` | Border Escape / Dodge (回避結界 - Kaihi Kekkai) | Command: `D` or `2D` during block; evasive cancel teleport |

---

## 3. Match Sequence & Intros / Outros (ฉากเปิดตัวและฉากชนะ)

| State ID | File | Description | Usage / timing |
|:---|:---|:---|:---|
| **180** | `Meirin_common.st` | Victory Decision (สุ่มท่าชนะ) | Evaluates round win and branches to 181-183 |
| **181** | `Meirin_common.st` | Victory 1: Welcome Battle (ท่าชนะ 1: 迎え撃つ！) | Win pose; Anim 181 |
| **182** | `Meirin_common.st` | Victory 2: Arms Crossed (ท่าชนะ 2: กอดอก) | Win pose; Anim 182 |
| **183** | `Meirin_common.st` | Victory 3: Spell Card Pose (ท่าชนะ 3: ชูการ์ด) | Win pose; Anim 183 |
| **190** | `Meirin_common.st` | Intro Branch (สุ่มท่าเปิดตัว) | Evaluates match start and opponent matchups |
| **191** | `Meirin_common.st` | Intro 1: Protagonists Attack (สู้เหล่าตัวเอก) | Special intro; summons helper characters |
| **195** | `Meirin_common.st` | Intro 2: Tiger Form (ตั้งท่าพยัคฆ์) | Intro sequence; Anim 195 |
| **196** | `Meirin_common.st` | Intro 3: Stare (จ้องมองอย่างมุ่งมั่น) | Intro sequence; Anim 196 |
| **197** | `Meirin_common.st` | Intro 4: Dragon Kick (เตะฟาดลม) | Intro sequence; Anim 197 |
| **198** | `Meirin_common.st` | Intro Special: vs Sakuya Izayoi (เจอกับซาคูยะ) | Unique intro dialogue animation vs Sakuya |

---

## 4. Normal Attacks - Melee (การโจมตีปกติระยะประชิด: หมัด / เตะ)

| State ID | File | Description | Usage / timing |
|:---|:---|:---|:---|
| **200** | `Meirin_NA.st` | Stand Close 5A (หมัดแย็บเบา / Ａ１) | Command: `a` (Grounded close); fast startup; Anim 200 |
| **201** | `Meirin_NA.st` | Stand Chain 5AA (หมัดชุดจังหวะที่สอง / Ａ２) | Command: `a` after 5A connects; Anim 201 |
| **202** | `Meirin_NA.st` | Stand Chain 5AAA (หมัดชุดจังหวะที่สาม / Ａ３) | Command: `a` after 5AA connects; Anim 202 |
| **203** | `Meirin_NA.st` | Stand Chain 5AAAA (หมัดปิดชุดคอมโบ / Ａ４) | Command: `a` after 5AAA; knockback hit; Anim 203 |
| **204** | `Meirin_NA.st` | Stand Chain 6+A4 (ปิดคอมโบแบบผลักไปข้างหน้า) | Command: `6 + a` during 5AAA; forward strike |
| **205** | `Meirin_NA.st` | Stand Chain 2+A4 (ปิดคอมโบแบบเตะล่าง) | Command: `2 + a` during 5AAA; low trip finisher |
| **206** | `Meirin_NA.st` | Stand 4A (หมัดชกด้านหลัง / สวนกลับ) | Command: `4 + a`; quick reverse jab |
| **210** | `Meirin_NA.st` | Stand Far 5A (ฝ่ามือระยะไกล / 遠距離Ａ) | Command: `a` (Grounded far distance); palm thrust; Anim 210 |
| **220** | `Meirin_NA.st` | Forward Heavy Strike 6A (เตะกวาดหน้า / ６Ａ) | Command: `6 + a`; long reach overhead kick; Anim 220 |
| **225** | `Meirin_NA.st` | Charged 6A / H6A (ชาร์จเตะกวาดหนัก / Ｈ６Ａ) | Command: `Hold 6 + a`; guard-crush property; Anim 225 |
| **230** | `Meirin_NA.st` | Dash Attack A (พุ่งชกขณะวิ่ง / ダッシュＡ) | Command: `a` while running (State 100); slides forward |
| **240** | `Meirin_NA.st` | Dash Attack B (พุ่งเตะขณะวิ่ง / ダッシュＢ) | Command: `b` while running (State 100); knockdown kick |
| **250** | `Meirin_NA.st` | Dash Attack C (พุ่งกระแทกไหล่ / ダッシュＣ) | Command: `c` while running (State 100); high wall-slam hit |
| **400** | `Meirin_NA.st` | Crouch 2A (นั่งต่อยเบา / 屈２Ａ) | Command: `2 + a`; fast low attack; chains into 3A/Skills; Anim 400 |
| **410** | `Meirin_NA.st` | Crouch 3A (สไลด์เตะกวาดล่าง / 屈３Ａ) | Command: `3 + a`; sweeps opponent to ground; Anim 410 |
| **415** | `Meirin_NA.st` | Charged Crouch 3A / H3A (ชาร์จเตะกวาดล่าง / Ｈ３Ａ) | Command: `Hold 3 + a`; heavy sweep knockdown; Anim 415 |
| **600** | `Meirin_NA.st` | Jump JA (กระโดดต่อยเบา / 空中 ＪＡ) | Air command: `a`; air-to-air jab; Anim 600 |
| **610** | `Meirin_NA.st` | Jump Forward J6A (กระโดดถีบหน้า / 空中 Ｊ６Ａ) | Air command: `6 + a`; long range jump kick; Anim 610 |
| **620** | `Meirin_NA.st` | Jump Downward J2A (กระโดดทุบลงล่าง / 空中 Ｊ２Ａ) | Air command: `2 + a`; overhead dive fist; ground bounces opponent |
| **630** | `Meirin_NA.st` | Jump Anti-Air J8A (กระโดดเตะเสยบน / 空中 Ｊ８Ａ) | Air command: `8 + a`; upward anti-air kick; Anim 630 |

---

## 5. Projectiles & Chi Bullets (การปล่อยกระสุนพลังปราณชี่ B และ C)

| State ID | File | Description | Usage / timing |
|:---|:---|:---|:---|
| **300** | `Meirin_NP.st` | Stand 5B (ยิงบอลปราณชี่ / ５Ｂ射撃) | Command: `b`; shoots single homing Chi orb; consumes 100 spirit |
| **305** | `Meirin_NP.st` | Charged 5B / H5B (ชาร์จยิงบอลปราณชี่) | Command: `Hold b`; multiple enhanced orbs |
| **310** | `Meirin_NP.st` | Forward 6B (ยิงคลื่นปราณไปข้างหน้า / ６Ｂ射撃) | Command: `6 + b`; fast horizontal bullet spread |
| **315** | `Meirin_NP.st` | Charged 6B / H6B (ชาร์จคลื่นปราณหน้า) | Command: `Hold 6 + b`; denser projectile spread |
| **320** | `Meirin_NP.st` | Crouch 2B (ยิงปราณเลียดพื้น / ２Ｂ射撃) | Command: `2 + b`; upward angle low bullet |
| **325** | `Meirin_NP.st` | Charged 2B / H2B (ชาร์จยิงปราณเลียดพื้น) | Command: `Hold 2 + b`; charged anti-air angle |
| **350** | `Meirin_NP.st` | Stand 5C (ปล่อยระเบิดพลังปราณ / ５Ｃ射撃) | Command: `c`; large expanding Chi burst; consumes 200 spirit |
| **355** | `Meirin_NP.st` | Charged 5C / H5C (ชาร์จระเบิดพลังปราณ) | Command: `Hold c`; massive burst radius |
| **360** | `Meirin_NP.st` | Forward 6C (ยิงลำแสงเลเซอร์ปราณ / ６Ｃ射撃) | Command: `6 + c`; fast high-damage piercing beam |
| **365** | `Meirin_NP.st` | Charged 6C / H6C (ชาร์จลำแสงเลเซอร์ปราณ) | Command: `Hold 6 + c`; maximum pierce and wall-slam |
| **700** | `Meirin_NP.st` | Jump JB (ยิงบอลปราณกลางอากาศ / ＪＢ射撃) | Air command: `b`; airborne Chi orb |
| **705** | `Meirin_NP.st` | Jump Charged JB (ชาร์จบอลปราณกลางอากาศ) | Air command: `Hold b` |
| **720** | `Meirin_NP.st` | Jump J6B (ยิงคลื่นปราณหน้ากลางอากาศ / Ｊ６Ｂ) | Air command: `6 + b` |
| **725** | `Meirin_NP.st` | Jump Charged J6B (ชาร์จคลื่นปราณกลางอากาศ) | Air command: `Hold 6 + b` |
| **730** | `Meirin_NP.st` | Jump J2B (ยิงบอลปราณเฉียงลงพื้น / Ｊ２Ｂ) | Air command: `2 + b`; downward diagonal trajectory |
| **735** | `Meirin_NP.st` | Jump Charged J2B (ชาร์จบอลปราณเฉียงลงพื้น) | Air command: `Hold 2 + b` |
| **750** | `Meirin_NP.st` | Jump JC (ระเบิดปราณกลางอากาศ / ＪＣ射撃) | Air command: `c`; aerial explosive Chi burst |
| **755** | `Meirin_NP.st` | Jump Charged JC (ชาร์จระเบิดปราณกลางอากาศ) | Air command: `Hold c` |
| **760** | `Meirin_NP.st` | Jump J6C (ยิงลำแสงปราณกลางอากาศ / Ｊ６Ｃ) | Air command: `6 + c`; horizontal beam in mid-air |
| **765** | `Meirin_NP.st` | Jump Charged J6C (ชาร์จลำแสงปราณกลางอากาศ) | Air command: `Hold 6 + c` |
| **770** | `Meirin_NP.st` | Jump J2C (ยิงระเบิดปราณลงพื้น / Ｊ２Ｃ) | Air command: `2 + c`; steep downward dive blast |
| **775** | `Meirin_NP.st` | Jump Charged J2C (ชาร์จระเบิดปราณลงพื้น) | Air command: `Hold 2 + c` |

---

## 6. Special Skills - Special Moves (ท่าไม้ตายสกิล)

| State ID | File | Description | Usage / timing |
|:---|:---|:---|:---|
| **1000** | `Meirin_Skill.st` | Fragrant Wave B (芳波 - Houha B) | Command: `236 + b`; palm strike emitting shockwave |
| **1010** | `Meirin_Skill.st` | Fragrant Wave C (芳波 - Houha C) | Command: `236 + c`; higher speed and damage |
| **1020** | `Meirin_Skill.st` | Water Form Tai Chi B Stance (水形太極拳 - Suikei Taikyokuken B) | Command: `236 + b` (Alt skill); defensive stance |
| **1021** | `Meirin_Skill.st` | Water Form Tai Chi B Release (水形太極拳 発射) | Release attack; redirects enemy projectiles |
| **1030** | `Meirin_Skill.st` | Water Form Tai Chi C Stance (水形太極拳 C) | Command: `236 + c` (Alt skill) |
| **1031** | `Meirin_Skill.st` | Water Form Tai Chi C Release | High damage projectile reflector |
| **1040-1042**| `Meirin_Skill.st` | Colorful Rain B Ground (彩雨 - Saiu B) | Command: `236 + b` (Alt skill); upward flower danmaku |
| **1050-1052**| `Meirin_Skill.st` | Colorful Rain C Ground (彩雨 - Saiu C) | Command: `236 + c` (Alt skill) |
| **1045-1047**| `Meirin_Skill.st` | Colorful Rain B Air (空中 彩雨 B) | Air command: `236 + b` |
| **1055-1057**| `Meirin_Skill.st` | Colorful Rain C Air (空中 彩雨 C) | Air command: `236 + c` |
| **1100** | `Meirin_Skill.st` | Red Cannon B (紅砲 - Kouhou B) | Command: `623 + b`; rising dragon uppercut (DP); invulnerable startup |
| **1110** | `Meirin_Skill.st` | Red Cannon C (紅砲 - Kouhou C) | Command: `623 + c`; powerful anti-air dragon fist |
| **1120** | `Meirin_Skill.st` | Red One-Inch Punch B (紅寸勁 - Kousunkei B) | Command: `623 + b` (Alt skill); close range explosive punch |
| **1130** | `Meirin_Skill.st` | Red One-Inch Punch C (紅寸勁 - Kousunkei C) | Command: `623 + c` (Alt skill); guard break properties |
| **1140** | `Meirin_Skill.st` | Tiger's Strength B (虎勁 - Koukei B) | Command: `623 + b` (Alt skill); super armor power-up buff |
| **1150** | `Meirin_Skill.st` | Tiger's Strength C (虎勁 - Koukei C) | Command: `623 + c` (Alt skill); extended buff duration |
| **1200-1202**| `Meirin_Skill.st` | Spiral Light Step B (螺光歩 - Rakkouho B) | Command: `214 + b`; command forward dash with graze |
| **1210-1212**| `Meirin_Skill.st` | Spiral Light Step C (螺光歩 - Rakkouho C) | Command: `214 + c`; faster forward teleport dash |
| **1220-1222**| `Meirin_Skill.st` | Intense Rainbow Fist B (烈虹拳 - Rekkouken B) | Command: `214 + b` (Alt skill); rapid continuous punches |
| **1230-1232**| `Meirin_Skill.st` | Intense Rainbow Fist C (烈虹拳 - Rekkouken C) | Command: `214 + c` (Alt skill); multi-hit rush combo |
| **1240-1241**| `Meirin_Skill.st` | Descending Flower Kick B (降華蹴 - Koukashuu B) | Command: `214 + b` (Alt skill); overhead flip axe kick |
| **1245-1246**| `Meirin_Skill.st` | Aerial Descending Flower Kick B (空中 降華蹴 B)| Air command: `214 + b`; diving heel kick |
| **1250** | `Meirin_Skill.st` | Descending Flower Kick C (降華蹴 - Koukashuu C) | Command: `214 + c` (Alt skill) |
| **1255-1256**| `Meirin_Skill.st` | Aerial Descending Flower Kick C (空中 降華蹴 C)| Air command: `214 + c` |
| **1300-1305**| `Meirin_Skill.st` | Yellow Earth-Shaking Stomp B (黄震脚 - Koushin脚 B)| Command: `22 + b`; earthquake ground stomp; unblockable low |
| **1310-1315**| `Meirin_Skill.st` | Yellow Earth-Shaking Stomp C (黄震脚 - Koushin脚 C)| Command: `22 + c`; full-screen earthquake shockwave |
| **1320-1325**| `Meirin_Skill.st` | Earth Dragon Wave B (地龍波 - Chiryuuha B) | Command: `22 + b` (Alt skill); erupting rock projectile |
| **1330-1335**| `Meirin_Skill.st` | Earth Dragon Wave C (地龍波 - Chiryuuha C) | Command: `22 + c` (Alt skill) |
| **1340-1342**| `Meirin_Skill.st` | Heavenly Dragon Kick B (天龍脚 - Tenryuukyaku B)| Command: `22 + b` (Alt skill); rising bicycle kicks |
| **1350,1346**| `Meirin_Skill.st` | Heavenly Dragon Kick C (天龍脚 - Tenryuukyaku C)| Command: `22 + c` (Alt skill); high damage finisher |

---

## 7. Spell Cards - Super Moves (สเปลการ์ด / ท่าไม้ตายสุดยอด)

| State ID | File | Description | Usage / timing |
|:---|:---|:---|:---|
| **2000** | `Meirin_Spell.st` | Colorful Typhoon (彩符「極彩颱風」) | 1-Card Cost; Command: Spell activation; spinning cyclone aura |
| **2200** | `Meirin_Spell.st` | Colorful Wind Chimes (彩光風鈴 - Saikou Fuurin) | 2-Card Cost; Command: `4 + y` or spell menu; homing light orbs |
| **2300** | `Meirin_Spell.st` | Star Pulse Bullet (星脈弾 - Seimyakudan) | 2-Card Cost; Command: `6 + y`; long-range concentrated ki blast |
| **2400** | `Meirin_Spell.st` | Great Peng Fist (大鵬拳 - Taihouken) | 3-Card Cost; Command: `2 + y`; explosive counter punch |
| **2500** | `Meirin_Spell.st` | Earth & Sky Dragon Kick (地龍天龍脚) | 3-Card Cost; Command: `z`; multi-hit sweeping dragon kicks |
| **2700** | `Meirin_Spell.st` | Fierce Tiger Inner Energy (猛虎内勁 - Moukonaikei)| 4-Card Cost; Command: `z`; massive attack & armor boost state |
| **2800** | `Meirin_Spell.st` | Colorful Chaotic Dance (彩光乱舞 - Saikou Ranbu) | 4-Card Cost; Command: `4 + z`; cinematic rush combo attack |
| **2900** | `Meirin_Spell.st` | Earth-Turning Star Pulse Bullet (星脈地転弾) | 5-Card Cost; Command: `6 + z`; screen-filling mega ki explosion |
| **3000** | `Meirin_Spell.st` | Colorful Lotus Palm (華符「彩光蓮華掌」) | 5-Card Cost; Command: `2 + z`; ultimate cinematic lethal palm strike |
| **3020-3025**| `Meirin_Spell.st` | Lotus Palm Cinematic Hit (สถานะศัตรูถูกตรึง) | Target control states during Lotus Palm animation |

---

## 8. Hit Reactions, Damage & Knockdown (สถานะเมื่อโดนโจมตีและล้ม)

| State ID | File | Description | Usage / timing |
|:---|:---|:---|:---|
| **5000** | `common1.cns` | Stand Hit Light/Med (โดนตีระดับเบา/กลางขณะยืน) | Hitstun; Anim 5000 (Light), Anim 5001 (Med) |
| **5010** | `common1.cns` | Stand Hit Heavy (โดนตีระดับหนักขณะยืน) | Severe hitstun; Anim 5010 |
| **5020** | `common1.cns` | Stand Knockback (โดนซัดถอยหลัง) | Recoil knockback; Anim 5020 |
| **5030** | `common1.cns` | Air Hitstun (โดนตีกลางอากาศ) | Hit reaction while airborne; Anim 5030 |
| **5050** | `common1.cns` | Air Fall (กระเด็นลอยตกสู่พื้น) | Airborne tumble; can tech/recover before landing |
| **5070** | `common1.cns` | Tripped / Sweep Hit (โดนปัดขาล้ม) | Low sweep reaction; untechable knockdown; Anim 5070 |
| **5080** | `common1.cns` | Downed Hit (โดนโจมตีซ้ำขณะนอน) | OTG (On The Ground) hitstun; Anim 5080 |
| **5100** | `common1.cns` | Hit Ground Bounce (กระแทกพื้น) | Impact with ground surface; Anim 5100 |
| **5110** | `common1.cns` | Downed on Ground (นอนคว่ำ/หงายบนพื้น) | Knockdown state; temporarily invincible |
| **5120** | `common1.cns` | Get Up / Wakeup (ลุกขึ้นยืน) | Recovery animation after knockdown; invulnerable frames |
| **5150** | `common1.cns` | Defeat / KO (พ่ายแพ้ / หมดสภาพต่อสู้) | Life reached 0; match loss animation; Anim 5150 |

---

## 9. Helper Entities & Bullet States (ตัวช่วย เอฟเฟกต์ และลูกกระสุน)

| State ID | File | Description | Usage / timing |
|:---|:---|:---|:---|
| **4040-4950**| `Meirin_Helper.st` | UI, Gauge & Weather Monitors | Spawns spirit orb UI, weather icons, card deck display |
| **7000-7110**| `Meirin_Helper.st` | Chi Bullet & Shockwave Projectiles | Entity states for 5B, 6B, 2B, 5C, 6C projectiles |
| **7351** | `Meirin_Helper.st` | Homing Bullet Logic Entity | Calculates homing vector toward opponent |
| **10190-10198**|`Meirin_common.st` | Intro Character Helpers | Spawns Reimu, Marisa, etc. during intro animation |
| **11000-11350**|`Meirin_Skill.st`  | Skill Effects & Trailing Helpers | Shockwaves, ground dust, and trailing light particles |
| **12000-12910**|`Meirin_Spell.st`  | Spell Card Screen Filters & Explosions | Full-screen flash, darken background, and beam helpers |

---

## 💡 Quick Reference for AI Bot Programming (สรุป State สำคัญสำหรับการเขียน AI)

สำหรับการเขียน AI Controller (เช่น ใน `distance_ai.py` หรือ State Machine Bot):

1. **เช็คสถานะการเคลื่อนไหวพื้นฐาน**:
   - `state == 0` : ศัตรูยืนนิ่ง (เปิดโอกาสให้เข้าทำได้)
   - `state == 20` : กำลังเดิน
   - `state in [40, 50, 51]` : ลอยอยู่กลางอากาศ (ใช้ท่าต่อต้านอากาศยาน เช่น `623B` หรือ `Jump JA/J8A`)
   - `state in [100, 110]` : กำลังแดชพุ่งเข้ามา (เตรียมตั้งการ์ดหรือสวนกลับ)

2. **เช็คว่าเราโดนโจมตี / ล้มอยู่หรือไม่**:
   - `state in [5000, 5010, 5020, 5030, 5050, 5070, 5100, 5110]` : อยู่ในสภาวะ Hitstun หรือล้มอยู่ (ยังรับคำสั่งไม่ได้)
   - `state == 5120` : กำลังลุกขึ้น (Wakeup) เตรียมใส่คำสั่งป้องกันหรือสวนกลับ

3. **เช็คการป้องกัน (Blocking)**:
   - `state in [120, 130, 131, 132, 150, 152, 154]` : ติดการ์ด

4. **ท่าโจมตีทำดาเมจของ Meiling (P1)**:
   - ระยะประชิดมาก ($d < 60$): ต่อยเบา `200` (5A), นั่งต่อย `400` (2A), หรือทุ่ม `260` (a+b)
   - ระยะกลาง ($60 \le d \le 160$): หมัดหนัก `220` (6A), ท่ากวาดล่าง `410` (3A), สกิลพุ่งชก `1200` (214B)
   - ระยะไกล ($d > 160$): ยิงปราณ `300` (5B), ลำแสงเลเซอร์ `360` (6C), หรือปล่อยระเบิดพลัง `350` (5C)
