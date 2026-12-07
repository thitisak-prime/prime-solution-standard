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
| Composable | TODO: ยังไม่ตัดสินใจ (`useXxx.ts` แบบเดิม หรือ `use-xxx.ts`) | |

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
TODO: ยังไม่ตัดสินใจเรื่องคำลงท้าย (Request / Response / Dto / Form / Row ฯลฯ)
