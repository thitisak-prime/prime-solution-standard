# Naming — Vue 3 + TypeScript

## ไฟล์และโฟลเดอร์
| สิ่งที่ตั้งชื่อ | รูปแบบ | ตัวอย่าง |
|---|---|---|
| โฟลเดอร์ | kebab-case | `components/customer-order/` |
| Component (.vue) | PascalCase | `PackingCreate.vue` |
| Store | kebab-case + `.store.ts` | `packing-detail.store.ts` |
| Type | kebab-case + `.type.ts` | `packing-list.type.ts` |
| Service | kebab-case + `-api.service.ts` | `packing-api.service.ts` |
| Test | ชื่อไฟล์เดิม + `.spec.ts` | `packing-detail.store.spec.ts` |
| Composable | ยังไม่ยืนยัน: ระหว่างนี้ใช้ `use` + PascalCase + `.ts` ตามของเดิม | `usePackingScan.ts` |

ไม่ใช้ `index.vue` สำหรับ component ใหม่

## ในโค้ด
| สิ่งที่ตั้งชื่อ | รูปแบบ | ตัวอย่าง |
|---|---|---|
| ตัวแปร / ฟังก์ชัน | camelCase | `selectedRowKeys`, `getPackingList` |
| ฟังก์ชันรับ event | `handle` + ชื่อเหตุการณ์ | `handleCloseCarton` |
| Boolean | `is` / `has` / `can` / `should` | `isLoading`, `canCreate` |
| Composable | `use` + PascalCase | `usePackingScan` |
| Pinia store | `use` + ชื่อ + `Store` | `usePackingDetailStore` |
| Component ใน template | PascalCase | `<PackingCartonSummary />` |
| Props / emits ใน template | kebab-case | `:data-product`, `@remove-row` |
| ค่าคงที่ | UPPER_SNAKE_CASE | `MAX_PAGE_SIZE` |

## Type / Interface
ชื่อเป็น PascalCase และลงท้ายตามหน้าที่:

| ใช้กับ | คำลงท้าย | ตัวอย่าง |
|---|---|---|
| ข้อมูลที่ส่งไป API | `Request` | `CancelPackingRequest` |
| ข้อมูลที่ API ตอบกลับ | `Response` | `GetPackingOutboundResponse` |
| ข้อมูลในฟอร์มหน้าจอ | `Form` | `PackingSearchForm` |
| ข้อมูล 1 แถวในตาราง | `Row` | `PackingOutboundRow` |

- ไม่ใช้ `Dto`, `Req`, `Interface`, `Table` กับ type ใหม่
- field ใน `Request` / `Response` เป็น snake_case ตาม API ส่วน `Form` / `Row` เป็น camelCase
