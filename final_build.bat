@echo off
chcp 65001 >nul
cd /d d:\reaprime-1

echo ========================================
echo DECENT APP - FINAL RELEASE BUILD
echo ========================================
echo.

echo [1/7] Killing Java processes...
taskkill /F /IM java.exe 2>nul
taskkill /F /IM javaw.exe 2>nul
echo Done.

echo.
echo [2/7] Stopping Gradle daemon...
cd android
gradlew.bat --stop
cd ..
echo Done.

echo.
echo [3/7] Waiting for cleanup...
timeout /t 5 /nobreak >nul
echo Done.

echo.
echo [4/7] Running flutter clean...
flutter clean
echo Done.

echo.
echo [5/7] Deleting build directories...
if exist build rmdir /s /q build
if exist android\app\build rmdir /s /q android\app\build
echo Done.

echo.
echo [6/7] Running flutter pub get...
flutter pub get
echo Done.

echo.
echo [7/7] Building APK (arm64-v8a)...
flutter build apk --release --target-platform android-arm64
echo Done.

echo.
echo ========================================
echo BUILD COMPLETE - CHECKING OUTPUT
echo ========================================
echo.

if exist build\app\outputs\flutter-apk\app-release.apk (
    echo SUCCESS! APK found at:
    dir build\app\outputs\flutter-apk\app-release.apk
    echo.
    echo Copying to project root...
    copy build\app\outputs\flutter-apk\app-release.apk decent-release-arm64.apk
) else (
    echo FAILED! No APK found. Checking directories...
    dir build\app\outputs\flutter-apk\*.apk 2>nul
    dir build\app\outputs\apk\release\*.apk 2>nul
)