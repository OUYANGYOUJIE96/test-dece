@echo off
chcp 65001 >nul
cd /d d:\reaprime-1\android

echo Building APK using Gradle with ABI splits...
gradlew.bat assembleRelease

echo.
echo Build completed. Checking output...
dir app\build\outputs\flutter-apk\*.apk
dir app\build\outputs\apk\release\*.apk