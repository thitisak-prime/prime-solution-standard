# prime-solution-standard

มาตรฐานการเขียนโค้ดและเวิร์กโฟลว์ของ Prime Solution ในรูปแบบ plugin สำหรับ AI

## โครงสร้าง
```
.claude-plugin/marketplace.json     รายชื่อ plugin ใน repo
plugins/prime-standard/
  .claude-plugin/plugin.json        ข้อมูล plugin
  skills/                           สกิลทั้งหมด
  agents/                           subagent (ยังว่าง)
  hooks/hooks.json                  hook (ยังว่าง)
scripts/install.ps1 / install.sh    ติดตั้งให้ AI ตัวอื่น
docs/writing-skills.md              วิธีเขียนสกิล
```

## สกิล
| สกิล | ประเภท |
|---|---|
| naming-convention | อัตโนมัติ |
| code-style | อัตโนมัติ |
| commit-message | อัตโนมัติ |
| new-project | เรียกใช้เอง `/new-project` |
| code-review | เรียกใช้เอง `/code-review` |

## ติดตั้ง

สกิลเขียนตามมาตรฐานเปิด [Agent Skills](https://agentskills.io) (`SKILL.md`) จึงใช้ได้กับ AI หลายตัว

### Claude Code (แบบ plugin)
```
/plugin marketplace add thitisak-prime/prime-solution-standard
/plugin install prime-standard@prime-solution
```

### Codex, Cursor, GitHub Copilot, Gemini CLI และตัวอื่น (ใช้สคริปต์)
clone repo นี้ก่อน แล้วรัน

Windows (PowerShell):
```powershell
.\scripts\install.ps1 -Agent codex                          # ติดตั้งให้ทุกโปรเจกต์
.\scripts\install.ps1 -Agent codex,cursor -Scope project -ProjectPath E:\primesolutionstudio\prime-wms-web
```

macOS / Linux / Git Bash:
```bash
./scripts/install.sh codex
SCOPE=project PROJECT=../prime-wms-web ./scripts/install.sh codex cursor
```

| `-Agent` | user (ทุกโปรเจกต์) | project (เฉพาะโปรเจกต์) |
|---|---|---|
| `codex` / `agents` | `~/.agents/skills` | `.agents/skills` |
| `claude` | `~/.claude/skills` | `.claude/skills` |
| `copilot` | `~/.copilot/skills` | `.github/skills` |
| `cursor` | `~/.cursor/skills` | `.cursor/skills` |
| `gemini` | `~/.gemini/skills` | `.gemini/skills` |

อัปเดตสกิล: `git pull` แล้วรันสคริปต์ซ้ำ (สคริปต์จะเขียนทับสกิลชื่อเดิม)

### เรียกใช้สกิลแบบ manual
| AI | วิธีเรียก |
|---|---|
| Claude Code | `/new-project` |
| Codex | `$new-project` หรือ `/skills` |
| ตัวอื่น | ดูเอกสารของแต่ละตัว |
