@echo off
chcp 65001 >nul
cd /d d:\reaprime-1

echo Running flutter clean...
flutter clean

echo.
echo Running flutter pub get...
flutter pub get

echo.
echo Building APK with split-per-abi...
flutter build apk --release --split-per-abi

echo.
echo Build completed. Checking output...
dir build\app\outputs\flutter-apk\*.apk