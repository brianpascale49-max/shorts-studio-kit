@echo off
setlocal
cd /d "%~dp0"
echo Running ShortForm Studio offline demo...
python cli\run_studio_pipeline.py --mode demo --input examples\sample_01_saas_launch.txt --out demo-output
if errorlevel 1 (
  echo.
  echo Demo did not complete. Make sure Python 3.10+ is installed and on PATH.
  pause
  exit /b 1
)
echo.
echo Done! Opening output folder...
if exist "app\ShortForm_Studio_App.html" start "" "app\ShortForm_Studio_App.html"
start "" "demo-output"
pause
