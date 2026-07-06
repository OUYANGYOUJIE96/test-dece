@echo off
cd /d d:\reaprime-1

echo Step 1: Stop all Java processes
taskkill /F /IM java.exe 2>nul
taskkill /F /IM javaw.exe 2>nul

echo Step 2: Stop Gradle daemon
cd android
gradlew.bat --stop
cd ..

echo Step 3: Wait 3 seconds
timeout /t 3 /nobreak >nul

echo Step 4: Delete build directories
rmdir /s /q build 2>nul
rmdir /s /q android\app\build 2>nul
rmdir /s /q .dart_tool 2>nul

echo Step 5: Delete Gradle cache
rmdir /s /q D:\Gradle\daemon\8.14.3 2>nul

echo Step 6: Run flutter clean
flutter clean

echo Step 7: Run flutter pub get
flutter pub get

echo Step 8: Build APK
flutter build apk --release