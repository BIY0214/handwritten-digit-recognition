@echo off
setlocal
cd /d "%~dp0"
echo ============================================
echo Handwritten Digit Recognition Demo
echo ============================================
echo Open http://127.0.0.1:8765 in your browser.
echo Press Ctrl+C to stop the server.
echo.
python app.py --port 8765
if errorlevel 1 (
  echo.
  echo [ERROR] Startup failed. See the error above.
  echo Check Python, Flask, NumPy, Pillow and threadpoolctl.
)
pause
