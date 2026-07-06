@echo off
cd /d d:\reaprime-1

echo ============ Disk Space Check ============
echo D:
fsutil volume diskfree D:
echo.
echo C:
fsutil volume diskfree C:
echo.

echo ============ Cleaning ============
rmdir /s /q .dart_tool 2>nul
rmdir /s /q build 2>nul
rmdir /s /q android\app\build 2>nul

echo ============ Flutter Pub Get ============
flutter pub get

echo ============ Flutter Build APK ============
flutter build apk --release

echo ============ Build Result ============
dir build\app\outputs\flutter-apk\*.apk 2>nul
if %errorlevel% neq 0 (
    echo No APK found!
    dir build\app\outputs\ 2>nul
)
echo.
echo ============ Done ============