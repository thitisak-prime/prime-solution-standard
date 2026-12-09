# prime-solution-standard

มาตรฐานการเขียนโค้ดและเวิร์กโฟลว์ของ Prime Solution ในรูปแบบ plugin สำหรับ AI

อ่านเพิ่มเติมได้ที่ https://claude.ai/artifact/4aCce2knwWimy7QhKoeM6d#ff753d3a-20da

## โครงสร้าง
```
.claude-plugin/marketplace.json     รายชื่อ plugin ใน repo
plugins/prime/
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
| branch-name | อัตโนมัติ (ตั้งชื่อ branch ตอนเริ่มพัฒนา) |
| pr-description | อัตโนมัติ (กรอกรายละเอียด PR ตามแม่แบบ ตอนเปิด PR) |
| new-project | เรียกใช้เอง `/new-project` |
| code-review | เรียกใช้เอง `/code-review` |
| review-local | เรียกใช้เอง `/review-local fe=<หน้าบ้าน> be=<หลังบ้าน> [commit=<sha>]` |
| plan-dev | เรียกใช้เอง `/prime:plan-dev <งานที่จะทำ> fe=<หน้าบ้าน> be=<หลังบ้าน>` ได้แผนเป็นหน้า HTML (ใน Claude เผยแพร่เป็น artifact ให้ด้วย) |
| blueprint-case | เรียกใช้เอง `/prime:blueprint-case <เล่าปัญหา หรือเรื่องที่จะแก้>` เพิ่ม/แก้เคสใน blueprint แล้วส่งขึ้น GitHub ให้เอง (ใส่ `pr` เพื่อเปิด PR แทน) |
| jira | เรียกใช้เอง `/prime:jira <เล่างาน หรือ PSD-123 สิ่งที่จะแก้>` สร้างการ์ด Jira ตามแบบ Prime (User Story, Context, AC แบ่งกลุ่ม, Out of Scope) หรือแก้การ์ดเดิม ผ่าน Atlassian connector |
| review-git | เรียกใช้เอง `/review-git <ลิงก์ PR>` (วางได้ 1–2 ลิงก์ หน้าบ้าน/หลังบ้าน) ต้องมี [GitHub CLI](https://cli.github.com) และ `gh auth login` |

## กฎการตั้งชื่อ (สรุป)

ใช้กับ **โค้ดใหม่เท่านั้น** ไม่ rename ของเดิม ยกเว้นมีคนสั่งให้แก้ตรงๆ
รายละเอียดเต็ม: [vue.md](plugins/prime/skills/naming-convention/references/vue.md) · [go.md](plugins/prime/skills/naming-convention/references/go.md)

### Vue 3 + TypeScript
| สิ่งที่ตั้งชื่อ | รูปแบบ | ตัวอย่าง |
|---|---|---|
| โฟลเดอร์ | kebab-case | `customer-order/` |
| Component | PascalCase (ไม่ใช้ `index.vue`) | `PackingCreate.vue` |
| Store / Type / Service | kebab-case + ประเภท | `packing-detail.store.ts`, `packing-list.type.ts`, `packing-api.service.ts` |
| Composable | `useXxx.ts` (ยังไม่ยืนยัน) | `usePackingScan.ts` |
| ตัวแปร / ฟังก์ชัน | camelCase | `selectedRowKeys` |
| ฟังก์ชันรับ event | `handle` + เหตุการณ์ | `handleCloseCarton` |
| Boolean | `is` / `has` / `can` / `should` | `isLoading` |
| Pinia store | `use` + ชื่อ + `Store` | `usePackingDetailStore` |
| Props / emits ใน template | kebab-case | `:data-product`, `@remove-row` |
| ค่าคงที่ | UPPER_SNAKE_CASE | `MAX_PAGE_SIZE` |
| Type ส่งไป / รับจาก API | PascalCase + `Request` / `Response` | `CancelPackingRequest` |
| Type ฟอร์ม / แถวตาราง | PascalCase + `Form` / `Row` | `PackingSearchForm`, `PackingOutboundRow` |

### Go
| สิ่งที่ตั้งชื่อ | รูปแบบ | ตัวอย่าง |
|---|---|---|
| ไฟล์ | kebab-case | `cancel-packing.go`, `cancel-packing_test.go` |
| Package / โฟลเดอร์ package | ตัวเล็กคำเดียว | `package packing` |
| Exported | PascalCase | `CancelPacking` |
| ภายใน package | camelCase | `generatePackageNo` |
| ตัวย่อ | ตัวใหญ่ทั้งคำ | `TenantID`, `GetPackingSO`, `BaseURL` |
| Request / Response struct | action + `Request` / `Response` | `CancelPackingRequest` |
| ค่าคงที่ | PascalCase / camelCase | `StatusCanceled` |
| Receiver | 1–2 ตัวอักษร | `func (p *Packing)` |

### ร่วมกัน
| สิ่งที่ตั้งชื่อ | รูปแบบ | ตัวอย่าง |
|---|---|---|
| ตาราง / คอลัมน์ DB | snake_case | `packing_item`, `create_dtm` |
| JSON field / json tag | snake_case ตรงกับชื่อ field | `PackingItemID` → `"packing_item_id"` |
| API route | kebab-case | `POST /packing/get-packing-so` |
| Comment | ภาษาไทย 1 บรรทัด อธิบายเหตุผล | `// ปิด packing ก่อน เพราะ outbound ต้องเห็นสถานะใหม่` |

