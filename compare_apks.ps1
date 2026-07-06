Add-Type -AssemblyName System.IO.Compression.FileSystem

# Check official APK
Write-Host "=== Official APK (decent-android-0.7.9(1).apk) ==="
$officialZip = [System.IO.Compression.ZipFile]::OpenRead("d:\reaprime-1\decent-android-0.7.9(1).apk")
$officialSize = (Get-Item "d:\reaprime-1\decent-android-0.7.9(1).apk").Length / 1MB
Write-Host "Size: $([math]::Round($officialSize, 2)) MB"
Write-Host "Total entries: $($officialZip.Entries.Count)"

# Check lib directory
$officialLib = $officialZip.Entries | Where-Object { $_.FullName -like "lib/*" } | Group-Object { $_.FullName.Split("/")[1] }
Write-Host "ABI architectures:"
foreach ($group in $officialLib) {
    $groupSize = ($group.Group | Measure-Object -Property Length -Sum).Sum / 1MB
    Write-Host "  $($group.Name): $($group.Count) files, $([math]::Round($groupSize, 2)) MB"
}

# Check skin files size
$officialSkins = $officialZip.Entries | Where-Object { $_.FullName -like "assets/flutter_assets/assets/bundled_skins/*" }
$skinSize = ($officialSkins | Measure-Object -Property Length -Sum).Sum / 1MB
Write-Host "Skin resources: $([math]::Round($skinSize, 2)) MB"

$officialZip.Dispose()

# Check our fat APK
Write-Host ""
Write-Host "=== Our Fat APK (app-release.apk) ==="
$ourZip = [System.IO.Compression.ZipFile]::OpenRead("d:\reaprime-1\build\app\outputs\flutter-apk\app-release.apk")
$ourSize = (Get-Item "d:\reaprime-1\build\app\outputs\flutter-apk\app-release.apk").Length / 1MB
Write-Host "Size: $([math]::Round($ourSize, 2)) MB"
Write-Host "Total entries: $($ourZip.Entries.Count)"

# Check lib directory
$ourLib = $ourZip.Entries | Where-Object { $_.FullName -like "lib/*" } | Group-Object { $_.FullName.Split("/")[1] }
Write-Host "ABI architectures:"
foreach ($group in $ourLib) {
    $groupSize = ($group.Group | Measure-Object -Property Length -Sum).Sum / 1MB
    Write-Host "  $($group.Name): $($group.Count) files, $([math]::Round($groupSize, 2)) MB"
}

# Check skin files size
$ourSkins = $ourZip.Entries | Where-Object { $_.FullName -like "assets/flutter_assets/assets/bundled_skins/*" }
$ourSkinSize = ($ourSkins | Measure-Object -Property Length -Sum).Sum / 1MB
Write-Host "Skin resources: $([math]::Round($ourSkinSize, 2)) MB"

$ourZip.Dispose()