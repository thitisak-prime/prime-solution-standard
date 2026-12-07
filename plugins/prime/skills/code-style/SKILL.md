---
name: code-style
description: Apply Prime Solution code style rules (comments, structure, formatting) whenever writing or editing Vue/TypeScript or Go code.
user-invocable: false
---

# Code Style

> ประเภท: อัตโนมัติ

## ขอบเขต
- ใช้กับโค้ดใหม่เท่านั้น ห้ามจัดรูปแบบหรือแก้โค้ดเดิมที่ไม่เกี่ยวกับงาน ยกเว้นผู้ใช้สั่ง

## Comment
- เขียนเป็นภาษาไทย
- สั้น 1 บรรทัด อ่านแล้วเข้าใจทันที ไม่เขียนหลายบรรทัด
- อธิบาย "ทำไม" หรือสิ่งที่ไม่ชัดจากโค้ด ไม่ต้องอธิบายสิ่งที่โค้ดบอกอยู่แล้ว
- ไม่ทิ้งโค้ดที่ comment ไว้ (ให้ลบ เพราะมีประวัติใน git)

```go
// ปิด packing ก่อน เพราะ outbound ต้องเห็นสถานะใหม่
```

## อื่นๆ
- TODO
