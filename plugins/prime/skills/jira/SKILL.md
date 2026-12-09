---
name: jira
description: Create a Jira card in the Prime Solution format (User Story, Context, grouped Acceptance Criteria, Out of Scope) or update an existing card's content, checkboxes, fields, status or comments through the Atlassian connector.
argument-hint: "<เล่างานที่จะทำ | PSD-123 สิ่งที่จะแก้> [epic=PSD-6] [project=PSD] [type=Story]"
disable-model-invocation: true
---

# Jira

> ประเภท: เรียกใช้เอง: `/prime:jira` (Claude) หรือ `$jira` (Codex)

สร้างการ์ด Jira ตามแบบของ Prime หรือแก้การ์ดเดิม ผ่าน Atlassian connector
**ห้ามสร้างหรือแก้การ์ดก่อนผู้ใช้ยืนยันร่าง**

## 1. รับค่า
| ค่า | ความหมาย |
|---|---|
| ข้อความ | เล่างานที่จะทำ แนบไฟล์ ลิงก์ Figma หรือเอกสาร plan-dev มาได้ |
| `PSD-123` หรือลิงก์การ์ด | มี = โหมดแก้การ์ด ไม่มี = โหมดสร้างใหม่ |
| `epic=` | การ์ดแม่ ใส่เป็น parent |
| `project=` | project key ถ้าไม่ใส่ใช้ key จาก `epic=` (`PSD-6` → `PSD`) ถ้ายังไม่รู้ให้ถามครั้งเดียว |
| `type=` | ค่าเริ่มต้น `Story` บั๊กใช้ `Bug` งานเทคนิคใช้ `Task` |

ต้องมี Atlassian connector ถ้าไม่มี ให้บอกผู้ใช้ให้เชื่อมแล้วหยุด
หา `cloudId` ด้วย `getAccessibleAtlassianResources` ครั้งเดียว ถ้ามีหลาย site ให้ถาม

## 2. โหมดสร้างใหม่
1. **เก็บข้อมูล** จากข้อความผู้ใช้ ไฟล์แนบ เอกสารใน `docs/plans/` และ repo ที่เกี่ยวข้อง (ชื่อโปรเจ็ค stack หลังบ้าน) ใช้เท่าที่มีหลักฐาน ห้ามเดา
2. **กันซ้ำ** ค้นด้วย `searchJiraIssuesUsingJql` เช่น `project = PSD AND summary ~ "dashboard" ORDER BY created DESC` ถ้าเจอที่คล้าย ให้ถามว่าจะแก้ใบเดิมหรือสร้างใหม่
3. **ร่างการ์ด** ตาม `references/card-template.md` ทุกหัวข้อ
4. **แสดงร่าง** ในแชท: ชื่อการ์ด, type, project, epic, label, ผู้รับผิดชอบ (ถ้าผู้ใช้บอก) และเนื้อหาทั้งหมด แล้วถามยืนยัน
5. **สร้าง** เมื่อผู้ใช้ยืนยัน ด้วย `createJiraIssue` ใส่ `parent` เมื่อมี epic และส่ง description เป็น HTML (`contentFormat: html`) เพื่อให้ checkbox เป็น task list จริง

## 3. โหมดแก้การ์ด
1. อ่านการ์ดด้วย `getJiraIssue` (`responseContentFormat: html`, `view: evidence`)
2. แก้เฉพาะที่ผู้ใช้สั่ง ส่วนอื่นคงเดิมทุกตัวอักษร รวมถึง checkbox ที่ติ๊กไว้แล้วและรูปที่แนบ
3. แสดงเฉพาะส่วนที่เปลี่ยน (ก่อน → หลัง) แล้วถามยืนยัน
4. ส่งด้วยเครื่องมือที่ตรงงาน
   | งาน | เครื่องมือ |
   |---|---|
   | เนื้อหา, ติ๊ก AC, ชื่อการ์ด, label, ผู้รับผิดชอบ | `editJiraIssue` (`contentFormat: html`) |
   | เปลี่ยนสถานะ | `transitionJiraIssue` (ดูชื่อ transition ก่อน) |
   | บันทึกความคืบหน้า หรือคำถาม | `addOrEditJiraIssueComment` |
5. ติ๊ก AC ได้เฉพาะข้อที่ผู้ใช้บอกว่าเสร็จ หรือมีหลักฐาน เช่น PR ที่ merge แล้ว ห้ามติ๊กเอง

## 4. กฎการเขียน
- ภาษาไทยเป็นหลัก ชื่อเฉพาะ ชื่อไฟล์ ชื่อ field และคำเทคนิคเป็นอังกฤษได้
- **ชื่อการ์ด** สั้น บอกผลที่ได้ ไม่เกิน 70 ตัวอักษร เช่น `Dashboard คลัง SHISEIDO 13 หน้า พร้อม Auto Run` ไม่ใส่ prefix หรือวันที่
- **AC** ต้องทดสอบได้ด้วยตา ไม่ต้องอ่านโค้ด ข้อละหนึ่งเรื่อง ระบุตัวเลขเมื่อมี (ขนาดจอ, รอบเวลา, จำนวนหน้า) เขียนผลที่เห็น ไม่เขียนวิธีทำ
- จัด AC เป็นกลุ่มตามเรื่อง กลุ่มสุดท้ายเป็น "มาตรฐานโค้ด" เสมอ
- ส่วนที่ยังไม่รู้ ใส่ `ยังไม่ทราบ` ห้ามเดา ticket, ลิงก์, ชื่อคน หรือตัวเลข
- ห้ามใส่รหัสผ่านจริง token หรือข้อมูลส่วนตัวลูกค้า ยกเว้นผู้ใช้ทดสอบในเครื่องที่ผู้ใช้ให้มา
- ห้ามสร้างการ์ดย่อย (sub-task) เอง ถ้างานใหญ่ ให้เสนอว่าควรแบ่งเป็นกี่ใบแล้วรอคำสั่ง

## 5. รายงาน
ตอบไม่เกิน 3 บรรทัด: key และลิงก์การ์ด, สิ่งที่สร้างหรือแก้, สิ่งที่ยังเป็น `ยังไม่ทราบ`
