# Claude Code Custom Skills

คอลเลกชัน Custom Skill สำหรับ [Claude Code](https://claude.ai/code) ที่ช่วยเพิ่มประสิทธิภาพการพัฒนา

## Skills ที่มี

### `/go-code-review`

ตรวจสอบ Go code ตาม **8 หัวข้อหลัก** ก่อน merge เข้า production

| หัวข้อ | ระดับ |
|--------|-------|
| Error Handling | 🔴 Critical |
| SQL Injection | 🔴 Critical |
| Panic Check | 🔴 Critical |
| Unclosed Transactions / Resources | 🔴 Critical |
| Memory Leak | 🟡 Warning |
| Context Propagation | 🟡 Warning |
| Debug Code Cleanup | 🟡 Warning |
| Unit Test Presence | ℹ️ Info |

**วิธีใช้:**

```
# รีวิวทั้งไฟล์
/go-code-review api/admin/foo_handler.go

# รีวิวเฉพาะ function
/go-code-review api/admin/foo_handler.go/CreateHandler

# รีวิวทุกไฟล์ที่เปลี่ยนใน branch ปัจจุบัน
/go-code-review
```

---

## การติดตั้ง

### macOS / Linux

```bash
git clone https://github.com/<your-username>/claude-code-skills.git
cd claude-code-skills
chmod +x install.sh
./install.sh
```

### Windows (PowerShell)

```powershell
git clone https://github.com/<your-username>/claude-code-skills.git
cd claude-code-skills
.\install.ps1
```

> **หมายเหตุ:** หลังติดตั้งให้ restart Claude Code เพื่อให้ skill ถูกโหลด

---

## โครงสร้างไฟล์

```
.
├── go-code-review/
│   └── go-code-review.md   # skill definition
├── install.sh               # installer สำหรับ macOS/Linux
├── install.ps1              # installer สำหรับ Windows
└── README.md
```

Skill แต่ละตัวจะถูก copy ไปที่ `~/.claude/commands/` (Mac/Linux) หรือ `%USERPROFILE%\.claude\commands\` (Windows) ซึ่งเป็น path ที่ Claude Code โหลด custom slash commands

## เพิ่ม Skill ใหม่

สร้างไฟล์ `.md` ในโฟลเดอร์ย่อย แล้วรัน install script อีกครั้ง ไฟล์จะถูก copy เข้า commands directory โดยอัตโนมัติ
