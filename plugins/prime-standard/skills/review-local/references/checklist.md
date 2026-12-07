# Checklist สำหรับ review-local

## ทุกภาษา
- กรณีขอบ: ค่าว่าง, null/undefined, list ว่าง, จำนวน 0 หรือติดลบ, ทศนิยม, ข้อความยาวมาก
- กดซ้ำ / ส่งซ้ำ แล้วข้อมูลซ้ำหรือผิดไหม
- error ถูกจัดการและแจ้งผู้ใช้ไหม หรือเงียบหายไป
- ค่าที่ hardcode เช่น URL, รหัสผ่าน, token, ชื่อ database
- โค้ด debug ที่หลงเหลือ: `console.log`, `fmt.Println`, ค่า mock
- ชื่อไม่ตรงกฎ → ดูสกิล naming-convention (ระดับเล็กน้อย)

## หลังบ้าน (Go + Gin + GORM)
- `err` ที่ไม่ถูกเช็ก หรือเช็กหลังใช้งานไปแล้ว
- `defer` ปิด connection ก่อนเช็ก err (ถ้าต่อไม่ได้ จะ panic ตอนปิด)
- เรียก `ctx.JSON(...)` แล้วยัง `return err` ต่อ → ตอบกลับซ้ำ 2 ครั้ง
- transaction: มี rollback ทุกทางที่ error ไหม, ใช้ `err` ตัวเดียวกับที่ defer ตรวจไหม (ระวัง `:=` สร้างตัวใหม่ทับ)
- เรียก service ภายนอกแล้วบันทึก DB ต่อ ถ้าขั้นหลังพังขั้นแรกย้อนกลับได้ไหม
- SQL ต่อ string เอง → เสี่ยง SQL injection, ต้องใช้ `?`
- json tag ไม่ตรงกับชื่อ field หรือไม่ตรงกับคอลัมน์ DB
- type assertion ไม่เช็ก `ok`
- ไม่ตรวจ input ที่จำเป็น (ค่าว่าง, จำนวนติดลบ)
- สถานะเป็น string ตายตัวสะกดต่างกัน เช่น `CANCELED` กับ `CANCELLED`

## หน้าบ้าน (Vue 3 + TypeScript)
- เรียก API แล้วไม่มี `try/catch` หรือไม่แจ้ง error
- loading ไม่ถูกปิดเมื่อ error → หน้าค้าง
- ปุ่มกดซ้ำได้ระหว่างรอ API
- ใช้ `any` หรือ cast ทับ type จนซ่อนข้อมูลผิดรูป
- ข้อมูลอาจยังไม่มาตอน render (`undefined.xxx`)
- ไม่เช็กสิทธิ์ (`usePermissions`) ก่อนแสดงปุ่มสร้าง/แก้/ยกเลิก
- `watch` / `computed` ที่อ้างค่าที่ไม่ reactive
- ตัวเลขทศนิยมคำนวณด้วย `+ - *` ตรงๆ แทน `decimal.js`
- ใช้ `v-if` กับ `v-show` บน element เดียวกันโดยไม่จำเป็น

## ข้ามฝั่ง (เมื่อมีทั้ง fe และ be)
- URL / method ที่หน้าบ้านเรียก มี route ตรงกันในหลังบ้านไหม
- ชื่อ field ที่ส่ง (snake_case) ตรงกับ json tag ของ struct Request ไหม
- field ที่หน้าบ้านอ่านจาก response มีอยู่จริงใน struct Response ไหม
- type ตรงกันไหม เช่น ส่งตัวเลขเป็น string, วันที่คนละรูปแบบ
- หลังบ้านเพิ่ม field บังคับ แต่หน้าบ้านยังไม่ส่ง
