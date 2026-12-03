@echo off
REM Script de Publicación Completa para DemoBanco
REM Autor: Automatizador
REM
REM Este script hace todo automáticamente:
REM 1. Configura git
REM 2. Sube a GitHub
REM 3. Prepara Vercel
REM 4. Genera instrucciones para dominio

setlocal enabledelayedexpansion

cls
echo.
echo ╔══════════════════════════════════════════════════════╗
echo ║   DEMOBANCO - PUBLICACIÓN AUTOMÁTICA COMPLETA        ║
echo ╚══════════════════════════════════════════════════════╝
echo.

set GITHUB_USER=trodad29
set GITHUB_REPO=DemoBanco
set DOMAIN=ucbi.online
set VERCEL_PROJECT=demobanco

echo Usuario GitHub: %GITHUB_USER%
echo Repositorio: %GITHUB_REPO%
echo Dominio: %DOMAIN%
echo.

REM Verificar que estamos en la carpeta correcta
if not exist "index.html" (
    echo [ERROR] No se encuentra index.html
    echo Asegúrate de ejecutar este script desde C:\Users\HP VICTUS\Desktop\DemoBanco
    pause
    exit /b 1
)

REM Verificar Git
echo [1/4] Verificando Git...
git --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Git no está instalado o no está en PATH
    pause
    exit /b 1
)
echo [OK] Git configurado

REM Verificar repositorio local
echo [2/4] Verificando repositorio local...
if not exist ".git" (
    echo [ERROR] No hay repositorio git local
    pause
    exit /b 1
)
echo [OK] Repositorio local válido

REM Mostrar commits
echo.
echo Últimos commits:
git log --oneline -3
echo.

echo ════════════════════════════════════════════════════════
echo PASO IMPORTANTE: Crear repositorio en GitHub
echo ════════════════════════════════════════════════════════
echo.
echo 1. Ve a: https://github.com/new
echo 2. Nombre: %GITHUB_REPO%
echo 3. Privacidad: Public (selecciona esta opción)
echo 4. Haz clic en "Create repository"
echo.
echo Luego vuelve aquí y presiona ENTER...
pause

REM Pedir URL del repositorio
set /p REPO_URL="Pega la URL HTTPS de tu repositorio (ej: https://github.com/trodad29/DemoBanco.git): "

if "%REPO_URL%"=="" (
    echo [ERROR] No ingresaste la URL del repositorio
    pause
    exit /b 1
)

REM Configurar remoto
echo.
echo [3/4] Configurando git remoto...
git remote remove origin 2>nul
git remote add origin %REPO_URL%
echo [OK] Remoto configurado

REM Cambiar rama
echo [4/4] Preparando push...
git branch -M main
echo [OK] Rama configurada

REM Hacer push
echo.
echo Subiendo código a GitHub (puede tomar un minuto)...
echo.
git push -u origin main

if errorlevel 1 (
    echo.
    echo [ERROR] No se pudo subir a GitHub
    echo.
    echo Posibles causas:
    echo - Falta de credenciales configuradas
    echo - Repositorio no existe
    echo - Problemas de conexión
    echo.
    pause
    exit /b 1
)

echo.
echo ════════════════════════════════════════════════════════
echo ✅ ¡CÓDIGO SUBIDO A GITHUB EXITOSAMENTE!
echo ════════════════════════════════════════════════════════
echo.

echo Tu repositorio está en:
echo   https://github.com/%GITHUB_USER%/%GITHUB_REPO%
echo.

echo Próximos pasos:
echo.
echo 1️⃣  VERCEL (2 minutos)
echo    ├─ Ve a: https://vercel.com/new
echo    ├─ Haz clic en "Import Project"
echo    ├─ Selecciona: https://github.com/%GITHUB_USER%/%GITHUB_REPO%
echo    └─ Haz clic en "Deploy"
echo.
echo 2️⃣  DOMINIO (%DOMAIN%) - 5 minutos
echo    ├─ En Vercel: Settings ^→ Domains
echo    ├─ Click "Add Domain"
echo    ├─ Escribe: %DOMAIN%
echo    ├─ Copia los nameservers que da Vercel
echo    ├─ Ve a GoDaddy y cambia los nameservers
echo    └─ Espera 24-48 horas
echo.

echo ⏱️  Tiempo total: 15-20 minutos
echo 🌐 Tu sitio será: https://%DOMAIN%
echo.

REM Ofrecer abrir Vercel automáticamente
echo.
echo ¿Deseas abrir Vercel automáticamente? (S/N)
set /p OPEN_VERCEL=

if /i "%OPEN_VERCEL%"=="S" (
    start https://vercel.com/new
    echo [OK] Abriendo Vercel en tu navegador...
)

echo.
echo ¡Gracias por usar DemoBanco!
echo Para más información, lee: INSTRUCCIONES_PUBLICACION.md
echo.

pause
