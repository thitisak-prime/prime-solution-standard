# แบบการ์ด Jira ของ Prime

## หน้าตาที่ต้องได้
```
User Story
As a <ผู้ใช้จริง เช่น หัวหน้างานและพนักงานคลัง SHISEIDO>,
I want to <สิ่งที่อยากทำ>,
So that <ประโยชน์ที่ได้>

Context / Background
โปรเจ็ค: <repo> (<stack>) <ตั้งต้นจากอะไร ถ้ามี>
ดีไซน์ (Figma):
  <ชื่อไฟล์หรือหน้า> (<คำอธิบายสั้น>)   ← เป็นลิงก์
หลังบ้าน: <repo> ที่ <path API> (<รายละเอียดสั้น>)
Epic: <KEY>

Acceptance Criteria
<กลุ่มที่ 1 เช่น Login และสิทธิ์>
  [ ] <ผลที่เห็นได้ ทดสอบได้>
<กลุ่มที่ 2>
  [ ] ...
มาตรฐานโค้ด
  [ ] ตั้งชื่อไฟล์ type, service และค่าคงที่ตาม prime naming-convention, comment เป็นภาษาไทยบรรทัดเดียว
  [ ] vue-tsc และ vite build ผ่านไม่มี error        ← หน้าบ้าน
  [ ] go vet และ go test ./... ผ่าน                 ← หลังบ้าน

Out of Scope / Notes
นอกขอบเขต: <สิ่งที่ไม่ทำในใบนี้ และเหตุผลสั้นๆ>
<เงื่อนไขหรือแผนต่อ เช่น ทำหลังได้รับอนุมัติ>
ทดสอบในเครื่อง: <คำสั่ง> ผู้ใช้ทดสอบ <ถ้ามี>
```

ตัดบรรทัดที่ไม่มีข้อมูลออกได้ เช่น ไม่มี Figma ก็ไม่ต้องมีบรรทัดดีไซน์
งาน `Bug` เปลี่ยน User Story เป็น "อาการ / ขั้นตอนทำซ้ำ / ที่ควรเป็น" แต่หัวข้ออื่นเหมือนเดิม

## HTML ที่ส่งเข้า Jira (`contentFormat: html`)
```html
<h2>User Story</h2>
<p>As a ...,<br>I want to ...,<br>So that ...</p>

<h2>Context / Background</h2>
<p>โปรเจ็ค: <strong>prime-dashboard-web</strong> (Vue 3 + TypeScript + Ant Design Vue + ECharts)</p>
<p>ดีไซน์ (Figma):</p>
<ul>
  <li><a href="https://www.figma.com/...">Shi_Dashboard_Dev.</a> (ไฟล์แบบทั้งหมด)</li>
</ul>
<p>หลังบ้าน: <strong>prime-dashboard-core</strong> ที่ <code>/api/dashboard</code></p>
<p>Epic: PSD-6</p>

<h2>Acceptance Criteria</h2>
<p><strong>Login และสิทธิ์</strong></p>
<ul data-type="task-list">
  <li data-type="task-item"><input type="checkbox"> หน้า login ตรงกับ Figma</li>
</ul>
<p><strong>มาตรฐานโค้ด</strong></p>
<ul data-type="task-list">
  <li data-type="task-item"><input type="checkbox"> vue-tsc และ vite build ผ่านไม่มี error</li>
</ul>

<h2>Out of Scope / Notes</h2>
<p>นอกขอบเขต: ...</p>
<p>ทดสอบในเครื่อง: <code>npm run dev:mock</code></p>
```

- task list ต้องอยู่ชั้นบนสุด ห้ามซ้อนใน `<p>`
- ข้อที่เสร็จแล้วใช้ `<input type="checkbox" checked>`
- ส่ง tag ตรงๆ ห้าม escape
