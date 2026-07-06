@echo off
echo Disk space check: > disk_info.txt
dir D:\ >> disk_info.txt
echo. >> disk_info.txt
echo Free space: >> disk_info.txt
fsutil volume diskfree D: >> disk_info.txt