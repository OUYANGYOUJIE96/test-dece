@echo off
chcp 65001 >nul
cd /d d:\reaprime-1

echo Stopping Gradle daemon...
cd android
gradlew.bat --stop
cd ..

echo.
echo Waiting for daemon to stop...
timeout /t 5 /nobreak >nul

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