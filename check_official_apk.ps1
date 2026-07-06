Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip = [System.IO.Compression.ZipFile]::OpenRead("d:\reaprime-1\decent-android-0.7.9(1).apk")
$entries = $zip.Entries | Where-Object { $_.FullName -like "assets/flutter_assets/assets/bundled_skins/*" }
Write-Host "=== Skin files ==="
foreach ($entry in $entries) {
    $sizeMB = [math]::Round($entry.Length / 1MB, 2)
    Write-Host "$($entry.FullName) - $sizeMB MB"
}

Write-Host ""
Write-Host "=== APK entries count ==="
Write-Host "Total entries: $($zip.Entries.Count)"

Write-Host ""
Write-Host "=== lib directory (ABI) ==="
$libEntries = $zip.Entries | Where-Object { $_.FullName -like "lib/*" } | Group-Object { $_.FullName.Split("/")[1] }
foreach ($group in $libEntries) {
    Write-Host "$($group.Name): $($group.Count) files"
}

$zip.Dispose()