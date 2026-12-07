# Naming — Go (Gin + GORM)

## ไฟล์และ package
| สิ่งที่ตั้งชื่อ | รูปแบบ | ตัวอย่าง |
|---|---|---|
| ไฟล์ | kebab-case, ห้ามมีช่องว่าง | `cancel-packing.go` |
| ไฟล์ test | ชื่อเดิม + `_test.go` | `cancel-packing_test.go` |
| Package | ตัวเล็กคำเดียว ไม่มี `-` `_` หรือตัวใหญ่ | `package packing` |
| โฟลเดอร์ package ใหม่ | ตรงกับชื่อ package | `internal/services/packing/` |
| Import alias | ตัวเล็กคำเดียว (ใช้เมื่อชื่อชนกันเท่านั้น) | `outboundext "…/external/services/outbound"` |

## ในโค้ด
| สิ่งที่ตั้งชื่อ | รูปแบบ | ตัวอย่าง |
|---|---|---|
| Exported func / type / field | PascalCase | `CancelPacking`, `PackingItem` |
| Unexported / ตัวแปรภายใน | camelCase | `generatePackageNo`, `outboundResp` |
| ตัวย่อ | ตัวใหญ่ทั้งคำ | `ID`, `TenantID`, `GetPackingSO`, `BaseURL` |
| Request / Response struct | ชื่อ action + `Request` / `Response` | `CancelPackingRequest` |
| ค่าคงที่ | PascalCase (exported) / camelCase | `StatusCanceled`, `defaultPageSize` |
| Receiver | 1–2 ตัวอักษรจากชื่อ type | `func (p *Packing) …` |

## Tag
- json tag เป็น snake_case และ **ต้องตรงกับชื่อ field** (`PackingItemID` → `"packing_item_id"`)
