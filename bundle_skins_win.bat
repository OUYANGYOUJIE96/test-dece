@echo off
chcp 65001 >nul
cd /d d:\reaprime-1

echo ========================================
echo BUNDLE SKINS FOR DECENT APP
echo ========================================
echo.

set "OUTPUT_DIR=assets\bundled_skins"
mkdir "%OUTPUT_DIR%" 2>nul

echo [1/6] Downloading streamline_project skin...
powershell -Command "Invoke-WebRequest -Uri 'https://api.github.com/repos/allofmeng/streamline_project/releases/latest' -UseBasicParsing | Select-Object -ExpandProperty Content | Out-File -FilePath '%TEMP%\streamline_release.json' -Encoding utf8"
powershell -Command "$release = Get-Content '%TEMP%\streamline_release.json' -Raw | ConvertFrom-Json; $url = $release.assets | Where-Object { $_.name -like '*.zip' } | Select-Object -First 1 -ExpandProperty browser_download_url; Invoke-WebRequest -Uri $url -OutFile '%OUTPUT_DIR%\streamline_project.zip' -UseBasicParsing"

echo [2/6] Downloading passione skin...
powershell -Command "Invoke-WebRequest -Uri 'https://api.github.com/repos/tadelv/passione/releases/latest' -UseBasicParsing | Select-Object -ExpandProperty Content | Out-File -FilePath '%TEMP%\passione_release.json' -Encoding utf8"
powershell -Command "$release = Get-Content '%TEMP%\passione_release.json' -Raw | ConvertFrom-Json; $url = $release.assets | Where-Object { $_.name -like '*.zip' } | Select-Object -First 1 -ExpandProperty browser_download_url; Invoke-WebRequest -Uri $url -OutFile '%OUTPUT_DIR%\passione.zip' -UseBasicParsing"

echo [3/6] Downloading OverDose skin...
powershell -Command "Invoke-WebRequest -Uri 'https://api.github.com/repos/rotium/OverDose/releases/latest' -UseBasicParsing | Select-Object -ExpandProperty Content | Out-File -FilePath '%TEMP%\overdose_release.json' -Encoding utf8"
powershell -Command "$release = Get-Content '%TEMP%\overdose_release.json' -Raw | ConvertFrom-Json; $url = $release.assets | Where-Object { $_.name -like '*.zip' } | Select-Object -First 1 -ExpandProperty browser_download_url; Invoke-WebRequest -Uri $url -OutFile '%OUTPUT_DIR%\OverDose.zip' -UseBasicParsing"

echo [4/6] Downloading Beanie skin...
powershell -Command "Invoke-WebRequest -Uri 'https://api.github.com/repos/giladger/Beanie/releases/latest' -UseBasicParsing | Select-Object -ExpandProperty Content | Out-File -FilePath '%TEMP%\beanie_release.json' -Encoding utf8"
powershell -Command "$release = Get-Content '%TEMP%\beanie_release.json' -Raw | ConvertFrom-Json; $url = $release.assets | Where-Object { $_.name -like '*.zip' } | Select-Object -First 1 -ExpandProperty browser_download_url; Invoke-WebRequest -Uri $url -OutFile '%OUTPUT_DIR%\Beanie.zip' -UseBasicParsing"

echo [5/6] Downloading NSX skin...
powershell -Command "Invoke-WebRequest -Uri 'https://api.github.com/repos/NilsBruch/NSX/releases/latest' -UseBasicParsing | Select-Object -ExpandProperty Content | Out-File -FilePath '%TEMP%\nsx_release.json' -Encoding utf8"
powershell -Command "$release = Get-Content '%TEMP%\nsx_release.json' -Raw | ConvertFrom-Json; $url = $release.assets | Where-Object { $_.name -like '*.zip' } | Select-Object -First 1 -ExpandProperty browser_download_url; Invoke-WebRequest -Uri $url -OutFile '%OUTPUT_DIR%\NSX.zip' -UseBasicParsing"

echo [6/6] Downloading WorkFlow-Skin...
powershell -Command "Invoke-WebRequest -Uri 'https://api.github.com/repos/Sabotage1/WorkFlow-Skin/releases/latest' -UseBasicParsing | Select-Object -ExpandProperty Content | Out-File -FilePath '%TEMP%\workflow_release.json' -Encoding utf8"
powershell -Command "$release = Get-Content '%TEMP%\workflow_release.json' -Raw | ConvertFrom-Json; $url = $release.assets | Where-Object { $_.name -like '*.zip' } | Select-Object -First 1 -ExpandProperty browser_download_url; Invoke-WebRequest -Uri $url -OutFile '%OUTPUT_DIR%\WorkFlow-Skin.zip' -UseBasicParsing"

echo.
echo ========================================
echo GENERATING MANIFEST
echo ========================================

dir /b "%OUTPUT_DIR%\*.zip" > "%OUTPUT_DIR%\skin_list.txt"
echo [ > "%OUTPUT_DIR%\manifest.json"
setlocal enabledelayedexpansion
set "first=true"
for /f "tokens=*" %%a in (%OUTPUT_DIR%\skin_list.txt) do (
  set "filename=%%a"
  set "skinid=!filename:.zip=!"
  if !first!==true (
    echo   "!skinid!" >> "%OUTPUT_DIR%\manifest.json"
    set "first=false"
  ) else (
    echo , "!skinid!" >> "%OUTPUT_DIR%\manifest.json"
  )
)
endlocal
echo ] >> "%OUTPUT_DIR%\manifest.json"
del "%OUTPUT_DIR%\skin_list.txt"

echo.
echo ========================================
echo SKINS BUNDLED SUCCESSFULLY!
echo ========================================
echo.
dir "%OUTPUT_DIR%\*.zip"