@echo off
chcp 65001 >nul
cd /d d:\reaprime-1\android

echo Building arm64-v8a APK...
gradlew.bat assembleArm64-v8aRelease

echo.
echo Build completed. Checking output...
dir build\app\outputs\apk\arm64-v8aRelease\