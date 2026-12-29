$ErrorActionPreference = "Stop"

$baseUrl = "https://github.com/Xdesign7/Xian-installer/releases/download/v1.0.0"
$destDir = "C:\KingTry"
$files   = @("KingTry.exe", "KingTryTool.exe")

New-Item -ItemType Directory -Path $destDir -Force | Out-Null

foreach ($file in $files) {
    $out = Join-Path $destDir $file
    Write-Host "Downloading $file..."
    Invoke-WebRequest -Uri "$baseUrl/$file" -OutFile $out

    Write-Host "Starting $file..."
    Start-Process -FilePath $out
}
```[cite: 5, 7, 8]

ถ้าอยากให้มีทางลัดบน Desktop ด้วย แค่เพิ่มบล็อกสร้าง `.lnk` ชี้ไปที่ `$out` ต่อท้ายลูปได้เลยครับ
