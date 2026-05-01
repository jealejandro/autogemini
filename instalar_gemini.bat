@echo off
setlocal
:: Comprobar si tiene permisos de administrador
net session >nul 2>&1
if %errorLevel% == 0 (
    goto :run_install
) else (
    echo [!] Solicitando permisos de administrador...
    powershell -Command "Start-Process '%0' -Verb RunAs"
    exit /b
)

:run_install
cls
echo ======================================================
echo   INSTALADOR AUTOMATICO DE GEMINI CLI PARA WINDOWS
echo ======================================================
echo.

:: Ejecutar PowerShell directamente con el script embebido
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
    "Write-Host '--- 1/5 Configurando seguridad de PowerShell ---' -ForegroundColor Cyan; ^
    Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force; ^
    Write-Host '--- 2/5 Instalando Node.js LTS (via winget) ---' -ForegroundColor Cyan; ^
    winget install OpenJS.NodeJS.LTS -e --accept-source-agreements --accept-package-agreements --silent; ^
    Write-Host '--- 3/5 Instalando Google Antigravity ---' -ForegroundColor Cyan; ^
    winget install Google.Antigravity -e --accept-source-agreements --accept-package-agreements --silent; ^
    Write-Host '--- 4/5 Actualizando variables de entorno ---' -ForegroundColor Cyan; ^
    $env:Path = [System.Environment]::GetEnvironmentVariable('Path','Machine') + ';' + [System.Environment]::GetEnvironmentVariable('Path','User'); ^
    if (Get-Command npm -ErrorAction SilentlyContinue) { ^
        Write-Host '--- 5/5 Instalando Gemini CLI globalmente ---' -ForegroundColor Cyan; ^
        npm install -g @google/gemini-cli --loglevel error; ^
        Write-Host '------------------------------------------------------' -ForegroundColor Gray; ^
        Write-Host '   INSTALACION COMPLETADA CON EXITO' -ForegroundColor Green; ^
        Write-Host '   Escribe [gemini --help] para empezar.' -ForegroundColor Yellow; ^
        Write-Host '------------------------------------------------------' -ForegroundColor Gray; ^
    } else { ^
        Write-Host 'Error: NPM no se detecto. Por favor, reinicia tu PC e intenta de nuevo.' -ForegroundColor Red; ^
    }"

echo.
echo Presiona cualquier tecla para salir...
pause >nul
