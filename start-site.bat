@echo off
chcp 65001 >nul
setlocal

cd /d "%~dp0"
title Flappy Bird - First Start

if not exist "package.json" (
  echo Не найден файл package.json.
  echo Убедитесь, что start-site.bat лежит в корне проекта.
  echo.
  pause
  exit /b 1
)

echo Запуск Flappy Bird...
echo.

where node >nul 2>nul
if errorlevel 1 (
  echo На компьютере не найден Node.js.
  echo Скачайте и установите Node.js: https://nodejs.org/
  echo После установки снова запустите этот файл.
  echo.
  pause
  exit /b 1
)

where npm >nul 2>nul
if errorlevel 1 (
  echo На компьютере не найден npm.
  echo Обычно он ставится вместе с Node.js.
  echo Переустановите Node.js и снова запустите этот файл.
  echo.
  pause
  exit /b 1
)

if not exist "node_modules" (
  echo Первая настройка проекта. Устанавливаю зависимости...
  if exist "package-lock.json" (
    call npm ci
  ) else (
    call npm install
  )

  if errorlevel 1 (
    echo.
    echo Не удалось установить зависимости.
    echo Проверьте интернет-соединение и повторите запуск.
    pause
    exit /b 1
  )
)

echo.
echo Сайт откроется по адресу http://127.0.0.1:5173/
echo Не закрывайте это окно, пока пользуетесь сайтом.
echo Чтобы остановить сервер, нажмите Ctrl+C в этом окне.
echo.

start "" powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Sleep -Seconds 3; Start-Process 'http://127.0.0.1:5173/'"
call npm run dev -- --host 127.0.0.1 --port 5173 --strictPort

echo.
pause
