---
name: pr-description
description: Apply the Prime Solution pull request template whenever creating a pull request or writing, filling in or updating a PR description/body for a Prime Solution repo.
user-invocable: false
---

# PR Description

> ประเภท: อัตโนมัติ: AI ใช้เองทุกครั้งที่จะเปิด PR หรือเขียนรายละเอียด PR

## แม่แบบ
- ถ้า repo มี `.github/pull_request_template.md` ให้ใช้ของ repo นั้น
- ถ้าไม่มี ใช้ [references/pr-template.md](references/pr-template.md)
- คงหัวข้อและลำดับตามแม่แบบ ลบคอมเมนต์ `<!-- -->` ที่กรอกแล้วออก
- เขียนภาษาไทย กระชับ ชื่อไฟล์ ฟังก์ชัน API ใส่ในเครื่องหมาย `` ` ``

## 1. เก็บข้อมูล (อ่านอย่างเดียว)
```
git branch --show-current
git log --oneline <base>..HEAD
git diff --stat <base>...HEAD
git diff <base>...HEAD
```
- `base` คือ branch ปลายทางของ PR ถ้าผู้ใช้ไม่บอกและเดาจาก branch ไม่ได้ ให้ถาม
- ดูจาก base ว่าเป็น PR ขั้นไหน: เข้า `Develop` · เข้า `<ลูกค้า>-uat` · เข้า `<ลูกค้า>-main` / `-prod` · หรืองานพอร์ตข้ามลูกค้า ใช้เลือกว่าหัวข้อ "ทดสอบ" ต้องใส่อะไร
- ถ้ามีแผนจาก plan-dev (`docs/plans/*.html`) ของงานนี้ ใช้เป็นที่มาของ "ทำไม" ความเสี่ยง และวิธีทดสอบ
- ถ้าเปิด repo อื่นของงานเดียวกันได้ (หน้าบ้าน/หลังบ้าน) หรือมี `gh` ให้หา PR ที่ใช้ branch ชื่อเดียวกัน (`gh pr list -R <repo> --head <branch>`) แล้วใส่ใน "PR ที่ต้องไปพร้อมกัน"

## 2. กรอกจากหลักฐานเท่านั้น
| หัวข้อ | กรอกจาก |
|---|---|
| Ticket | ข้อความของผู้ใช้ หรือ commit message ไม่เจอให้ถาม ถ้าผู้ใช้ไม่มีให้เขียน "ไม่มี" |
| ทำไม · ทำอะไร | สิ่งที่ผู้ใช้เล่า แผน และ diff · hotfix ต้องมีอาการ สาเหตุ สิ่งที่แก้ |
| จุดที่อยากให้รีวิว | logic ที่ซับซ้อนหรือเสี่ยงใน diff · PR เกิน ~10 ไฟล์ ให้เรียงลำดับไฟล์ที่ควรอ่าน |
| ผลกระทบ | ติ๊กเฉพาะข้อที่ diff แสดงจริง: struct/response ของ API เปลี่ยน · ไฟล์ migration · โค้ดเรื่อง auth/สิทธิ์/secret · โค้ดที่ผูกกับลูกค้ารายเดียว · ไม่มีเลยให้ลบหัวข้อ |
| ต้องทำตอน deploy | ไฟล์ migration/seed ใน diff · key ใหม่ใน config/env · ลำดับ deploy ถ้ามี PR คู่ |
| ต้องขึ้นหลังฟีเจอร์ไหน | branch ที่งานนี้แตกออกมาหรือพึ่งพา ไม่มีให้เขียน "ไม่มี" |
| ความเสี่ยงและวิธีถอยกลับ | ถอยด้วย revert ได้ไหม · migration มี down ไหม · ข้อมูลที่เขียนไปแล้วต้องแก้มือไหม · สิ่งที่ควรดูหลัง deploy |
| ทดสอบ | เทสต์ที่รันจริงพร้อมผล · ขั้นตอนให้ Tester (เมนู หรือ request ใน Bruno + ผลที่คาดหวัง) ตามขั้นของ PR |
| เช็คก่อนขอรีวิว | ติ๊กเฉพาะข้อที่ตรวจแล้วจริง ข้อที่ยังไม่ได้ตรวจให้เว้นไว้ |

**ห้ามแต่ง** เลข ticket ผลเทสต์ ผล QA ลิงก์ PR หรือภาพหน้าจอ สิ่งที่ไม่รู้ให้ใส่
`<!-- TODO: <สิ่งที่ต้องเติม> -->` ไว้ในหัวข้อนั้น แล้วบอกผู้ใช้เป็นรายการ

## 3. ส่งผล
1. แสดงร่างให้ผู้ใช้ดู พร้อมรายการ TODO ที่ผู้ใช้ต้องเติม
2. เปิด PR หรือแก้ PR บน GitHub เมื่อผู้ใช้สั่งเท่านั้น:
   `gh pr create --base <base> --title "<หัวข้อ>" --body-file <ไฟล์>` หรือ `gh pr edit <n> --body-file <ไฟล์>`
   ห้าม push branch เองถ้าผู้ใช้ไม่ได้สั่ง
3. หัวข้อ PR: สรุปสั้นตาม type ของ branch เช่น branch `fix/pack-confirm-double-submit` → `fix: กันกดยืนยันแพ็คซ้ำ`
