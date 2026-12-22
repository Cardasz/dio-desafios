@echo off
setlocal
cd /d "%~dp0.."
if not exist .cache mkdir .cache
set "TEMP=%CD%\.cache"
set "TMP=%TEMP%"
set "npm_config_cache=%TEMP%\npm"
call npm.cmd ci --ignore-scripts --no-fund --no-audit --omit=optional
if errorlevel 1 goto erro
node scripts\modelo.mjs
if errorlevel 1 goto erro
echo IA instalada. Reinicie o servidor se necessario.
pause
exit /b 0
:erro
echo Instalacao incompleta. Confira a rede e a versao do Node.
pause
exit /b 1
