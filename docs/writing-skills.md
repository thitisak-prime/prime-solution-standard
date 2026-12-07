# วิธีเขียนสกิล

## 2 ประเภท
| ประเภท | frontmatter | ทำงานเมื่อ |
|---|---|---|
| อัตโนมัติ | `user-invocable: false` | AI อ่าน `description` แล้วเลือกใช้เอง |
| เรียกใช้เอง | `disable-model-invocation: true` + ไฟล์ `agents/openai.yaml` | ผู้ใช้พิมพ์ `/ชื่อสกิล` (Claude) หรือ `$ชื่อสกิล` (Codex) |

สกิลแบบเรียกใช้เองต้องมี `agents/openai.yaml` เพื่อปิดการเรียกอัตโนมัติใน Codex:
```yaml
policy:
  allow_implicit_invocation: false
```

## ให้ใช้ได้กับ AI หลายตัว
- frontmatter ที่ทุกตัวอ่านได้แน่นอนมีแค่ `name` กับ `description`
- `user-invocable` / `disable-model-invocation` ใช้ได้เฉพาะ Claude ตัวอื่นจะไม่สนใจ
- อ้างไฟล์อื่นด้วย path แบบ relative (`references/vue.md`) ห้ามใช้ path ของเครื่อง
- อย่าเขียนคำสั่งที่ผูกกับเครื่องมือของ AI ตัวใดตัวหนึ่ง

## กติกา
- 1 สกิล = 1 โฟลเดอร์ใน `plugins/prime-standard/skills/<ชื่อ>/` มี `SKILL.md`
- ชื่อโฟลเดอร์ = `name` ใน frontmatter (ตัวเล็ก คั่นด้วย `-`)
- `description` ของสกิลอัตโนมัติต้องบอกชัดว่า "ใช้เมื่อ..."
- SKILL.md ให้สั้น รายละเอียดยาวเก็บใน `references/`
- กฎที่ห้ามพลาดจริงๆ ให้ทำเป็น hook ใน `hooks/hooks.json`
- แก้ plugin แล้วเพิ่ม `version` ใน `plugin.json`
