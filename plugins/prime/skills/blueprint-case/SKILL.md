---
name: blueprint-case
description: Add a new customer problem case to the Prime Solution blueprint repo, or update an existing one (status, cause, fix, wireframe), and publish it straight to GitHub so the blueprint site rebuilds.
argument-hint: "<เล่าปัญหา หรือบอกเรื่องที่จะแก้ / ลิงก์หน้าเรื่อง> [pr] [repo=owner/name]"
disable-model-invocation: true
---

# Blueprint Case

> ประเภท: เรียกใช้เอง: `/prime:blueprint-case` (Claude) หรือ `$blueprint-case` (Codex)

เพิ่มเคสปัญหาลูกค้าใหม่ หรือแก้เคสเดิม ใน repo blueprint แล้วส่งขึ้น GitHub ให้เอง
ผู้ใช้ไม่ต้อง commit หรือ push เอง เว็บ blueprint (Vercel) จะสร้างหน้าใหม่ภายในประมาณ 1 นาที
**ห้ามส่งขึ้น GitHub ก่อนผู้ใช้ยืนยันร่าง**

## 1. รับค่า
| ค่า | ความหมาย |
|---|---|
| ข้อความ | เล่าปัญหาใหม่ หรือบอกว่าจะแก้เรื่องไหนอย่างไร วางลิงก์หน้าเรื่องบนเว็บได้ (`.../viewer/#<feature>/<เรื่อง>`) |
| `pr` | ไม่ส่งเข้า `main` ตรง แต่เปิด PR ให้คนตรวจก่อน |
| `repo=` | repo blueprint ค่าเริ่มต้น `thitisak-prime/blueprint-prime` |

ต้องมี `gh` ที่ login แล้ว (`gh auth status`) และมีสิทธิ์เขียน repo ถ้าไม่ผ่าน บอกผู้ใช้ให้รัน `gh auth login` แล้วหยุด

## 2. เตรียม repo
- ถ้าในเครื่องมีโฟลเดอร์ blueprint-prime ที่ remote ตรงกับ `repo` และไม่มีงานค้าง (`git status` ว่าง): `git pull --ff-only` แล้วใช้โฟลเดอร์นั้น
- ไม่อย่างนั้น clone ชั่วคราว: `gh repo clone <repo> <โฟลเดอร์ชั่วคราว> -- --depth 1` แล้วลบทิ้งเมื่อเสร็จ
- ห้ามแตะงานค้างของผู้ใช้ในโฟลเดอร์เดิม

## 3. เพิ่มหรือแก้
อ่านรูปแบบจาก `templates/problem.md`, `templates/feature.md`, `templates/wireframe.html` ใน repo เสมอ ห้ามจำเอง

**ตัดสินว่าเป็นเรื่องใหม่หรือเรื่องเดิม**
- มีลิงก์หน้าเรื่อง หรือ path ไฟล์ → แก้เรื่องนั้น
- ไม่มี → ค้น `features/*/problems/*.md` จาก title, อาการ, ชื่อไฟล์ ถ้าเจอเรื่องที่คล้าย ให้ถามผู้ใช้ว่าจะแก้เรื่องเดิมหรือเพิ่มใหม่ ห้ามสร้างเรื่องซ้ำเอง

**เรื่องใหม่**
- เลือก feature ที่มีอยู่ใน `features/` ถ้าไม่มี feature ที่ตรง ให้เสนอสร้างใหม่ (`features/<kebab-case>/feature.md`) และถามก่อน
- ชื่อไฟล์: `features/<feature>/problems/<เรื่อง-kebab-case-ภาษาอังกฤษ>.md`
- frontmatter: `title` 1 บรรทัดมองจากมุมผู้ใช้ · `side` fe/be/x · `status` open/wip/done · `repos` · `files` · `wireframe` (ถ้ามี) · `date` วันนี้
- ครบ 4 หัวข้อ: อาการ · สาเหตุ · วิธีแก้ · วิธีป้องกัน ข้อที่ยังไม่รู้ให้เขียนว่า "ยังไม่ทราบ" ห้ามแต่ง
- ถ้าปัญหาเกี่ยวกับหน้าจอ ทำ wireframe จากแม่แบบ ใส่ class `hot` ตรงจุดที่เกิดปัญหา และอ้างชื่อไฟล์ใน `wireframe:`

**เรื่องเดิม**
- แก้เฉพาะส่วนที่ผู้ใช้บอก เช่น เปลี่ยน `status` เติมวิธีแก้ ใส่เลข PR เพิ่ม wireframe
- ห้ามเขียนทับเนื้อหาเดิมที่ผู้ใช้ไม่ได้สั่ง ห้ามเปลี่ยนชื่อไฟล์ (ลิงก์เดิมจะเสีย)

**ข้อมูลที่ห้ามใส่** ชื่อคนจริง เบอร์โทร ที่อยู่ ราคา/สัญญา secret รหัสผ่าน ถ้าผู้ใช้เล่ามา ให้ตัดออกและบอกว่าตัดอะไร
ชื่อลูกค้า (เช่น Crossmax) ใส่ได้เฉพาะเมื่อผู้ใช้ตั้งใจให้ใส่

## 4. ตรวจและยืนยัน
1. รัน `node scripts/build.mjs` ถ้ามี Node ต้องไม่มีคำเตือนจากไฟล์ที่เพิ่งเพิ่มหรือแก้ (`viewer/data.js` ที่ได้ไม่ต้อง commit ถ้าไม่ได้เปลี่ยนอย่างอื่น Vercel สร้างใหม่เอง)
2. แสดงร่างให้ผู้ใช้: เรื่องใหม่ → เนื้อหาไฟล์ทั้งหมด · เรื่องเดิม → `git diff`
3. ถามว่าส่งขึ้นได้ไหม แก้ตรงไหน **ส่งหลังได้คำตอบเท่านั้น**

## 5. ส่งขึ้น GitHub
commit เดียว ข้อความ: `case: add <เรื่อง>` หรือ `case: update <เรื่อง>`

- ค่าเริ่มต้น: commit แล้ว `git push origin main`
  push ไม่ผ่านเพราะมีคนส่งก่อน → `git pull --rebase` แล้ว push ใหม่ 1 ครั้ง ยังไม่ผ่านให้บอกผู้ใช้
  push ไม่ผ่านเพราะ `main` ถูกป้องกัน → เปลี่ยนเป็นแบบ `pr` และบอกผู้ใช้
- แบบ `pr`: สร้าง branch `docs/case-<เรื่อง>` push แล้ว `gh pr create --base main` ใส่สรุปเรื่องใน body

## 6. แจ้งผล
บอกผู้ใช้ไม่เกิน 3 บรรทัด: เพิ่มหรือแก้เรื่องอะไร · ลิงก์หน้าเรื่อง `https://<โดเมนเว็บ>/viewer/#<feature>/<ชื่อไฟล์ไม่มี .md>` (ไม่รู้โดเมนให้บอกแค่ path) · ถ้าเป็น PR ให้ลิงก์ PR
