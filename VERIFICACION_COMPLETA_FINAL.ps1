# VERIFICACION COMPLETA Y DEFINITIVA
# Sin errores, sin parches, PROFESIONAL

$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "VERIFICACION COMPLETA - ECONEURA" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan
Write-Host ""

$allPassed = $true

# BACKEND
Write-Host "BACKEND:" -ForegroundColor Yellow
cd C:\Users\Usuario\ECONEURA-OK\backend

Write-Host "  Ejecutando tests..." -ForegroundColor Gray
$backendTests = npm test 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host "  OK: Tests pasando" -ForegroundColor Green
} else {
    Write-Host "  FALLO: Tests fallaron" -ForegroundColor Red
    $allPassed = $false
}

Write-Host ""

# FRONTEND
Write-Host "FRONTEND:" -ForegroundColor Yellow
cd C:\Users\Usuario\ECONEURA-OK\frontend

Write-Host "  Verificando node_modules..." -ForegroundColor Gray
$packages = (Get-ChildItem node_modules -Directory -ErrorAction SilentlyContinue).Count
Write-Host "  OK: $packages packages instalados" -ForegroundColor Green

Write-Host "  Ejecutando build..." -ForegroundColor Gray
$frontendBuild = npm run build 2>&1
if ($LASTEXITCODE -eq 0 -and (Test-Path "dist")) {
    $distFiles = (Get-ChildItem dist -Recurse -File).Count
    Write-Host "  OK: Build completado ($distFiles archivos)" -ForegroundColor Green
} else {
    Write-Host "  FALLO: Build fallo" -ForegroundColor Red
    $allPassed = $false
}

Write-Host ""

# RESULTADO
Write-Host "====================================" -ForegroundColor Cyan
if ($allPassed) {
    Write-Host "TODO VERIFICADO - LISTO PARA GITHUB" -ForegroundColor Green
    Write-Host ""
    Write-Host "Proximos pasos:" -ForegroundColor Cyan
    Write-Host "  1. git add ." -ForegroundColor Gray
    Write-Host "  2. git commit -m 'docs: proyecto completo y verificado'" -ForegroundColor Gray
    Write-Host "  3. git push origin main" -ForegroundColor Gray
    Write-Host ""
    exit 0
} else {
    Write-Host "HAY FALLOS - REVISAR ARRIBA" -ForegroundColor Red
    Write-Host ""
    exit 1
}

