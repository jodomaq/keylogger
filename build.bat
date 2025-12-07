@echo off
echo ====================================
echo   Generando ejecutable del keylogger
echo ====================================
echo.

REM Activar entorno virtual si existe
if exist ".venv\Scripts\activate.bat" (
    call .venv\Scripts\activate.bat
)

REM Generar el ejecutable
pyinstaller --onefile --noconsole --icon=NONE --name=keylogger keylogger.py

echo.
echo ====================================
echo   Compilación completada!
echo   Ejecutable en: dist\keylogger.exe
echo ====================================
pause
