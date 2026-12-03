#!/usr/bin/env pwsh
# Script de Verificación y Guía Automatizada para DemoBanco

$Host.UI.RawUI.WindowTitle = "🚀 DemoBanco - Publicador Automático"

function Show-Banner {
    Clear-Host
    Write-Host ""
    Write-Host "╔════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
    Write-Host "║          🚀 DEMOBANCO - PUBLICADOR AUTOMÁTICO          ║" -ForegroundColor Cyan
    Write-Host "╚════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
    Write-Host ""
}

function Show-Step {
    param([int]$Number, [string]$Title)
    Write-Host "[$Number] $Title" -ForegroundColor Yellow
    Write-Host "─" * 60 -ForegroundColor Gray
}

function Show-Action {
    param([string]$Text)
    Write-Host "  → $Text" -ForegroundColor Cyan
}

function Show-Done {
    param([string]$Text)
    Write-Host "  ✓ $Text" -ForegroundColor Green
}

function Show-Warning {
    param([string]$Text)
    Write-Host "  ⚠ $Text" -ForegroundColor Yellow
}

function Show-Error {
    param([string]$Text)
    Write-Host "  ✗ $Text" -ForegroundColor Red
}

function Pause-Continue {
    param([string]$Message = "Presiona ENTER para continuar...")
    Write-Host ""
    Write-Host $Message -ForegroundColor Yellow
    [System.Console]::ReadLine() | Out-Null
}

# Verificaciones iniciales
Show-Banner

Show-Step 1 "Verificando ambiente local"
Show-Action "Revisando git..."

$gitVersion = git --version 2>$null
if ($LASTEXITCODE -eq 0) {
    Show-Done "Git instalado: $gitVersion"
} else {
    Show-Error "Git no encontrado"
    exit 1
}

Show-Action "Revisando repositorio local..."
if (Test-Path ".git") {
    Show-Done "Repositorio Git encontrado"
    $commits = git log --oneline 2>$null | Measure-Object
    Show-Done "Commits: $($commits.Count)"
    git log --oneline -3
} else {
    Show-Error "No se encontró repositorio Git"
    exit 1
}

Show-Action "Revisando archivos..."
$files = @("index.html", "admin.html", "vercel.json")
foreach ($file in $files) {
    if (Test-Path $file) {
        Show-Done "$file encontrado"
    } else {
        Show-Error "$file NO encontrado"
    }
}

Write-Host ""
Write-Host ""
Show-Step 2 "¿Qué deseas hacer?"
Write-Host ""
Write-Host "  [1] Crear repositorio en GitHub (automático con token)" -ForegroundColor Cyan
Write-Host "  [2] Subir código a GitHub (ya tengo el repositorio)" -ForegroundColor Cyan
Write-Host "  [3] Abrir sitio localmente" -ForegroundColor Cyan
Write-Host "  [4] Ver estado del repositorio" -ForegroundColor Cyan
Write-Host "  [5] Salir" -ForegroundColor Cyan
Write-Host ""

$choice = Read-Host "Selecciona (1-5)"

