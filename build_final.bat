@echo off
cd /d d:\reaprime-1

echo ========================================
echo DECENT APP - FINAL BUILD WITH SKINS
echo ========================================
echo.

echo Step 1: Stop all Java processes
taskkill /F /IM java.exe 2>nul
taskkill /F /IM javaw.exe 2>nul
echo Done.

echo.
echo Step 2: Stop Gradle daemon
cd android
gradlew.bat --stop
cd ..
echo Done.

echo.
echo Step 3: Wait for cleanup
timeout /t 3 /nobreak >nul
echo Done.

echo.
echo Step 4: Delete build directories
rmdir /s /q build 2>nul
rmdir /s /q android\app\build 2>nul
echo Done.

echo.
echo Step 5: Run flutter clean
flutter clean
echo Done.

echo.
echo Step 6: Run flutter pub get
flutter pub get
echo Done.

echo.
echo Step 7: Build APK with all parameters
flutter build apk --release ^
  --build-name=1.0.0 ^
  --build-number=1 ^
  --dart-define=COMMIT=unknown ^
  --dart-define=COMMIT_SHORT=unknown ^
  --dart-define=BRANCH=main ^
  --dart-define=BUILD_TIME=2026-07-02T00:00:00Z ^
  --dart-define=VERSION=1.0.0 ^
  --dart-define=BUILD_NUMBER=1

echo.
echo ========================================
echo BUILD COMPLETE
echo ========================================
echo.

if exist build\app\outputs\flutter-apk\app-release.apk (
    echo SUCCESS! APK found at:
    dir build\app\outputs\flutter-apk\app-release.apk
) else if exist android\app\build\outputs\flutter-apk\app-release.apk (
    echo SUCCESS! APK found at:
    dir android\app\build\outputs\flutter-apk\app-release.apk
) else (
    echo FAILED! No APK found.
)