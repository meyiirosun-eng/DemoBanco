#!/usr/bin/env pwsh
# Script de Despliegue Automático para DemoBanco
# Este script sube tu código a GitHub y prepara Vercel

param(
    [Parameter(Mandatory=$true, HelpMessage="URL HTTPS del repositorio (ej: https://github.com/usuario/DemoBanco.git)")]
    [string]$RepositoryUrl,
    
    [Parameter(Mandatory=$false)]
    [string]$GitHubUsername = "trodad29"
)

$ErrorActionPreference = "Stop"

# Colores
$Success = @{ ForegroundColor = "Green" }
$Error = @{ ForegroundColor = "Red" }
$Info = @{ ForegroundColor = "Cyan" }
$Warn = @{ ForegroundColor = "Yellow" }

function Write-Header {
    param([string]$Text)
    Write-Host ""
    Write-Host "╔════════════════════════════════════════╗" @Info
    Write-Host "║ $Text" @Info
    Write-Host "╚════════════════════════════════════════╝" @Info
    Write-Host ""
}

function Write-Step {
    param([int]$Number, [string]$Text)
    Write-Host "[$Number] $Text" @Info
}

try {
    Write-Header "DEMOBANCO - DESPLIEGUE AUTOMÁTICO"
    
    Write-Host "Usuario GitHub: $GitHubUsername" @Warn
    Write-Host "Repositorio: $RepositoryUrl" @Warn
    Write-Host ""
    
    # Paso 1: Cambiar al directorio
    Write-Step 1 "Configurando git remoto..."
    $scriptDir = $PSScriptRoot
    if (-not (Test-Path $scriptDir)) {
        $scriptDir = Get-Location
    }
    
    Set-Location $scriptDir
    
    # Verificar que tenemos un repositorio git
    if (-not (Test-Path ".git")) {
        Write-Host "Error: No se encontró .git" @Error
        exit 1
    }
    
    Write-Host "  ✓ En directorio: $scriptDir" @Success
    
    # Paso 2: Configurar remoto
    Write-Step 2 "Agregando remoto de GitHub..."
    
    $existingRemote = git remote get-url origin 2>$null
    if ($existingRemote) {
        git remote remove origin
        Write-Host "  ✓ Remoto anterior removido" @Success
    }
    
    git remote add origin $RepositoryUrl
    Write-Host "  ✓ Remoto agregado: $RepositoryUrl" @Success
    
    # Paso 3: Cambiar rama a main
    Write-Step 3 "Configurando rama principal..."
    git branch -M main
    Write-Host "  ✓ Rama cambiada a 'main'" @Success
    
    # Paso 4: Hacer push
    Write-Step 4 "Subiendo código a GitHub..."
    git push -u origin main -v
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  ✓ Código subido correctamente" @Success
    } else {
        Write-Host "  ⚠ Hubo un error al hacer push" @Warn
        exit 1
    }
    
    # Paso 5: Información final
    Write-Header "✅ ÉXITO - CÓDIGO EN GITHUB"
    
    Write-Host "Tu repositorio está en:" @Success
    Write-Host "  → https://github.com/$GitHubUsername/DemoBanco" @Info
    Write-Host ""
    Write-Host "Próximos pasos:" @Info
    Write-Host "  1. Ve a: https://vercel.com/new" @Info
    Write-Host "  2. Haz clic en 'Import Project'" @Info
    Write-Host "  3. Selecciona: https://github.com/$GitHubUsername/DemoBanco" @Info
    Write-Host "  4. Haz clic en 'Deploy'" @Info
    Write-Host ""
    Write-Host "⏱️  Tu sitio estará listo en 2-3 minutos" @Warn
    Write-Host "🌐 URL provisional: demobanco.vercel.app" @Warn
    Write-Host ""
    
}
catch {
    Write-Host ""
    Write-Host "❌ ERROR: $_" @Error
    Write-Host ""
    Write-Host "Soluciones posibles:" @Warn
    Write-Host "  • Verifica que el repositorio existe en GitHub" @Warn
    Write-Host "  • Verifica que tu token de acceso es válido" @Warn
    Write-Host "  • Verifica que tienes conexión a internet" @Warn
    Write-Host ""
    exit 1
}
