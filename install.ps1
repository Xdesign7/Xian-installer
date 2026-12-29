$ErrorActionPreference = "Stop"

$baseUrl = "https://github.com/Xdesign7/Xian-installer/releases/download/v1.0.0"
$files = @("KingTry.exe", "KingTryTool.exe")

foreach ($file in $files) {
    $out = Join-Path $env:TEMP $file
    Write-Host "Downloading $file..."
    Invoke-WebRequest -Uri "$baseUrl/$file" -OutFile $out

    Write-Host "Running $file..."
    Start-Process -FilePath $out -Wait

    Remove-Item -Path $out -Force -ErrorAction SilentlyContinue
}
