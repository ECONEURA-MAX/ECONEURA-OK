# Script Profesional: Instalacion Completa y Verificada del Frontend
# Version: 1.0
# Objetivo: Instalar TODAS las dependencias y verificar integridad

$ErrorActionPreference = "Continue"
$frontendPath = "C:\Users\Usuario\ECONEURA-OK\frontend"

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "INSTALACION PROFESIONAL FRONTEND" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 1. VERIFICAR ESTADO ACTUAL
Write-Host "1. VERIFICANDO ESTADO ACTUAL..." -ForegroundColor Yellow
Write-Host ""

cd $frontendPath

# Verificar package.json
if (Test-Path "package.json") {
    $pkg = Get-Content "package.json" | ConvertFrom-Json
    $totalDeps = ($pkg.dependencies.PSObject.Properties).Count
    $totalDevDeps = ($pkg.devDependencies.PSObject.Properties).Count
    $totalRequired = $totalDeps + $totalDevDeps
    
    Write-Host "   package.json:" -ForegroundColor Green
    Write-Host "   - Dependencies: $totalDeps" -ForegroundColor Gray
    Write-Host "   - DevDependencies: $totalDevDeps" -ForegroundColor Gray
    Write-Host "   - TOTAL REQUERIDO: $totalRequired paquetes" -ForegroundColor Cyan
    Write-Host ""
} else {
    Write-Host "   ERROR: package.json no encontrado" -ForegroundColor Red
    exit 1
}

# Verificar node_modules actual
if (Test-Path "node_modules") {
    $currentPackages = (Get-ChildItem "node_modules" -Directory -ErrorAction SilentlyContinue).Count
    Write-Host "   node_modules actual: $currentPackages paquetes" -ForegroundColor Yellow
    Write-Host ""
} else {
    Write-Host "   node_modules: NO EXISTE" -ForegroundColor Red
    Write-Host ""
}

# 2. LIMPIEZA COMPLETA
Write-Host "2. LIMPIEZA COMPLETA..." -ForegroundColor Yellow
Write-Host ""

Write-Host "   Eliminando node_modules..." -ForegroundColor Gray
if (Test-Path "node_modules") {
    Remove-Item -Recurse -Force "node_modules" -ErrorAction SilentlyContinue
    Write-Host "   OK: node_modules eliminado" -ForegroundColor Green
}

Write-Host "   Eliminando package-lock.json..." -ForegroundColor Gray
if (Test-Path "package-lock.json") {
    Remove-Item -Force "package-lock.json" -ErrorAction SilentlyContinue
    Write-Host "   OK: package-lock.json eliminado" -ForegroundColor Green
}

Write-Host "   Eliminando dist..." -ForegroundColor Gray
if (Test-Path "dist") {
    Remove-Item -Recurse -Force "dist" -ErrorAction SilentlyContinue
    Write-Host "   OK: dist eliminado" -ForegroundColor Green
}

Write-Host "   Limpiando cache npm..." -ForegroundColor Gray
npm cache clean --force 2>$null
Write-Host "   OK: Cache limpiado" -ForegroundColor Green
Write-Host ""

# 3. VERIFICAR ENTORNO
Write-Host "3. VERIFICANDO ENTORNO..." -ForegroundColor Yellow
Write-Host ""

$nodeVersion = node --version
$npmVersion = npm --version
Write-Host "   Node.js: $nodeVersion" -ForegroundColor Green
Write-Host "   npm: $npmVersion" -ForegroundColor Green
Write-Host ""

# Verificar PATH
$cmdPath = "C:\Windows\System32\cmd.exe"
if (Test-Path $cmdPath) {
    Write-Host "   cmd.exe: OK" -ForegroundColor Green
} else {
    Write-Host "   cmd.exe: ERROR - No encontrado" -ForegroundColor Red
}
Write-Host ""

# 4. INSTALACION COMPLETA
Write-Host "4. INSTALANDO TODAS LAS DEPENDENCIAS..." -ForegroundColor Yellow
Write-Host "   Esto tomara 3-5 minutos..." -ForegroundColor Gray
Write-Host ""

$installStart = Get-Date

# Intentar instalacion normal primero
Write-Host "   Ejecutando: npm install" -ForegroundColor Cyan
npm install 2>&1 | Tee-Object -Variable installOutput

$installEnd = Get-Date
$installDuration = ($installEnd - $installStart).TotalSeconds

Write-Host ""
Write-Host "   Duracion: $([math]::Round($installDuration, 1)) segundos" -ForegroundColor Gray
Write-Host ""

# 5. VERIFICACION POST-INSTALACION
Write-Host "5. VERIFICANDO INSTALACION..." -ForegroundColor Yellow
Write-Host ""

