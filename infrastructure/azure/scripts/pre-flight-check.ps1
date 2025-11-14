# Pre-Flight Check - ECONEURA Azure Deployment
# Valida TODO antes de crear recursos en Azure
# Version: 2.0

param(
    [switch]$Verbose
)

$ErrorActionPreference = "Stop"
$checks = @()
$warnings = @()
$errors = @()

Write-Host ""
Write-Host "PRE-FLIGHT CHECK - ECONEURA" -ForegroundColor Cyan
Write-Host "====================================================" -ForegroundColor Cyan
Write-Host "Validando requisitos para deployment Azure..." -ForegroundColor Gray
Write-Host ""

# 1. ESTRUCTURA DE ARCHIVOS
Write-Host ""
Write-Host "1. VALIDANDO ESTRUCTURA DE ARCHIVOS..." -ForegroundColor Yellow

$requiredFiles = @(
    "backend/package.json",
    "backend/server.js",
    "frontend/package.json",
    "frontend/vite.config.ts",
    ".github/workflows/ci.yml",
    ".github/workflows/azure-backend-deploy.yml",
    ".github/workflows/azure-frontend-deploy.yml",
    "infrastructure/azure/scripts/setup-azure-staging-v2.ps1",
    "infrastructure/azure/scripts/setup-github-secrets.ps1",
    "infrastructure/azure/scripts/test-deployment.ps1",
    "README.md",
    "DEPLOYMENT.md",
    "INDEX.md"
)

$missingFiles = @()
foreach ($file in $requiredFiles) {
    if (Test-Path $file) {
        $checks += "OK: $file"
    } else {
        $missingFiles += $file
        $errors += "FALTA: $file"
    }
}

if ($missingFiles.Count -eq 0) {
    Write-Host "   OK: Todos los archivos criticos presentes ($($requiredFiles.Count)/$($requiredFiles.Count))" -ForegroundColor Green
} else {
    Write-Host "   ERROR: FALTAN $($missingFiles.Count) archivos criticos" -ForegroundColor Red
    $missingFiles | ForEach-Object { Write-Host "      - $_" -ForegroundColor Red }
}

# 2. BACKEND
Write-Host ""
Write-Host "2. VALIDANDO BACKEND..." -ForegroundColor Yellow

if (Test-Path "backend/package.json") {
    try {
        $backendPkg = Get-Content "backend/package.json" -Raw | ConvertFrom-Json
        Write-Host "   OK: package.json valido" -ForegroundColor Green
        
        $requiredDeps = @("express", "pg", "ioredis", "jsonwebtoken", "openai")
        $missingDeps = @()
        foreach ($dep in $requiredDeps) {
            if (-not $backendPkg.dependencies.$dep) {
                $missingDeps += $dep
            }
        }
        
        if ($missingDeps.Count -eq 0) {
            Write-Host "   OK: Dependencias criticas presentes" -ForegroundColor Green
        } else {
            $warnings += "ADVERTENCIA: Faltan dependencias backend: $($missingDeps -join ', ')"
        }
    } catch {
        $errors += "ERROR: package.json backend invalido"
    }
}

if (Test-Path "backend/node_modules") {
    $moduleCount = (Get-ChildItem "backend/node_modules" -Directory).Count
    Write-Host "   OK: node_modules instalados ($moduleCount paquetes)" -ForegroundColor Green
} else {
    $warnings += "ADVERTENCIA: backend/node_modules no existe (ejecuta: npm install)"
}

$testFiles = @(Get-ChildItem "backend/tests" -Filter "*.test.js" -ErrorAction SilentlyContinue).Count
if ($testFiles -gt 0) {
    Write-Host "   OK: $testFiles archivos de test encontrados" -ForegroundColor Green
} else {
    $warnings += "ADVERTENCIA: No se encontraron tests backend"
}

# 3. FRONTEND
Write-Host ""
Write-Host "3. VALIDANDO FRONTEND..." -ForegroundColor Yellow