switch ($choice) {
    "1" {
        Write-Host ""
        Show-Step 3 "Crear Repositorio con Token"
        
        Show-Action "Abriendo archivo de configuración..."
        $setupFile = "$PSScriptRoot\setup.html"
        
        if (Test-Path $setupFile) {
            Start-Process $setupFile
            Show-Done "Archivo setup.html abierto en tu navegador"
            
            Write-Host ""
            Show-Action "En el navegador:"
            Write-Host "  1. Genera un token en: github.com/settings/tokens/new"
            Write-Host "  2. Pégalo en el archivo que se acaba de abrir"
            Write-Host "  3. Haz clic en '▶️ Crear Repositorio en GitHub'"
            Write-Host ""
            Show-Warning "El token NO se almacena, solo se usa en este navegador"
            
            Pause-Continue "Presiona ENTER una vez que hayas creado el repositorio..."
            
            Write-Host ""
            Write-Host "¿Qué es la URL de tu repositorio?" -ForegroundColor Yellow
            $repoUrl = Read-Host "Pega la URL (ej: https://github.com/trodad29/DemoBanco.git)"
            
            if ($repoUrl) {
                Show-Action "Configurando git..."
                git remote remove origin 2>$null
                git remote add origin $repoUrl
                git branch -M main
                
                Show-Action "Subiendo código..."
                git push -u origin main
                
                if ($LASTEXITCODE -eq 0) {
                    Show-Done "¡Código subido a GitHub!"
                    Write-Host ""
                    Write-Host "Próximo paso: Vercel" -ForegroundColor Green
                    Write-Host "Ve a: https://vercel.com/new" -ForegroundColor Cyan
                    
                    $openVercel = Read-Host "¿Deseas abrir Vercel ahora? (S/N)"
                    if ($openVercel -eq "S" -or $openVercel -eq "s") {
                        Start-Process "https://vercel.com/new"
                    }
                }
            }
        } else {
            Show-Error "No se encontró setup.html"
        }
    }
    
    "2" {
        Write-Host ""
        Show-Step 3 "Subir Código a GitHub"
        
        Write-Host "Necesitamos la URL de tu repositorio" -ForegroundColor Yellow
        Write-Host ""
        Show-Action "Ve a: github.com/tu-usuario/DemoBanco"
        Show-Action "Haz clic en el botón verde 'Code'"
        Show-Action "Selecciona HTTPS y copia la URL"
        Write-Host ""
        
        $repoUrl = Read-Host "Pega la URL aquí"
        
        if ($repoUrl) {
            git remote remove origin 2>$null
            git remote add origin $repoUrl
            git branch -M main
            
            Show-Action "Subiendo código a GitHub..."
            Write-Host ""
            
            git push -u origin main
            
            if ($LASTEXITCODE -eq 0) {
                Write-Host ""
                Show-Done "¡Código subido exitosamente!"
                Show-Done "URL: $repoUrl"
                
                Write-Host ""
                Write-Host "🎉 Tu código está en GitHub" -ForegroundColor Green
                Write-Host ""
                Write-Host "Próximo paso: Desplegar en Vercel" -ForegroundColor Green
                Write-Host "  1. Ve a: https://vercel.com/new" -ForegroundColor Cyan
                Write-Host "  2. Importa tu repositorio DemoBanco" -ForegroundColor Cyan
                Write-Host "  3. Haz clic en 'Deploy'" -ForegroundColor Cyan
            } else {
                Show-Error "Error al hacer push"
            }
        }
    }
    
    "3" {
        Write-Host ""
        Show-Step 3 "Abriendo sitio localmente..."
        $indexPath = "$PSScriptRoot\index.html"
        if (Test-Path $indexPath) {
            Start-Process $indexPath
            Show-Done "Sitio abierto en tu navegador"
        } else {
            Show-Error "No se encontró index.html"
        }
    }
    
    "4" {
        Write-Host ""
        Show-Step 3 "Estado del Repositorio"
        Write-Host ""
        
        Write-Host "Commits:" -ForegroundColor Cyan
        git log --oneline -5
        
        Write-Host ""
        Write-Host "Remoto:" -ForegroundColor Cyan
        $remote = git remote -v
        if ($remote) {
            Write-Host $remote
        } else {
            Write-Host "Sin remoto configurado (aún)" -ForegroundColor Yellow
        }
        
        Write-Host ""
        Write-Host "Estado de archivos:" -ForegroundColor Cyan
        git status --short
    }
    
    "5" {
        Write-Host ""
        Write-Host "¡Hasta luego! 👋" -ForegroundColor Green
        exit 0
    }
    
    default {
        Write-Host "Opción no válida" -ForegroundColor Red
        exit 1
    }
}

Write-Host ""
Pause-Continue "Presiona ENTER para terminar..."
