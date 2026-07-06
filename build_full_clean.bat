@echo off
chcp 65001 >nul
cd /d d:\reaprime-1

echo === Step 1: Stop Gradle daemon ===
cd android
gradlew.bat --stop
cd ..

echo.
echo === Step 2: Wait for daemon to stop ===
timeout /t 5 /nobreak >nul

echo.
echo === Step 3: Clean Flutter cache ===
D:\flutter\bin\flutter.bat clean

echo.
echo === Step 4: Get dependencies ===
D:\flutter\bin\flutter.bat pub get

echo.
echo === Step 5: Build APK with split-per-abi ===
D:\flutter\bin\flutter.bat build apk --release --split-per-abi

echo.
echo === Step 6: Check output ===
dir android\app\build\outputs\flutter-apk\*.apk