### Branch
`<type>/<เรื่อง>` ตัวเล็ก kebab-case ภาษาอังกฤษ 2–5 คำ เช่น `feat/alternative-unit` `fix/pack-confirm-double-submit`
type: `feat` `fix` `hotfix` `refactor` `chore` `docs` · ห้าม `feature/` ห้ามชื่อคน ชื่อลูกค้า วันที่ · branch ถาวรและ branch เก่าไม่ต้อง rename

## ติดตั้ง

สกิลเขียนตามมาตรฐานเปิด [Agent Skills](https://agentskills.io) (`SKILL.md`) จึงใช้ได้กับ AI หลายตัว

### Claude Code (แบบ plugin)
```
/plugin marketplace add https://github.com/thitisak-prime/prime-solution-standard.git
/plugin install prime@prime
```
อัปเดต: `/plugin marketplace update prime` (Claude Code เห็นเวอร์ชันใหม่จาก `version` ใน `plugin.json`)

### Codex, Cursor, GitHub Copilot, Gemini CLI และตัวอื่น (ใช้สคริปต์)
clone ครั้งเดียว แล้วรันสคริปต์

```
git clone https://github.com/thitisak-prime/prime-solution-standard.git
cd prime-solution-standard
```

Windows (PowerShell):
```powershell
.\scripts\install.ps1 -Agent codex                          # ติดตั้งให้ทุกโปรเจกต์
.\scripts\install.ps1 -Agent codex,cursor -Scope project -ProjectPath ..\prime-wms-web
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

`-ProjectPath` ใส่ path เต็มหรือ path แบบ relative ก็ได้ สคริปต์หาโฟลเดอร์สกิลจากที่อยู่ของตัวเอง จึงใช้ได้ทุกเครื่องไม่ว่าจะ clone ไว้ที่ไหน

อัปเดตสกิล: รันคำสั่งเดิมเพิ่ม `-Update` (PowerShell) หรือ `UPDATE=1` (bash) สคริปต์จะ `git pull` แล้วติดตั้งทับให้

```powershell
.\scripts\install.ps1 -Agent codex -Update
```

### เรียกใช้สกิลแบบ manual
| AI | วิธีเรียก |
|---|---|
| Claude Code (plugin) | `/prime:review-local fe=..\prime-wms-web be=..\prime-wms-packing-core` |
| Codex | `$new-project`, `$review-local fe=... be=...` หรือ `/skills` |
| ตัวอื่น | ดูเอกสารของแต่ละตัว |
