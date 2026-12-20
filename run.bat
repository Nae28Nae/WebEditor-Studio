@echo off
cd /d "%~dp0"
set "PY="
where python >nul 2>nul && set "PY=python"
if not defined PY where py >nul 2>nul && set "PY=py"
if not defined PY goto :fallback
set "PORT="
for /f "usebackq delims=" %%P in (`%PY% -c "import socket; s=socket.socket(); s.bind(('127.0.0.1',0)); print(s.getsockname()[1]); s.close()" 2^>nul`) do set "PORT=%%P"
if not defined PORT goto :fallback
echo Starting WebEditor Studio at http://127.0.0.1:%PORT%/WebEditor-Studio.html
start /min "" cmd /c "timeout /t 1 /nobreak >nul && start http://127.0.0.1:%PORT%/WebEditor-Studio.html"
%PY% -m http.server %PORT% --bind 127.0.0.1
goto :eof
:fallback
start "" "WebEditor-Studio.html"
