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
  echo ffmpeg 설치가 끝났습니다. 이 창을 닫고 시작하기_윈도우.bat 을 다시 실행해 주세요.
  pause
  exit /b
)

if "%TYPECAST_API_KEY%"=="" (
  echo [3/3] Typecast API 키가 없습니다. 이 PC에만 저장됩니다.
  set /p TKEY=Typecast API 키를 붙여넣고 Enter: 
  call setx TYPECAST_API_KEY "%%TKEY%%" >nul
  call set "TYPECAST_API_KEY=%%TKEY%%"
  set "TKEY="
  cls
)

echo.
echo 준비 완료! 아래 창에 쿠팡 제품 링크를 붙여넣으면 제작을 시작합니다.
echo.
claude
pause
