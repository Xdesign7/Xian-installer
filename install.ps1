$ErrorActionPreference = "Stop"

$baseUrl = "https://github.com/Xdesign7/<REPO>/releases/download/<TAG>"
$files = @("KingTry.exe", "KingTryTool.exe")

foreach ($file in $files) {
    $out = Join-Path $env:TEMP $file
    Write-Host "Downloading $file..."
    Invoke-WebRequest -Uri "$baseUrl/$file" -OutFile $out

    Write-Host "Running $file..."
    Start-Process -FilePath $out -Wait
}
