@echo off
setlocal
cd /d "%~dp0"
where node >nul 2>nul || (echo Instala Node.js 18 o posterior desde https://nodejs.org/ & pause & exit /b 1)
echo Preparando OrbitTrack (solo es necesario descargar dependencias la primera vez)...
call npm --prefix backend\node-api install
if errorlevel 1 (echo No se pudieron instalar dependencias. Revisa tu conexion a Internet.& pause & exit /b 1)
start "OrbitTrack" cmd /c "timeout /t 2 /nobreak >nul & start http://localhost:3001"
call npm --prefix backend\node-api start
pause
