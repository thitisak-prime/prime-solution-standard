---
name: review-git
description: Review someone else's GitHub pull requests in a Prime Solution frontend (Vue) and/or backend (Go) repo and post review comments on the PR lines, written in plain Thai that non-developers can understand.
argument-hint: "<ลิงก์ PR 1–2 ลิงก์> หรือ fe=<PR หน้าบ้าน> be=<PR หลังบ้าน>"
disable-model-invocation: true
---

# Review Git

> ประเภท: เรียกใช้เอง — `/review-git` (Claude) หรือ `$review-git` (Codex)

รีวิว Pull Request ของคนอื่นบน GitHub แล้ว comment ลงบรรทัดที่มีปัญหาใน PR
**ห้ามโพสต์ก่อนผู้ใช้ยืนยัน · ห้าม approve / request changes / merge / แก้โค้ดของ PR**

## 1. รับค่า
อ่านจากข้อความที่ผู้ใช้พิมพ์ต่อท้ายคำสั่ง ($ARGUMENTS) รับได้ 2 แบบ:

**แบบง่าย: วางลิงก์ PR ได้เลย 1–2 ลิงก์**
```
/review-git https://github.com/prime-solution-dev/prime-wms-packing-core/pull/45
/review-git https://github.com/prime-solution-dev/prime-wms-web/pull/123 https://github.com/prime-solution-dev/prime-wms-packing-core/pull/45
```
แยกเองว่าลิงก์ไหนเป็นหน้าบ้านหรือหลังบ้าน จากไฟล์ที่ PR เปลี่ยน (`.go` = หลังบ้าน, `.vue` / `.ts` = หน้าบ้าน) แล้วบอกผู้ใช้ว่าแยกอย่างไร

**แบบระบุเอง: ใช้เมื่อแยกจากไฟล์ไม่ได้**

| ค่า | ความหมาย |
|---|---|
| `fe=` | PR หน้าบ้าน (Vue): URL หรือ `owner/repo#123` |
| `be=` | PR หลังบ้าน (Go): URL หรือ `owner/repo#45` |

- ไม่มีลิงก์หรือค่าใดเลย → ถามผู้ใช้ ห้ามเดา
- ให้มาแค่ repo ไม่มีเลข PR → `gh pr list -R <owner/repo>` แสดง PR ที่เปิดอยู่ แล้วถามว่าจะรีวิวอันไหน
- รับเฉพาะ PR บน GitHub (ลิงก์ที่มี `/pull/`) ถ้าเป็นลิงก์ commit, branch หรือเว็บอื่น ให้บอกผู้ใช้

## 2. เตรียมเครื่องมือ
ใช้ GitHub CLI (`gh`)
- `gh auth status` ไม่ผ่าน หรือไม่มี `gh` → บอกผู้ใช้ให้ติดตั้งและรัน `gh auth login` แล้วหยุดก่อน
- ถ้าผู้ใช้ไม่อยากใช้ `gh` ให้รีวิวต่อได้ แต่ส่งผลเป็นข้อความให้ผู้ใช้ไปโพสต์เอง

## 3. ดึง PR (ทำกับทุก PR ที่ระบุ)
```
gh pr view <n> -R <owner/repo> --json title,body,author,baseRefName,headRefName,headRefOid,files
gh pr diff <n> -R <owner/repo>
gh api repos/<owner>/<repo>/pulls/<n>/comments      # comment เดิม กันโพสต์ซ้ำ
```
ต้องดูบริบทนอก diff ให้เปิดไฟล์ที่ commit ของ PR: `gh api repos/<owner>/<repo>/contents/<path>?ref=<headRefOid>`

## 4. ตรวจ
- ใช้รายการเดียวกับ review-local: [../review-local/references/checklist.md](../review-local/references/checklist.md)
- มีทั้ง fe และ be → **ตรวจข้ามฝั่ง** ว่า URL, ชื่อ field และรูปแบบข้อมูลของ 2 PR ตรงกัน
- ปัญหาข้ามฝั่ง ให้ comment ทั้ง 2 PR และอ้างถึงอีก PR (`ดู owner/repo#45`)
- รายงานเฉพาะสิ่งที่อยู่ในส่วนที่ PR เปลี่ยน และยืนยันได้จากโค้ด ไม่แน่ใจให้เขียนเป็นคำถาม
- เรื่องที่มีคน comment ไว้แล้ว ไม่ต้องโพสต์ซ้ำ

## 5. ร่างและให้ผู้ใช้ยืนยัน
แสดงร่างทั้งหมดให้ผู้ใช้ดูก่อน: สรุปต่อ PR + รายการ comment แต่ละจุด (ไฟล์:บรรทัด + ข้อความ)
ถามว่าจะโพสต์ทั้งหมด เลือกบางข้อ หรือแก้ข้อความก่อน **โพสต์หลังได้คำตอบเท่านั้น**

รูปแบบ comment แต่ละจุด (ภาษาไทย สุภาพ ช่องละไม่เกิน 2 บรรทัด):
```
**[ร้ายแรง | ควรแก้ | เล็กน้อย]** หัวข้อสั้นๆ
**ปัญหา:** เกิดอะไรขึ้นกับผู้ใช้หรือข้อมูล (ภาษาคนทั่วไป)
**สาเหตุ:** ทำไมถึงเกิด อธิบายให้คนไม่เขียนโค้ดเข้าใจ
**วิธีแก้:** สั้นๆ 1 บรรทัด
```
ระดับและกติกาการเขียนเหมือน review-local: ยกสถานการณ์จริง, ศัพท์โค้ดที่จำเป็นให้อธิบายในวงเล็บ

## 6. โพสต์
ส่งเป็น review เดียวต่อ PR (event `COMMENT` เสมอ):
```
gh api repos/<owner>/<repo>/pulls/<n>/reviews --method POST --input review.json
```
`review.json`:
```json
{
  "commit_id": "<headRefOid>",
  "event": "COMMENT",
  "body": "สรุปการรีวิว: เจอ 1 ร้ายแรง, 2 ควรแก้ (รีวิวโดย AI ตามมาตรฐาน prime-solution-standard)",
  "comments": [
    { "path": "internal/services/packing-service/cancel-packing.go", "line": 47, "side": "RIGHT", "body": "..." }
  ]
}
```
- `line` ต้องเป็นบรรทัดที่อยู่ใน diff ของ PR ถ้าไม่อยู่ใน diff ให้ย้ายเรื่องนั้นไปไว้ใน `body` ของ review แทน
- โพสต์เสร็จ ส่งลิงก์ review ของแต่ละ PR ให้ผู้ใช้
- ไม่เจอปัญหา → ถามผู้ใช้ก่อนว่าจะโพสต์ comment สั้นๆ ว่าตรวจแล้วไม่พบปัญหาไหม