if (Test-Path "node_modules") {
    $installedPackages = (Get-ChildItem "node_modules" -Directory -ErrorAction SilentlyContinue).Count
    
    Write-Host "   Paquetes instalados: $installedPackages" -ForegroundColor Cyan
    Write-Host "   Paquetes requeridos: $totalRequired" -ForegroundColor Cyan
    
    # Verificar paquetes criticos
    $criticalPackages = @("react", "react-dom", "vite", "typescript", "tailwindcss")
    $missingCritical = @()
    
    Write-Host ""
    Write-Host "   Verificando paquetes criticos:" -ForegroundColor Gray
    
    foreach ($pkg in $criticalPackages) {
        if (Test-Path "node_modules\$pkg") {
            Write-Host "   OK: $pkg" -ForegroundColor Green
        } else {
            Write-Host "   FALTA: $pkg" -ForegroundColor Red
            $missingCritical += $pkg
        }
    }
    
    Write-Host ""
    
    if ($missingCritical.Count -eq 0 -and $installedPackages -ge ($totalRequired * 0.9)) {
        Write-Host "   INSTALACION EXITOSA" -ForegroundColor Green
        $installSuccess = $true
    } else {
        Write-Host "   INSTALACION INCOMPLETA" -ForegroundColor Yellow
        $installSuccess = $false
    }
} else {
    Write-Host "   ERROR: node_modules no fue creado" -ForegroundColor Red
    $installSuccess = $false
}

Write-Host ""

# 6. BUILD DE PRUEBA
if ($installSuccess) {
    Write-Host "6. EJECUTANDO BUILD DE PRUEBA..." -ForegroundColor Yellow
    Write-Host ""
    
    $buildStart = Get-Date
    
    Write-Host "   Ejecutando: npm run build" -ForegroundColor Cyan
    npm run build 2>&1 | Tee-Object -Variable buildOutput
    
    $buildEnd = Get-Date
    $buildDuration = ($buildEnd - $buildStart).TotalSeconds
    
    Write-Host ""
    Write-Host "   Duracion: $([math]::Round($buildDuration, 1)) segundos" -ForegroundColor Gray
    Write-Host ""
    
    if (Test-Path "dist") {
        $distFiles = (Get-ChildItem "dist" -Recurse -File).Count
        Write-Host "   OK: Build completado ($distFiles archivos en dist/)" -ForegroundColor Green
        $buildSuccess = $true
    } else {
        Write-Host "   ERROR: Build fallo - dist/ no fue creado" -ForegroundColor Red
        $buildSuccess = $false
    }
} else {
    Write-Host "6. BUILD OMITIDO (instalacion incompleta)" -ForegroundColor Yellow
    $buildSuccess = $false
}

Write-Host ""

# 7. REPORTE FINAL
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "REPORTE FINAL" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Limpieza:              OK" -ForegroundColor Green
Write-Host "Instalacion:           $(if ($installSuccess) { 'OK' } else { 'FALLO' })" -ForegroundColor $(if ($installSuccess) { "Green" } else { "Red" })
Write-Host "Build:                 $(if ($buildSuccess) { 'OK' } else { 'FALLO' })" -ForegroundColor $(if ($buildSuccess) { "Green" } else { "Red" })
Write-Host ""
Write-Host "Paquetes instalados:   $installedPackages / $totalRequired" -ForegroundColor Cyan
Write-Host "Tiempo total:          $([math]::Round($installDuration + $(if ($buildSuccess) { $buildDuration } else { 0 }), 1)) segundos" -ForegroundColor Cyan
Write-Host ""

if ($installSuccess -and $buildSuccess) {
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "FRONTEND COMPLETO Y VERIFICADO" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Proximos pasos:" -ForegroundColor Cyan
    Write-Host "  1. Probar dev server: npm run dev" -ForegroundColor Gray
    Write-Host "  2. Commitear cambios" -ForegroundColor Gray
    Write-Host "  3. Push a GitHub" -ForegroundColor Gray
    Write-Host ""
    exit 0
} else {
    Write-Host "========================================" -ForegroundColor Red
    Write-Host "HAY PROBLEMAS - REVISAR LOGS" -ForegroundColor Red
    Write-Host "========================================" -ForegroundColor Red
    Write-Host ""
    
    if (-not $installSuccess) {
        Write-Host "Problema: Instalacion incompleta" -ForegroundColor Yellow
        Write-Host "Solucion: Revisar errores de npm arriba" -ForegroundColor Yellow
        Write-Host ""
    }
    
    if (-not $buildSuccess) {
        Write-Host "Problema: Build fallo" -ForegroundColor Yellow
        Write-Host "Solucion: Revisar errores de build arriba" -ForegroundColor Yellow
        Write-Host ""
    }
    
    exit 1
}

