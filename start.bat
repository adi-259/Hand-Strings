@echo off
cd /d "%~dp0"
echo Starting Hand Strings at http://localhost:8000  (close this window to stop)
start "" http://localhost:8000
where py >nul 2>nul && (py -m http.server 8000 & goto :eof)
python -m http.server 8000
