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

if "%TYPECAST_API_KEY%"=="" (
  echo [3/3] Typecast API 키가 없습니다. 이 PC에만 저장됩니다.
  set /p TKEY=Typecast API 키를 붙여넣고 Enter: 
  call setx TYPECAST_API_KEY "%%TKEY%%" >nul
  call set "TYPECAST_API_KEY=%%TKEY%%"
  set "TKEY="
  cls
)

echo.
echo ==================================================
echo  핸드폰 연동 모드로 켭니다.
echo  핸드폰 Claude 앱 - Code 에서 이 PC를 골라
echo  쿠팡 제품 링크를 보내면 제작이 시작됩니다.
echo  작업하는 동안 이 창을 닫지 말고 PC를 켜 두세요.
echo ==================================================
echo.
claude remote-control
if errorlevel 1 (
  echo.
  echo 처음 한 번은 로그인이 필요합니다. 브라우저에서 claude.ai 로 로그인한 뒤
  echo 이 창에 /exit 를 입력하면 핸드폰 연동 모드로 다시 켜집니다.
  echo.
  claude
  claude remote-control
)
pause
