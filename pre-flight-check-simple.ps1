# Pre-flight check simplificado
$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "PRE-FLIGHT CHECK - ECONEURA" -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""

$errors = @()
$warnings = @()

# 1. Archivos criticos
Write-Host "1. Validando archivos..." -ForegroundColor Yellow
$required = @(
    "backend/package.json",
    "backend/server.js",
    "frontend/package.json",
    "frontend/vite.config.ts",
    "README.md",
    "DEPLOYMENT.md",
    "INDEX.md"
)

foreach ($file in $required) {
    if (Test-Path $file) {
        Write-Host "   OK: $file" -ForegroundColor Green
    } else {
        Write-Host "   FALTA: $file" -ForegroundColor Red
        $errors += $file
    }
}

# 2. Node.js
Write-Host ""
Write-Host "2. Validando Node.js..." -ForegroundColor Yellow
try {
    $nodeVersion = node --version
    Write-Host "   OK: Node.js $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "   ERROR: Node.js no encontrado" -ForegroundColor Red
    $errors += "Node.js"
}

# 3. npm
Write-Host ""
Write-Host "3. Validando npm..." -ForegroundColor Yellow
try {
    $npmVersion = npm --version
    Write-Host "   OK: npm $npmVersion" -ForegroundColor Green
} catch {
    Write-Host "   ERROR: npm no encontrado" -ForegroundColor Red
    $errors += "npm"
}

# 4. Azure CLI
Write-Host ""
Write-Host "4. Validando Azure CLI..." -ForegroundColor Yellow
try {
    $azVersion = az --version
    Write-Host "   OK: Azure CLI instalado" -ForegroundColor Green
    
    $account = az account show 2>$null | ConvertFrom-Json
    if ($account) {
        Write-Host "   OK: Autenticado como $($account.user.name)" -ForegroundColor Green
    } else {
        Write-Host "   ADVERTENCIA: No autenticado (ejecuta: az login)" -ForegroundColor Yellow
        $warnings += "Azure CLI no autenticado"
    }
} catch {
    Write-Host "   ERROR: Azure CLI no encontrado" -ForegroundColor Red
    $errors += "Azure CLI"
}

# 5. Git
Write-Host ""
Write-Host "5. Validando Git..." -ForegroundColor Yellow
try {
    $gitVersion = git --version
    Write-Host "   OK: $gitVersion" -ForegroundColor Green
    
    if (Test-Path ".git") {
        Write-Host "   OK: Directorio es repositorio Git" -ForegroundColor Green
    } else {
        Write-Host "   ADVERTENCIA: No es repositorio Git" -ForegroundColor Yellow
        $warnings += "No es repositorio Git"
    }
} catch {
    Write-Host "   ERROR: Git no encontrado" -ForegroundColor Red
    $errors += "Git"
}

# 6. PowerShell
Write-Host ""
Write-Host "6. Validando PowerShell..." -ForegroundColor Yellow
$psVersion = $PSVersionTable.PSVersion
Write-Host "   OK: PowerShell $($psVersion.Major).$($psVersion.Minor)" -ForegroundColor Green

# Resultado
Write-Host ""
Write-Host "================================================" -ForegroundColor Cyan
Write-Host "RESULTADO" -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Errores:       $($errors.Count)" -ForegroundColor $(if ($errors.Count -gt 0) { "Red" } else { "Green" })
Write-Host "Advertencias:  $($warnings.Count)" -ForegroundColor $(if ($warnings.Count -gt 0) { "Yellow" } else { "Green" })
Write-Host ""

if ($errors.Count -eq 0) {
    Write-Host "LISTO PARA DEPLOYMENT" -ForegroundColor Green
    Write-Host ""
    Write-Host "Proximos pasos:" -ForegroundColor Cyan
    Write-Host "  1. cd infrastructure/azure/scripts" -ForegroundColor Gray
    Write-Host "  2. .\setup-azure-staging-v2.ps1" -ForegroundColor Gray
    Write-Host ""
    exit 0
} else {
    Write-Host "HAY ERRORES CRITICOS" -ForegroundColor Red
    Write-Host ""
    Write-Host "Corrige los errores y vuelve a ejecutar" -ForegroundColor Gray
    Write-Host ""
    exit 1
}

