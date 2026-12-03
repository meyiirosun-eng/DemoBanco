# Script de Despliegue para DemoBanco
# Uso: .\deploy.ps1 -GitHubUser "tunombre"

param(
    [Parameter(Mandatory=$true)]
    [string]$GitHubUser,
    
    [string]$RepositoryName = "DemoBanco"
)

$repoUrl = "git@github.com:$GitHubUser/$RepositoryName.git"
$currentDir = Get-Location

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Configurando DemoBanco para GitHub" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Usuario: $GitHubUser" -ForegroundColor Yellow
Write-Host "Repositorio: $repoUrl" -ForegroundColor Yellow
Write-Host ""

try {
    Write-Host "[1/3] Configurando git remoto..." -ForegroundColor Green
    git remote remove origin 2>$null
    git remote add origin $repoUrl
    
    Write-Host "[2/3] Cambiando rama a 'main'..." -ForegroundColor Green
    git branch -M main
    
    Write-Host "[3/3] Subiendo archivos a GitHub..." -ForegroundColor Green
    git push -u origin main
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "========================================" -ForegroundColor Green
        Write-Host "✅ ¡Listo para Vercel!" -ForegroundColor Green
        Write-Host "========================================" -ForegroundColor Green
        Write-Host ""
        Write-Host "Próximos pasos:" -ForegroundColor Cyan
        Write-Host "1. Ve a https://vercel.com/signup" -ForegroundColor Yellow
        Write-Host "2. Haz clic en 'Continue with GitHub'" -ForegroundColor Yellow
        Write-Host "3. Selecciona el repositorio $RepositoryName" -ForegroundColor Yellow
        Write-Host "4. Haz clic en 'Deploy'" -ForegroundColor Yellow
        Write-Host ""
    }
    else {
        Write-Host ""
        Write-Host "❌ Error al subir a GitHub" -ForegroundColor Red
        Write-Host ""
        Write-Host "Posibles causas:" -ForegroundColor Yellow
        Write-Host "- Falta de clave SSH configurada" -ForegroundColor Gray
        Write-Host "- Repositorio no existe en GitHub" -ForegroundColor Gray
        Write-Host "- Permisos insuficientes" -ForegroundColor Gray
        Write-Host ""
        exit 1
    }
}
catch {
    Write-Host "Error: $_" -ForegroundColor Red
    exit 1
}
