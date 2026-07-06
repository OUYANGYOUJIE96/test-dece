@echo off
chcp 65001 >nul
cd /d d:\reaprime-1

echo Starting build... > build_log.txt
date /t >> build_log.txt
time /t >> build_log.txt
echo. >> build_log.txt

echo === flutter pub get === >> build_log.txt
flutter pub get >> build_log.txt 2>&1

echo. >> build_log.txt
echo === flutter build apk --release === >> build_log.txt
flutter build apk --release >> build_log.txt 2>&1

echo. >> build_log.txt
echo === Build completed === >> build_log.txt
date /t >> build_log.txt
time /t >> build_log.txt

echo. >> build_log.txt
echo === APK files === >> build_log.txt
dir build\app\outputs\flutter-apk\*.apk >> build_log.txt 2>&1
dir build\app\outputs\apk\release\*.apk >> build_log.txt 2>&1

echo Build finished. Check build_log.txt for details.