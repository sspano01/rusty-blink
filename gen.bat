@echo off
:: ============================================================
:: gen.bat - Unified Rust build/flash helper for STM32 projects
:: ------------------------------------------------------------
:: Usage:
::   gen [build|flash|all]
::
:: Default: all
:: - build → cargo build --release
:: - flash → cargo flash --chip STM32F401RE --release
:: - all   → build + flash (in sequence)
:: ============================================================

setlocal enabledelayedexpansion
set CHIP=STM32F401RE

:: Default action = all
set ACTION=%1
if "%ACTION%"=="" set ACTION=all

echo.
echo ============================================================
echo   STM32 Rust Project Helper Script
echo   Action: %ACTION%
echo ============================================================
echo.

if /I "%ACTION%"=="build" (
    echo [1/1] 🔧 Building firmware...
    cargo build --release
    if %errorlevel% neq 0 goto :error
    goto :done
)

if /I "%ACTION%"=="flash" (
    echo [1/1] ⚡ Flashing firmware to %CHIP%...
    cargo flash --chip %CHIP% --release
    if %errorlevel% neq 0 goto :error
    goto :done
)

if /I "%ACTION%"=="all" (
    echo [1/2] 🔧 Building firmware...
    cargo build --release
    if %errorlevel% neq 0 goto :error
    echo [2/2] ⚡ Flashing firmware to %CHIP%...
    cargo flash --chip %CHIP% --release
    if %errorlevel% neq 0 goto :error
    goto :done
)

echo ❌ Unknown command: %ACTION%
echo Usage: gen [build^|flash^|all]
exit /b 1

:error
echo.
echo ❌ An error occurred during %ACTION%.
exit /b 1

:done
echo.
echo ✅ Done.
exit /b 0
