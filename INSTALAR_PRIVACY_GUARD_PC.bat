@echo off
title PRIVACY GUARD - Instalador Inteligente - No instala 2 veces
color 0A
echo ================================================
echo  PRIVACY GUARD - Instalador Inteligente
echo  Si ya lo tienes, NO lo vuelve a instalar
echo ================================================
echo.
cd /d "%~dp0"

REM REVISAR SI YA ESTA INSTALADO - PARA NO VOLVER A INSTALAR
if exist venv\Scripts\activate.bat (
  if exist python\main_multipersona_semaforo_FIREBASE_SOLO_APP.py (
    echo [YA LO TIENES] Ya tienes venv y el programa instalado.
    echo No voy a volver a instalar librerias, paso directo a vincular.
    goto VINCULAR
  )
)
echo [NO LO TIENES] No tienes el programa, lo instalo ahora...

echo [1/4] Revisando Python...
python --version >nul 2>&1
if errorlevel 1 (
  echo NO tienes Python. Te abro la pagina para descargarlo.
  start https://www.python.org/downloads/
  echo Instala Python marcando "Add Python to PATH" y vuelve a dar doble clic aqui.
  pause
  exit /b
)
echo Si tienes Python.

echo [2/4] Creando venv...
if not exist venv python -m venv venv
call venv\Scripts\activate.bat
python -m pip install --upgrade pip

echo [3/4] Instalando librerias solo una vez...
python -m pip install opencv-python insightface onnxruntime psutil pyserial requests cryptography pygrabber

echo [4/4] Creando carpetas...
if not exist config mkdir config
if not exist intrusos mkdir intrusos
if not exist python mkdir python
echo Listo, ya instale todo.

:VINCULAR
echo.
echo Ahora te vinculo con tu ID de la app.
set /p MI_ID=Escribe tu ID de la app (ejemplo PG-123456) y dale Enter:
echo {"id": "%MI_ID%", "nombre": "Usuario"} > config\vinculacion.json
echo Tu PC quedo vinculada al ID %MI_ID%
echo.
echo Prendiendo PRIVACY GUARD...
call venv\Scripts\activate.bat
python python\main_multipersona_semaforo_FIREBASE_SOLO_APP.py
pause
