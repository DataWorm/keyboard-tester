@echo off
REM Local build for Windows (Tauri)
REM Requires: Rust and Node.js installed locally on Windows

setlocal enabledelayedexpansion

set SCRIPT_DIR=%~dp0
set PROJECT_ROOT=%SCRIPT_DIR%..
set RELEASES_DIR=%PROJECT_ROOT%\releases\tauri\windows

echo ====================================
echo Building Windows .exe (Tauri)
echo ====================================
echo.

REM Check if Rust is installed
where cargo >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo Error: Rust is not installed
    echo Install from: https://rustup.rs/
    exit /b 1
)

REM Check if Node.js is installed
where node >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo Error: Node.js is not installed
    echo Install from: https://nodejs.org/
    exit /b 1
)

REM Copy latest HTML from main directory
echo Copying latest HTML from main directory...
if not exist "%SCRIPT_DIR%public" mkdir "%SCRIPT_DIR%public"
copy /Y "%PROJECT_ROOT%\keyboard-tester.html" "%SCRIPT_DIR%public\index.html" >nul
echo HTML copied to public\index.html
echo.

REM Install npm dependencies if needed
if not exist "node_modules" (
    echo Installing npm dependencies...
    call npm install
    echo.
)

REM Ensure Windows target is installed
echo Ensuring Windows target is installed...
rustup target add x86_64-pc-windows-msvc >nul 2>&1
echo.

REM Clean previous builds
echo Cleaning previous builds...
if exist "src-tauri\target\release\bundle\msi" rmdir /s /q "src-tauri\target\release\bundle\msi"
if exist "src-tauri\target\release\bundle\nsis" rmdir /s /q "src-tauri\target\release\bundle\nsis"
echo.

REM Build for Windows
echo Building Tauri app for Windows...
echo (This may take a few minutes on first build)
call npm run build
if %ERRORLEVEL% NEQ 0 (
    echo Build failed!
    exit /b 1
)

echo.
echo ====================================
echo Build complete!
echo ====================================
echo.

REM Copy to releases directory
if not exist "%RELEASES_DIR%" mkdir "%RELEASES_DIR%"

REM Copy MSI files
if exist "src-tauri\target\release\bundle\msi\*.msi" (
    copy /Y "src-tauri\target\release\bundle\msi\*.msi" "%RELEASES_DIR%\" >nul
)

REM Copy NSIS exe files
if exist "src-tauri\target\release\bundle\nsis\*.exe" (
    copy /Y "src-tauri\target\release\bundle\nsis\*.exe" "%RELEASES_DIR%\" >nul
)

echo Windows build copied to releases\tauri\windows\:
dir /B "%RELEASES_DIR%"
echo.
echo Release ready at: %RELEASES_DIR%

pause
