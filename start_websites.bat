@echo off
cd /d "%~dp0"
echo Starting RESQ AI v2 (White 3D UI) on http://127.0.0.1:8000 ...
for /f "delims=" %%k in ('python -c "import os, base64; print(base64.urlsafe_b64encode(os.urandom(32)).decode())"') do set RESQ_AES_KEY=%%k
start "RESQ AI 8000" cmd /k "python -m uvicorn resq.app:create_app --factory --host 127.0.0.1 --port 8000"

echo Starting RESQ AI Tamil Nadu Flood EOC on http://127.0.0.1:8001 ...
start "RESQ AI TN 8001" cmd /k "cd /d backend && python -m uvicorn app.main:app --host 127.0.0.1 --port 8001"

timeout /t 3 /nobreak >nul
start http://127.0.0.1:8001
start http://127.0.0.1:8000
echo Both websites opened in your browser! Keep the two black terminal windows open while using them.
pause
