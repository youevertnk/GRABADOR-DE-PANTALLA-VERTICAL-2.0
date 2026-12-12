@echo off
cd /d "%~dp0"
python grabador_con_audio_FINAL.py
if errorlevel 1 py grabador_con_audio_FINAL.py
if errorlevel 1 pause
