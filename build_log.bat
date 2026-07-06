@echo off
cd /d d:\reaprime-1

echo %date% %time% > build_log.txt
flutter build apk --release >> build_log.txt 2>&1
echo %date% %time% >> build_log.txt