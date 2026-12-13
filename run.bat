@echo off
cd /d "%~dp0"
where python >nul 2>nul
if %errorlevel%==0 (
  for /f %%P in ('python -c "import socket; s=socket.socket(); s.bind(('127.0.0.1',0)); print(s.getsockname()[1]); s.close()"') do set PORT=%%P
  start "" "http://127.0.0.1:%PORT%/WebEditor-Studio.html"
  python -m http.server %PORT% --bind 127.0.0.1
) else (
  start "" "WebEditor-Studio.html"
)
