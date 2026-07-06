@echo off
cd /d d:\reaprime-1

echo Running flutter clean...
flutter clean > build_output.txt 2>&1

echo Running flutter pub get...
flutter pub get >> build_output.txt 2>&1

echo Running flutter build apk --release...
flutter build apk --release >> build_output.txt 2>&1

echo Build finished. Check build_output.txt