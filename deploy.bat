@echo off
REM Script para conectar DemoBanco a GitHub y hacer push
REM Uso: deploy.bat TuUsuarioGitHub

setlocal enabledelayedexpansion

if "%1"=="" (
    echo.
    echo [ERROR] Debes proporcionar tu usuario de GitHub
    echo Uso: deploy.bat TuUsuarioGitHub
    echo Ejemplo: deploy.bat trodad
    echo.
    pause
    exit /b 1
)

set GITHUB_USER=%1
set REPO_NAME=DemoBanco
set REPO_URL=git@github.com:%GITHUB_USER%/%REPO_NAME%.git

echo.
echo ========================================
echo Configurando DemoBanco para GitHub
echo ========================================
echo Usuario: %GITHUB_USER%
echo Repositorio: %REPO_URL%
echo.

cd /d "%~dp0"

echo [1/3] Configurando git remoto...
git remote remove origin 2>nul
git remote add origin %REPO_URL%

echo [2/3] Cambiando rama a 'main'...
git branch -M main

echo [3/3] Subiendo archivos a GitHub...
git push -u origin main

if errorlevel 1 (
    echo.
    echo [ERROR] No se pudo subir a GitHub
    echo Posibles causas:
    echo - Falta de clave SSH configurada
    echo - Repositorio no existe en GitHub
    echo - Permisos insuficientes
    echo.
    echo Solución: 
    echo 1. Crea el repositorio manualmente en github.com
    echo 2. Genera una clave SSH con: ssh-keygen -t rsa -b 4096
    echo.
    pause
    exit /b 1
)

echo.
echo ========================================
echo ✅ ¡Listo para Vercel!
echo ========================================
echo.
echo Próximos pasos:
echo 1. Ve a https://vercel.com/signup
echo 2. Haz clic en "Continue with GitHub"
echo 3. Selecciona el repositorio DemoBanco
echo 4. Haz clic en "Deploy"
echo.
pause
