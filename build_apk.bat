@echo off
cd /d d:\reaprime-1
echo Starting build... > build_log.txt
flutter build apk --release >> build_log.txt 2>&1
echo Build completed >> build_log.txt