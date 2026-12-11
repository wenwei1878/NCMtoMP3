@echo off
chcp 65001 >nul
if not exist "%~dp0runtime\NcmToMp3.exe" goto missing
if not exist "%~dp0runtime\ffmpeg.exe" goto missing
if not exist "%~dp0runtime\_internal\python312.dll" goto missing
start "" "%~dp0runtime\NcmToMp3.exe"
exit /b

:missing
echo 运行环境不完整。请将 runtime 文件夹和 启动.bat 一起复制。
pause
exit /b 1
