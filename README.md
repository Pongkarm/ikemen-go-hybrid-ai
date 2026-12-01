# Ikemen GO Hybrid AI (th123_Meirin — v5.6)

โปรเจกต์บอท AI สำหรับเกมต่อสู้บน **Ikemen GO (macOS)** ที่ผสมผสาน **Bayes Decision + Q-Learning + Frame Data + Opponent Book** สำหรับควบคุมตัวละคร `th123_Meirin` โดยสื่อสารกับตัวเกมผ่าน Lua Telemetry Mod และจำลองการกดปุ่มคีย์บอร์ดแบบ Real-time

> **หมายเหตุสำคัญเรื่องไฟล์เกมต้นฉบับ:**  
> Repository นี้ **ไม่ได้อัปโหลดไฟล์ตัวเกม Ikemen GO (`I.K.E.M.E.N-Go.app`), โฟลเดอร์ `venv/`, ไฟล์ log และไฟล์ backup** เพื่อไม่ให้ขนาดโปรเจกต์ใหญ่เกินไป  
> กรุณาดาวน์โหลดตัวเกมต้นฉบับเวอร์ชัน macOS จากเว็บไซต์ทางการของ Ikemen GO:  
> 🔗 **https://ikemen-engine.github.io**

---

## 1. โครงสร้างโปรเจกต์ (Project Structure)

```text
Ikemen_GO-v1.0.0-macos/
├── hybrid_ai.py              # สมอง AI หลัก (v5.6: Hybrid Bayes + Q-Learning + Self-Test)
├── run_matches.py            # สคริปต์รันแข่ง/เทรนอัตโนมัติหลายแมตช์ต่อเนื่อง
├── build_frame_data.py       # สคริปต์อ่านไฟล์ท่าของ th123_Meirin เพื่อสร้าง meirin_frame_data.json
├── distance_ai.py            # สคริปต์ AI พื้นฐานตามระยะห่าง (Baseline)
├── ai_model.json             # โมเดล Q-Table / ค่าที่บอทเรียนรู้แล้ว
├── opponent_profiles.json    # Opponent Book: สถิติการแพ้-ชนะและอัตราโดนขัดท่าแยกตามคู่แข่ง
├── meirin_frame_data.json    # ข้อมูล Startup/Active/Recovery Frame และระยะท่าของ th123_Meirin
├── requirements.txt          # ไลบรารี Python ที่ต้องติดตั้งเพิ่ม (pynput)
├── .gitignore                # กรอง venv, ตัวเกมต้นฉบับ, logs และ *_backup.* ออก
├── data/
│   └── select.def            # รายชื่อตัวละครที่ลงทะเบียนในเกม
├── external/
│   └── mods/                 # Lua mods สำหรับอ่านสถานะ P1/P2 จากเกม (shared_telemetry.lua ฯลฯ)
└── chars/                    # ตัวละคร Custom 6 ตัวสำหรับฝึกและทดสอบ
    ├── th123_Meirin/         # ตัวละครหลักที่บอทควบคุม
    ├── Zimi_Chirno/
    ├── TFS_Lilly/
    ├── nakoruru_pots/
    ├── Uzeusama/
    └── Bison/
```

---

## 2. สรุปความสามารถหลักในเวอร์ชันล่าสุด (v5.6)

- **ระบบกันท่าช้ากลางอากาศ (`RATE_GATED_AIR_ACTIONS`):** ตรวจจับ `AIR_SHOOT_B` และ `AIR_SHOOT_C` — หากข้อมูลใน `opponent_profiles.json` ระบุว่าคู่แข่งตัวนั้นขัดท่าได้ตั้งแต่ **35% ขึ้นไป** บอทจะงดใช้ท่าดังกล่าวทันที
- **Commit Tracking (`CommitTracker`):** นับจังหวะการออกท่าและการกดซ้อนให้ถูกต้อง โดยรอให้ท่าจบจริงหรือเปลี่ยน State ก่อนบันทึกผลเข้า Opponent Book
- **Auto-Pause เมื่อสลับหน้าต่าง:** บน macOS บอทจะหยุดส่งปุ่มอัตโนมัติเมื่อหน้าต่างเกมไม่ได้ถูก Focus (ปิดได้ด้วย `--no-focus-check`)

---

## 3. สิ่งที่ต้องเตรียมและวิธีติดตั้ง (Prerequisites & Installation)

### 3.1 ดาวน์โหลดตัวเกมต้นฉบับ
1. ดาวน์โหลด **Ikemen GO (macOS)** จาก https://ikemen-engine.github.io แล้วแตกไฟล์
2. นำไฟล์ทั้งหมดใน Repository นี้ไปวางทับในโฟลเดอร์ `Ikemen_GO-v1.0.0-macos`

### 3.2 ติดตั้ง Python & ไลบรารี (`venv` + `requirements.txt`)
โปรเจกต์ใช้ **Python 3.10+** (ใช้ Standard Library เป็นหลัก และใช้ไลบรารีภายนอกเพียง **`pynput`** สำหรับส่งปุ่มคีย์บอร์ด)

```bash
# สร้าง virtual environment (ไม่ต้องอัปโหลดโฟลเดอร์นี้ขึ้น GitHub)
python3 -m venv .venv
source .venv/bin/activate

# ติดตั้งไลบรารีที่จำเป็น
pip install -r requirements.txt
```

### 3.3 ตั้งค่าสิทธิ์บน macOS (สำคัญมาก!)
เพื่อให้ Python (`pynput`) ส่งปุ่มคีย์บอร์ดเข้าสู่ตัวเกมได้ ต้องเปิดสิทธิ์ใน **System Settings > Privacy & Security** ให้กับแอปที่ใช้รัน (เช่น Terminal, iTerm2 หรือ VS Code):
1. **Accessibility** — เพิ่มและเปิดสวิตช์ให้ Terminal / IDE
2. **Input Monitoring** — เพิ่มและเปิดสวิตช์ให้ Terminal / IDE

---

## 4. วิธีใช้งาน (Usage)

### ทดสอบระบบภายใน (ไม่ต้องเปิดเกม)
```bash
python3 hybrid_ai.py --self-test
```

### รันบอทเดี่ยว (เปิดเกม Ikemen GO ค้างไว้ก่อน)
```bash
# โหมดเล่นจริง (ใช้โมเดลที่เทรนไว้ + เรียนรู้ Opponent Book เพิ่ม)
python3 hybrid_ai.py --mode play

# โหมดเทรน (เปิด Exploration เพื่อเก็บข้อมูลเข้า ai_model.json)
python3 hybrid_ai.py --mode train
```

### รันแข่ง / เทรนอัตโนมัติหลายแมตช์
```bash
python3 run_matches.py --matches 10 --p1 th123_Meirin --p2 Zimi_Chirno --mode play
```

### สร้างไฟล์ Frame Data ใหม่ (กรณีแก้ไฟล์ท่าของ Meirin)
```bash
python3 build_frame_data.py
```

---

## 5. การอัปขึ้น GitHub (สำหรับเจ้าของโปรเจกต์)

ไฟล์ `.gitignore` ถูกตั้งค่าให้ข้าม `venv/`, `.venv/`, `I.K.E.M.E.N-Go.app/`, `*.log` และ `*_backup.*` ไว้แล้ว หากต้องการ Push ขึ้น GitHub Repo ของคุณเองให้รัน:

```bash
git remote add origin <URL_ของ_GITHUB_REPO>
git push -u origin main
```