if (Test-Path "frontend/package.json") {
    try {
        $frontendPkg = Get-Content "frontend/package.json" -Raw | ConvertFrom-Json
        Write-Host "   OK: package.json valido" -ForegroundColor Green
        
        $requiredDeps = @("react", "react-dom", "vite", "typescript")
        $missingDeps = @()
        foreach ($dep in $requiredDeps) {
            if (-not $frontendPkg.dependencies.$dep -and -not $frontendPkg.devDependencies.$dep) {
                $missingDeps += $dep
            }
        }
        
        if ($missingDeps.Count -eq 0) {
            Write-Host "   OK: Dependencias criticas presentes" -ForegroundColor Green
        } else {
            $warnings += "ADVERTENCIA: Faltan dependencias frontend: $($missingDeps -join ', ')"
        }
    } catch {
        $errors += "ERROR: package.json frontend invalido"
    }
}

if (Test-Path "frontend/node_modules") {
    $moduleCount = (Get-ChildItem "frontend/node_modules" -Directory).Count
    Write-Host "   OK: node_modules instalados ($moduleCount paquetes)" -ForegroundColor Green
} else {
    $warnings += "ADVERTENCIA: frontend/node_modules no existe (ejecuta: npm install)"
}

if (Test-Path "frontend/vite.config.ts") {
    Write-Host "   OK: vite.config.ts presente" -ForegroundColor Green
} else {
    $errors += "ERROR: frontend/vite.config.ts no encontrado"
}

# 4. WORKFLOWS CI/CD
Write-Host ""
Write-Host "4. VALIDANDO WORKFLOWS CI/CD..." -ForegroundColor Yellow

$workflows = @(
    ".github/workflows/ci.yml",
    ".github/workflows/azure-backend-deploy.yml",
    ".github/workflows/azure-frontend-deploy.yml"
)

foreach ($workflow in $workflows) {
    if (Test-Path $workflow) {
        try {
            $content = Get-Content $workflow -Raw
            if ($content -match "on:" -and $content -match "jobs:") {
                Write-Host "   OK: $($workflow.Split('/')[-1])" -ForegroundColor Green
            } else {
                $warnings += "ADVERTENCIA: $workflow puede tener formato incorrecto"
            }
        } catch {
            $errors += "ERROR: No se pudo leer $workflow"
        }
    } else {
        $errors += "ERROR: Falta workflow $workflow"
    }
}

# 5. SCRIPTS AZURE
Write-Host ""
Write-Host "5. VALIDANDO SCRIPTS AZURE..." -ForegroundColor Yellow

$azureScripts = @(
    "infrastructure/azure/scripts/setup-azure-staging-v2.ps1",
    "infrastructure/azure/scripts/setup-github-secrets.ps1",
    "infrastructure/azure/scripts/test-deployment.ps1"
)

foreach ($script in $azureScripts) {
    if (Test-Path $script) {
        $size = (Get-Item $script).Length / 1KB
        Write-Host "   OK: $($script.Split('/')[-1]) ($([math]::Round($size, 1)) KB)" -ForegroundColor Green
    } else {
        $errors += "ERROR: Falta script $script"
    }
}

# 6. DOCUMENTACION
Write-Host ""
Write-Host "6. VALIDANDO DOCUMENTACION..." -ForegroundColor Yellow

$docs = @(
    @{File="README.md"; MinLines=50},
    @{File="DEPLOYMENT.md"; MinLines=30},
    @{File="INDEX.md"; MinLines=100},
    @{File="docs/deployment/00-INICIO-AQUI.md"; MinLines=50},
    @{File="docs/deployment/01-AZURE-PASO-A-PASO.md"; MinLines=100}
)

foreach ($doc in $docs) {
    if (Test-Path $doc.File) {
        $lines = (Get-Content $doc.File).Count
        if ($lines -ge $doc.MinLines) {
            Write-Host "   OK: $($doc.File) ($lines lineas)" -ForegroundColor Green
        } else {
            $warnings += "ADVERTENCIA: $($doc.File) tiene solo $lines lineas (esperado: $($doc.MinLines)+)"
        }
    } else {
        $errors += "ERROR: Falta $($doc.File)"
    }
}

