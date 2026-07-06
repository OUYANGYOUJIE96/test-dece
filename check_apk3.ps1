Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip = [System.IO.Compression.ZipFile]::OpenRead("d:\reaprime-1\build\app\outputs\flutter-apk\app-arm64-v8a-release.apk")
$entries = $zip.Entries | Where-Object { $_.FullName -like "assets/flutter_assets/assets/bundled_skins/*" }
foreach ($entry in $entries) {
    Write-Host $entry.FullName
}
$zip.Dispose()