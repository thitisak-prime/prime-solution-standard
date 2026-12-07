# ติดตั้งสกิลของ Prime Solution ให้ AI หลายตัว (Windows / PowerShell)
# ตัวอย่าง:
#   .\scripts\install.ps1 -Agent codex
#   .\scripts\install.ps1 -Agent codex -Update      # ดึงเวอร์ชันล่าสุดจาก git แล้วติดตั้งทับ
#   .\scripts\install.ps1 -Agent codex,cursor -Scope project -ProjectPath ..\prime-wms-web
# -ProjectPath ใส่ได้ทั้ง path เต็มหรือ path แบบ relative (ไม่ใส่ = โฟลเดอร์ปัจจุบัน)
param(
  [string[]]$Agent = @('codex'),
  [ValidateSet('user', 'project')][string]$Scope = 'user',
  [string]$ProjectPath = (Get-Location).Path,
  [switch]$Update
)
$ErrorActionPreference = 'Stop'
$repo = Join-Path $PSScriptRoot '..' | Resolve-Path
if ($Update) {
  # ดึงเวอร์ชันล่าสุดก่อนติดตั้ง
  git -C $repo pull --ff-only
  if ($LASTEXITCODE -ne 0) { throw 'git pull ไม่สำเร็จ (มีไฟล์แก้ค้างในเครื่อง หรือเข้า repo ไม่ได้)' }
}
$src = Join-Path $PSScriptRoot '..\plugins\prime-standard\skills' | Resolve-Path
# แปลง path relative เป็น path เต็มของเครื่องนี้
if ($Scope -eq 'project') { $ProjectPath = (Resolve-Path $ProjectPath).Path }

# ที่อยู่โฟลเดอร์สกิลของแต่ละ AI: user = ทุกโปรเจกต์, project = เฉพาะโปรเจกต์
$targets = @{
  codex   = @{ user = '~\.agents\skills';  project = '.agents\skills' }
  agents  = @{ user = '~\.agents\skills';  project = '.agents\skills' }
  claude  = @{ user = '~\.claude\skills';  project = '.claude\skills' }
  copilot = @{ user = '~\.copilot\skills'; project = '.github\skills' }
  cursor  = @{ user = '~\.cursor\skills';  project = '.cursor\skills' }
  gemini  = @{ user = '~\.gemini\skills';  project = '.gemini\skills' }
}

foreach ($a in $Agent) {
  if (-not $targets.ContainsKey($a)) { Write-Warning "ไม่รู้จัก agent: $a (ใช้ได้: $($targets.Keys -join ', '))"; continue }
  $rel = $targets[$a][$Scope]
  $dest = if ($Scope -eq 'user') { $rel -replace '^~', $HOME } else { Join-Path $ProjectPath $rel }
  New-Item -ItemType Directory -Force -Path $dest | Out-Null
  Get-ChildItem $src -Directory | ForEach-Object {
    $to = Join-Path $dest $_.Name
    if (Test-Path $to) { Remove-Item $to -Recurse -Force }
    Copy-Item $_.FullName $to -Recurse
  }
  Write-Host "[$a] ติดตั้งแล้วที่ $dest"
}
