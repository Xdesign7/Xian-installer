$ErrorActionPreference = "Stop"

$baseUrl = "https://github.com/Xdesign7/Xian-installer/releases/download/v1.0.0"
$destDir = "C:\KingTry"
$files   = @("KingTry.exe", "KingTryToolBox.exe")

New-Item -ItemType Directory -Path $destDir -Force | Out-Null

$desktop = [Environment]::GetFolderPath("Desktop")
$shell   = New-Object -ComObject WScript.Shell

foreach ($file in $files) {
    $out = Join-Path $destDir $file
    Write-Host "Downloading $file..."
    Invoke-WebRequest -Uri "$baseUrl/$file" -OutFile $out

    $baseName = [System.IO.Path]::GetFileNameWithoutExtension($file)
    $shortcutPath = Join-Path $desktop "$baseName.lnk"

    $shortcut = $shell.CreateShortcut($shortcutPath)
    $shortcut.TargetPath = $out
    $shortcut.WorkingDirectory = $destDir
    $shortcut.Save()

    Write-Host "Created shortcut: $shortcutPath"
}

Write-Host "Done. Files saved to $destDir and shortcuts added to Desktop."
