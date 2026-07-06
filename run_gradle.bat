@echo off
cd /d d:\reaprime-1\android

echo Starting Gradle build...
echo %date% %time% > d:\reaprime-1\gradle_output.txt

gradlew.bat assembleRelease >> d:\reaprime-1\gradle_output.txt 2>&1

echo %date% %time% >> d:\reaprime-1\gradle_output.txt
echo Build finished.