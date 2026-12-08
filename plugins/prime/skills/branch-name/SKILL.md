---
name: branch-name
description: Apply Prime Solution git branch naming whenever creating, suggesting or checking out a new branch — including when a plan is approved and development is about to start.
user-invocable: false
---

# Branch Name

> ประเภท: อัตโนมัติ: AI ใช้เองทุกครั้งที่จะสร้างหรือเสนอชื่อ branch ใหม่ รวมถึงตอนวิเคราะห์เสร็จและกำลังจะเริ่มพัฒนา

## รูปแบบ
```
<type>/<เรื่อง>
```
- `เรื่อง` ภาษาอังกฤษ ตัวเล็ก kebab-case 2–5 คำ บอกว่าทำอะไร
- ตัวอย่าง: `feat/alternative-unit` `fix/pack-confirm-double-submit` `hotfix/pack-carton-orphan` `refactor/context-user-propagation`

| type | ใช้เมื่อ |
|---|---|
| `feat` | เพิ่มความสามารถใหม่ |
| `fix` | แก้บั๊ก |
| `hotfix` | แก้ด่วนบน production |
| `refactor` | ปรับโครงสร้างโค้ด ผลลัพธ์เหมือนเดิม |
| `chore` | config, pipeline, dependency, sync branch |
| `docs` | เอกสารอย่างเดียว |

## ห้าม
| ห้าม | ผิด | ถูก |
|---|---|---|
| `feature/` หรือ type นอกตาราง | `feature/cancel-pack` | `feat/cancel-pack` |
| ตัวพิมพ์ใหญ่ ช่องว่าง `_` | `Fix/Cancel_Pack` | `fix/cancel-pack` |
| ชื่อคน ชื่อลูกค้า ชื่อ env วันที่ | `dev-pond` `fix/confirm-pack-crossmax-main` `fix/bug-0812` | `fix/confirm-pack-retry-safe` |
| คำกว้างๆ หรือยาวเกิน 5 คำ | `feat/update` | บอกเรื่องจริง |
| ภาษาไทย | `fix/แก้ยกเลิกแพ็ค` | `fix/cancel-pack` |

## branch ถาวรและ branch เก่า
branch สภาพแวดล้อม เช่น `main`, `Develop`, `<ลูกค้า>-main`, `<ลูกค้า>-uat` และ branch เก่าที่ตั้งผิดกฎ **ห้าม rename** ยกเว้นผู้ใช้สั่งตรงๆ กฎนี้ใช้กับ branch ใหม่เท่านั้น

## ขั้นตอนเมื่อจะเริ่มพัฒนา
1. เลือก `type` และตั้ง `เรื่อง` จากงาน เช็คด้วย `git branch -a` ว่าชื่อไม่ซ้ำ
2. บอกผู้ใช้ 1 บรรทัด: `ชื่อ branch: <ชื่อ> (แตกจาก <ต้นทาง>)` ถ้าไม่แน่ใจว่าต้องแตกจาก branch ไหน ให้ถามก่อน
3. สร้างด้วย `git switch -c <ชื่อ> <ต้นทาง>` เมื่อผู้ใช้สั่งให้เริ่มพัฒนาแล้วเท่านั้น ห้าม push เอง
