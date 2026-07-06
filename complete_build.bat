@echo off
chcp 65001 >nul
cd /d d:\reaprime-1

set LOG_FILE=d:\reaprime-1\complete_build_log.txt
echo ============ Build Start ============ > %LOG_FILE%
echo Time: %date% %time% >> %LOG_FILE%
echo. >> %LOG_FILE%

echo ============ Disk Space ============ >> %LOG_FILE%
echo D: Drive >> %LOG_FILE%
fsutil volume diskfree D: >> %LOG_FILE%
echo. >> %LOG_FILE%
echo C: Drive >> %LOG_FILE%
fsutil volume diskfree C: >> %LOG_FILE%
echo. >> %LOG_FILE%

echo ============ Cleanup ============ >> %LOG_FILE%
rmdir /s /q .dart_tool 2>> %LOG_FILE%
rmdir /s /q build 2>> %LOG_FILE%
rmdir /s /q android\app\build 2>> %LOG_FILE%
echo Cleanup done >> %LOG_FILE%
echo. >> %LOG_FILE%

echo ============ SQLite3 Binaries ============ >> %LOG_FILE%
dir sqlite3_binaries\*.so >> %LOG_FILE%
echo. >> %LOG_FILE%

echo ============ Flutter Pub Get ============ >> %LOG_FILE%
flutter pub get >> %LOG_FILE% 2>&1
echo Pub get done >> %LOG_FILE%
echo. >> %LOG_FILE%

echo ============ Flutter Build APK ============ >> %LOG_FILE%
flutter build apk --release >> %LOG_FILE% 2>&1
echo Build done >> %LOG_FILE%
echo. >> %LOG_FILE%

echo ============ Build Result ============ >> %LOG_FILE%
dir build\app\outputs\flutter-apk\*.apk >> %LOG_FILE% 2>&1
if %errorlevel% neq 0 (
    echo NO APK FOUND! >> %LOG_FILE%
    dir build\app\outputs\ >> %LOG_FILE% 2>&1
) else (
    echo APK FOUND! >> %LOG_FILE%
)
echo. >> %LOG_FILE%

echo ============ Build Complete ============ >> %LOG_FILE%
echo Time: %date% %time% >> %LOG_FILE%

echo Build log saved to %LOG_FILE%
type %LOG_FILE%