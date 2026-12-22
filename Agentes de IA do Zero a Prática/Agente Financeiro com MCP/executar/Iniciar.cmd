@echo off
cd /d "%~dp0.."
node src\backend\servidor.mjs --sandbox
pause
