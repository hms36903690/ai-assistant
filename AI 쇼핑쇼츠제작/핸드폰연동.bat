@echo off
chcp 65001 >nul
cd /d "%~dp0"
title AI 쇼핑쇼츠제작 - 핸드폰 연동
set "PATH=%USERPROFILE%\.local\bin;%PATH%"
for /f "tokens=2,*" %%a in ('reg query HKCU\Environment /v TYPECAST_API_KEY 2^>nul') do set "TYPECAST_API_KEY=%%b"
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
