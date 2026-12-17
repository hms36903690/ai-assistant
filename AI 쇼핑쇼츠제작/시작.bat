@echo off
chcp 65001 >nul
cd /d "%~dp0"
title AI 쇼핑쇼츠제작

where claude >nul 2>nul
if errorlevel 1 (
  echo [1/3] Claude Code 설치 중...
  powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://claude.ai/install.ps1 | iex"
  set "PATH=%USERPROFILE%\.local\bin;%PATH%"
)

where ffmpeg >nul 2>nul
if errorlevel 1 (
  echo [2/3] ffmpeg 설치 중...
  winget install -e --id Gyan.FFmpeg --accept-source-agreements --accept-package-agreements
  echo ffmpeg 설치가 끝났습니다. 이 창을 닫고 시작.bat 을 다시 실행해 주세요.
  pause
  exit /b
)

start "" powershell -NoProfile -ExecutionPolicy Bypass -STA -WindowStyle Hidden -File "%~dp0쇼츠만들기.ps1"
exit /b
