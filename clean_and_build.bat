@echo off
cd /d d:\reaprime-1

echo Cleaning build directories...
rmdir /s /q .dart_tool
rmdir /s /q build
rmdir /s /q android\app\build
del /f /q build_log.txt

echo Running flutter pub get...
flutter pub get

echo Building APK...
flutter build apk --release

echo Build completed. Checking for APK...
dir build\app\outputs\flutter-apk\*.apk