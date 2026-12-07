---
name: naming-convention
description: Apply Prime Solution naming rules whenever writing, editing or reviewing Vue/TypeScript or Go code — files, folders, variables, functions, types, packages, constants and database columns.
user-invocable: false
---

# Naming Convention

> ประเภท: อัตโนมัติ — AI ใช้เองทุกครั้งที่เขียนหรือแก้โค้ด

## ขอบเขต
- ใช้กับ **โค้ดใหม่เท่านั้น** (ไฟล์ใหม่, ฟังก์ชันใหม่, ตัวแปรใหม่)
- **ห้าม rename หรือแก้ชื่อของเดิม** แม้จะผิดกฎ ยกเว้นผู้ใช้สั่งให้แก้ตรงๆ
- ถ้าเพิ่มโค้ดในไฟล์เก่า ให้ชื่อใหม่ตามกฎนี้ แต่ไม่ต้องไปแก้ชื่อรอบข้าง

## กฎแยกตามภาษา
- Vue / TypeScript (หน้าบ้าน) → [references/vue.md](references/vue.md)
- Go (หลังบ้าน) → [references/go.md](references/go.md)

## กฎร่วม
| สิ่งที่ตั้งชื่อ | รูปแบบ | ตัวอย่าง |
|---|---|---|
| ตาราง / คอลัมน์ DB | snake_case | `packing_item`, `create_dtm` |
| JSON field ของ API | snake_case | `outbound_code` |
| API route | kebab-case | `POST /packing/get-packing-so` |