# 7. ENTORNO LOCAL
Write-Host ""
Write-Host "7. VALIDANDO ENTORNO LOCAL..." -ForegroundColor Yellow

# Node.js
try {
    $nodeVersion = node --version
    if ($nodeVersion -match "v(\d+)\.") {
        $major = [int]$Matches[1]
        if ($major -ge 20) {
            Write-Host "   OK: Node.js $nodeVersion (>= 20 requerido)" -ForegroundColor Green
        } else {
            $errors += "ERROR: Node.js $nodeVersion es muy antiguo (requiere >= 20)"
        }
    }
} catch {
    $errors += "ERROR: Node.js no encontrado (instala desde nodejs.org)"
}

# npm
try {
    $npmVersion = npm --version
    Write-Host "   OK: npm $npmVersion" -ForegroundColor Green
} catch {
    $errors += "ERROR: npm no encontrado"
}

# Git
try {
    $gitVersion = git --version
    Write-Host "   OK: $gitVersion" -ForegroundColor Green
    
    if (Test-Path ".git") {
        Write-Host "   OK: Directorio es un repositorio Git" -ForegroundColor Green
        
        $remote = git remote get-url origin 2>$null
        if ($remote) {
            Write-Host "   OK: Remote configurado: $remote" -ForegroundColor Green
        } else {
            $warnings += "ADVERTENCIA: No hay remote 'origin' configurado"
        }
    } else {
        $errors += "ERROR: Este directorio NO es un repositorio Git"
    }
} catch {
    $errors += "ERROR: Git no encontrado (instala desde git-scm.com)"
}

# PowerShell
$psVersion = $PSVersionTable.PSVersion
Write-Host "   OK: PowerShell $($psVersion.Major).$($psVersion.Minor)" -ForegroundColor Green

# 8. HERRAMIENTAS AZURE
Write-Host ""
Write-Host "8. VALIDANDO HERRAMIENTAS AZURE (opcional)..." -ForegroundColor Yellow

# Azure CLI
try {
    $azVersion = az version 2>$null | ConvertFrom-Json
    if ($azVersion.'azure-cli') {
        Write-Host "   OK: Azure CLI $($azVersion.'azure-cli')" -ForegroundColor Green
        
        try {
            $account = az account show 2>$null | ConvertFrom-Json
            if ($account) {
                Write-Host "   OK: Autenticado en Azure: $($account.user.name)" -ForegroundColor Green
            } else {
                $warnings += "ADVERTENCIA: Azure CLI instalado pero NO autenticado (ejecuta: az login)"
            }
        } catch {
            $warnings += "ADVERTENCIA: Azure CLI instalado pero NO autenticado (ejecuta: az login)"
        }
    }
} catch {
    $warnings += "ADVERTENCIA: Azure CLI no encontrado (recomendado para deployment)"
}

# GitHub CLI
try {
    $ghVersion = gh --version 2>$null
    if ($ghVersion) {
        Write-Host "   OK: GitHub CLI instalado" -ForegroundColor Green
        
        try {
            $ghUser = gh api user 2>$null | ConvertFrom-Json
            if ($ghUser) {
                Write-Host "   OK: Autenticado en GitHub: $($ghUser.login)" -ForegroundColor Green
            } else {
                $warnings += "ADVERTENCIA: GitHub CLI instalado pero NO autenticado (ejecuta: gh auth login)"
            }
        } catch {
            $warnings += "ADVERTENCIA: GitHub CLI instalado pero NO autenticado (ejecuta: gh auth login)"
        }
    }
} catch {
    $warnings += "ADVERTENCIA: GitHub CLI no encontrado (opcional pero util)"
}

# 9. GIT STATUS
Write-Host ""
Write-Host "9. VALIDANDO GIT STATUS..." -ForegroundColor Yellow

