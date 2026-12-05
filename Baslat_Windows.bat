@echo off
rem Akademik Tesvik Takip - Windows baslatici
rem Ilk calistirmada sanal ortam kurar ve gerekli paketleri indirir.
cd /d "%~dp0"

if exist ".venv\Scripts\pythonw.exe" goto run

set "PY="
where py >nul 2>nul && set "PY=py -3"
if not defined PY (
    where python >nul 2>nul && set "PY=python"
)
if not defined PY goto nopython

echo Ilk kurulum yapiliyor, bu islem birkac dakika surebilir...
%PY% -m venv .venv || goto nopython
".venv\Scripts\python.exe" -m pip install --upgrade pip
".venv\Scripts\python.exe" -m pip install -r requirements.txt || goto fail

:run
start "" ".venv\Scripts\pythonw.exe" main.py
exit /b 0

:nopython
echo.
echo Python bulunamadi.
echo https://www.python.org/downloads/ adresinden Python 3.10 veya daha yenisini kurun.
echo Kurulumda "Add python.exe to PATH" secenegini isaretlemeyi unutmayin.
echo.
pause
exit /b 1

:fail
echo.
echo Paketler kurulamadi. Internet baglantinizi kontrol edip tekrar deneyin.
if exist ".venv" rmdir /s /q ".venv"
pause
exit /b 1
