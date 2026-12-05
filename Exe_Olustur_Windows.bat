@echo off
rem Akademik Tesvik Takip - tek klasorluk .exe olusturur (dist\AkademikTesvikTakip)
cd /d "%~dp0"

set "PY="
where py >nul 2>nul && set "PY=py -3"
if not defined PY (
    where python >nul 2>nul && set "PY=python"
)
if not exist ".venv\Scripts\python.exe" (
    if not defined PY goto nopython
    %PY% -m venv .venv || goto nopython
)
".venv\Scripts\python.exe" -m pip install --upgrade pip
".venv\Scripts\python.exe" -m pip install -r requirements.txt pyinstaller || goto fail
".venv\Scripts\python.exe" -m PyInstaller --noconfirm --clean --windowed ^
    --name AkademikTesvikTakip --icon assets\icon.ico --add-data "assets;assets" main.py || goto fail

echo.
echo Hazir: dist\AkademikTesvikTakip\AkademikTesvikTakip.exe
echo Bu klasoru istediginiz yere tasiyabilir, exe icin masaustu kisayolu olusturabilirsiniz.
explorer "dist\AkademikTesvikTakip"
pause
exit /b 0

:nopython
echo Python bulunamadi. https://www.python.org/downloads/ adresinden kurun.
pause
exit /b 1

:fail
echo Exe olusturulamadi. Yukaridaki hata mesajlarini kontrol edin.
pause
exit /b 1