try {
    $status = git status --porcelain 2>$null
    if ($status) {
        $changedFiles = ($status | Measure-Object).Count
        Write-Host "   ADVERTENCIA: $changedFiles archivos con cambios sin commit" -ForegroundColor Yellow
        if ($Verbose) {
            $status | Select-Object -First 10 | ForEach-Object { Write-Host "      $_" -ForegroundColor Gray }
        }
        $warnings += "ADVERTENCIA: Hay cambios sin commit - considera hacer commit antes de deployment"
    } else {
        Write-Host "   OK: Working directory limpio (no hay cambios sin commit)" -ForegroundColor Green
    }
    
    $branch = git branch --show-current 2>$null
    if ($branch) {
        Write-Host "   INFO: Branch actual: $branch" -ForegroundColor Cyan
        if ($branch -ne "main" -and $branch -ne "master") {
            $warnings += "ADVERTENCIA: No estas en main/master (branch: $branch)"
        }
    }
} catch {
    $warnings += "ADVERTENCIA: No se pudo verificar git status"
}

# 10. REPORTE FINAL
Write-Host ""
Write-Host "====================================================" -ForegroundColor Cyan
Write-Host "REPORTE FINAL" -ForegroundColor Cyan
Write-Host "====================================================" -ForegroundColor Cyan
Write-Host ""

$totalChecks = $checks.Count
$totalWarnings = $warnings.Count
$totalErrors = $errors.Count

Write-Host "OK: Checks pasados:  $totalChecks" -ForegroundColor Green
Write-Host "ADVERTENCIA: Advertencias:    $totalWarnings" -ForegroundColor Yellow
Write-Host "ERROR: Errores:         $totalErrors" -ForegroundColor $(if ($totalErrors -gt 0) { "Red" } else { "Green" })

if ($totalWarnings -gt 0) {
    Write-Host ""
    Write-Host "ADVERTENCIAS:" -ForegroundColor Yellow
    $warnings | ForEach-Object { Write-Host "   $_" -ForegroundColor Yellow }
}

if ($totalErrors -gt 0) {
    Write-Host ""
    Write-Host "ERRORES CRITICOS:" -ForegroundColor Red
    $errors | ForEach-Object { Write-Host "   $_" -ForegroundColor Red }
}

Write-Host ""
Write-Host "====================================================" -ForegroundColor Cyan

if ($totalErrors -eq 0 -and $totalWarnings -eq 0) {
    Write-Host "PERFECTO! TODO LISTO PARA DEPLOYMENT" -ForegroundColor Green
    Write-Host ""
    Write-Host "Proximos pasos:" -ForegroundColor Cyan
    Write-Host "   1. cd infrastructure/azure/scripts" -ForegroundColor Gray
    Write-Host "   2. .\setup-azure-staging-v2.ps1" -ForegroundColor Gray
    Write-Host "   3. .\setup-github-secrets.ps1 -Repository 'ECONEURA-MAX/ECONEURA-OK'" -ForegroundColor Gray
    Write-Host "   4. .\test-deployment.ps1 -Environment staging" -ForegroundColor Gray
    Write-Host ""
    exit 0
} elseif ($totalErrors -eq 0 -and $totalWarnings -gt 0) {
    Write-Host "LISTO PARA DEPLOYMENT (con advertencias menores)" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Las advertencias no bloquean el deployment, pero revisalas." -ForegroundColor Gray
    Write-Host ""
    Write-Host "Proximos pasos:" -ForegroundColor Cyan
    Write-Host "   1. cd infrastructure/azure/scripts" -ForegroundColor Gray
    Write-Host "   2. .\setup-azure-staging-v2.ps1" -ForegroundColor Gray
    Write-Host "   3. .\setup-github-secrets.ps1 -Repository 'ECONEURA-MAX/ECONEURA-OK'" -ForegroundColor Gray
    Write-Host "   4. .\test-deployment.ps1 -Environment staging" -ForegroundColor Gray
    Write-Host ""
    exit 0
} else {
    Write-Host "HAY ERRORES CRITICOS - ARREGLAR ANTES DE DEPLOYMENT" -ForegroundColor Red
    Write-Host ""
    Write-Host "Corrige los errores listados arriba y vuelve a ejecutar:" -ForegroundColor Gray
    Write-Host "   .\infrastructure\azure\scripts\pre-flight-check.ps1" -ForegroundColor Yellow
    Write-Host ""
    exit 1
}
