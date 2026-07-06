@echo off
chcp 65001 >nul
cd /d d:\reaprime-1

echo ========================================
echo BUILD DECENT APP WITH SKINS
echo ========================================
echo.

echo [1/4] Killing Java processes...
taskkill /F /IM java.exe 2>nul
taskkill /F /IM javaw.exe 2>nul
echo Done.

echo.
echo [2/4] Running flutter clean...
flutter clean
echo Done.

echo.
echo [3/4] Running flutter pub get...
flutter pub get
echo Done.

echo.
echo [4/4] Building APK...
flutter build apk --release
echo Done.

echo.
echo ========================================
echo BUILD COMPLETE
echo ========================================
echo.

if exist android\app\build\outputs\flutter-apk\app-release.apk (
    echo SUCCESS! APK found at:
    dir android\app\build\outputs\flutter-apk\app-release.apk
    echo.
    echo Copying to project root...
    copy android\app\build\outputs\flutter-apk\app-release.apk decent-release-with-skins.apk
) else (
    echo FAILED! No APK found.
)