@echo off
cd /d "%~dp0"
echo ============================================
echo   Creando GrabadorVertical.exe (tarda unos minutos)
echo ============================================
python -m pip install mss opencv-python numpy pynput PyAudioWPatch imageio-ffmpeg pyinstaller
if errorlevel 1 goto error
python -m PyInstaller --noconfirm --onefile --windowed --name GrabadorVertical ^
  --collect-all imageio_ffmpeg ^
  --hidden-import pyaudiowpatch ^
  --hidden-import pynput.keyboard._win32 ^
  --hidden-import pynput.mouse._win32 ^
  grabador_con_audio_FINAL.py
if errorlevel 1 goto error
echo.
echo LISTO. Tu programa esta en:  %~dp0dist\GrabadorVertical.exe
explorer "%~dp0dist"
pause
exit /b 0
:error
echo.
echo Algo fallo. Copia el mensaje de arriba y mandamelo.
pause
