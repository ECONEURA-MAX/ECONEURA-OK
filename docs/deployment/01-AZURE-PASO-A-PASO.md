# 🏗️ CREAR AZURE - GUÍA COMPLETA PASO A PASO

**Subscription ID**: a0991f95-16e0-4f03-85df-db3d69004d94  
**Orden**: Azure → Secrets → Workflows  
**Duración**: 90-120 minutos

---

## 📋 ÍNDICE

1. [Pre-requisitos](#pre-requisitos)
2. [Opción A: Script Automático](#opción-a-script-automático)
3. [Opción B: Creación Manual](#opción-b-creación-manual)
4. [Obtener Información para Secrets](#obtener-información-para-secrets)
5. [Configurar App Settings](#configurar-app-settings)
6. [Verificación Final](#verificación-final)

---

## 🎯 PRE-REQUISITOS

### Software Necesario

```powershell
# 1. PowerShell 7+
$PSVersionTable.PSVersion

# 2. Azure CLI 2.x+
az --version

# 3. Node.js 20.x+
node --version
npm --version
```

### Login a Azure

```powershell
# Login
az login

# Establecer subscription
az account set --subscription a0991f95-16e0-4f03-85df-db3d69004d94

# Verificar
az account show
```

---

## 🤖 OPCIÓN A: SCRIPT AUTOMÁTICO (RECOMENDADO)

### Ejecutar Setup

```powershell
cd C:\Users\Usuario\ECONEURA-OK
.\infrastructure\azure\scripts\setup-azure-staging-v2.ps1
```

### Lo que hace el script:

1. ✅ Valida pre-requisitos
2. ✅ Crea Resource Group
3. ✅ Crea PostgreSQL Flexible Server
4. ✅ Crea base de datos
5. ✅ Crea Redis Cache
6. ✅ Crea App Service Plan
7. ✅ Crea App Service (Backend)
8. ✅ Crea Static Web App (Frontend)
9. ✅ Crea Storage Account
10. ✅ Crea Key Vault
11. ✅ Crea Application Insights
12. ✅ Configura conexiones
13. ✅ Hace health checks
14. ✅ Guarda información en JSON

### Parámetros del Script

```powershell
# Con parámetros personalizados
.\infrastructure\azure\scripts\setup-azure-staging-v2.ps1 `
  -SubscriptionId "a0991f95-16e0-4f03-85df-db3d69004d94" `
  -ResourceGroup "rg-econeura-staging" `
  -Location "westeurope" `
  -SkipConfirmation
```

### Durante la Ejecución

- Mostrará barras de progreso
- Guardará logs en archivo
- Si falla, hará rollback automático
- Puedes reejecutarlo sin problema

---

## 🔧 OPCIÓN B: CREACIÓN MANUAL

### 1. Resource Group

```powershell
az group create `
  --name rg-econeura-staging `
  --location westeurope
```

### 2. PostgreSQL Flexible Server

```powershell
# Generar password seguro
$dbPassword = -join ((48..57) + (65..90) + (97..122) | Get-Random -Count 32 | ForEach-Object {[char]$_})
Write-Host "Database Password: $dbPassword" -ForegroundColor Green

# Crear servidor
az postgres flexible-server create `
  --name econeura-db-staging `
  --resource-group rg-econeura-staging `
  --location westeurope `
  --admin-user econeuradmin `
  --admin-password $dbPassword `
  --sku-name Standard_B1ms `
  --tier Burstable `
  --storage-size 32 `
  --version 16 `
  --public-access 0.0.0.0

# Crear base de datos
az postgres flexible-server db create `
  --resource-group rg-econeura-staging `
  --server-name econeura-db-staging `
  --database-name econeura_staging
```

**IMPORTANTE**: Guarda `$dbPassword` en lugar seguro.

### 3. Redis Cache

```powershell
az redis create `
  --name econeura-cache-staging `
  --resource-group rg-econeura-staging `
  --location westeurope `
  --sku Basic `
  --vm-size c0
```

### 4. App Service Plan

```powershell
az appservice plan create `
  --name econeura-plan-staging `
  --resource-group rg-econeura-staging `
  --location westeurope `
  --sku B1 `
  --is-linux
```

### 5. App Service (Backend)

```powershell
az webapp create `
  --name econeura-backend-staging `
  --resource-group rg-econeura-staging `
  --plan econeura-plan-staging `
  --runtime "NODE:20-lts"

# Configurar deployment desde GitHub
az webapp deployment source config `
  --name econeura-backend-staging `
  --resource-group rg-econeura-staging `
  --repo-url https://github.com/ECONEURA-MAX/ECONEURA-OK.git `
  --branch main `
  --manual-integration
```

### 6. Static Web App (Frontend)

```powershell
az staticwebapp create `
  --name econeura-frontend-staging `
  --resource-group rg-econeura-staging `
  --location westeurope `
  --sku Free `
  --source https://github.com/ECONEURA-MAX/ECONEURA-OK
```

### 7. Storage Account

```powershell
# Nombre único (sin guiones, máx 24 chars)
$storageName = "econeurastorestg"

az storage account create `
  --name $storageName `
  --resource-group rg-econeura-staging `
  --location westeurope `
  --sku Standard_LRS `
  --kind StorageV2
```

### 8. Key Vault

```powershell
az keyvault create `
  --name econeura-keyvault-stg `
  --resource-group rg-econeura-staging `
  --location westeurope `
  --sku standard
```

### 9. Application Insights

```powershell
az monitor app-insights component create `
  --app econeura-insights `
  --location westeurope `
  --resource-group rg-econeura-staging `
  --application-type web
```

---

## 🔐 OBTENER INFORMACIÓN PARA SECRETS

### 1. Azure Credentials (Service Principal)

```powershell
az ad sp create-for-rbac `
  --name "econeura-github-actions" `
  --role contributor `
  --scopes /subscriptions/a0991f95-16e0-4f03-85df-db3d69004d94/resourceGroups/rg-econeura-staging `
  --sdk-auth
```

**Output**:
```json
{
  "clientId": "...",
  "clientSecret": "...",
  "subscriptionId": "a0991f95-16e0-4f03-85df-db3d69004d94",
  "tenantId": "...",
  "activeDirectoryEndpointUrl": "...",
  "resourceManagerEndpointUrl": "...",
  "activeDirectoryGraphResourceId": "...",
  "sqlManagementEndpointUrl": "...",
  "galleryEndpointUrl": "...",
  "managementEndpointUrl": "..."
}
```

**GUARDAR TODO EL JSON** → Secret `AZURE_CREDENTIALS`

### 2. Static Web App Token

```powershell
az staticwebapp secrets list `
  --name econeura-frontend-staging `
  --resource-group rg-econeura-staging `
  --query properties.apiKey -o tsv
```

**GUARDAR EL TOKEN** → Secret `AZURE_STATIC_WEB_APPS_API_TOKEN`

### 3. Database Connection String

```powershell
$dbHost = "econeura-db-staging.postgres.database.azure.com"
$dbUser = "econeuradmin"
$dbPassword = "TU_PASSWORD_DEL_PASO_2"
$dbName = "econeura_staging"

$connectionString = "postgresql://${dbUser}:${dbPassword}@${dbHost}:5432/${dbName}?sslmode=require"
Write-Host $connectionString
```

**GUARDAR** → Secret `DATABASE_URL`

### 4. Redis Connection String

```powershell
# Obtener key
$redisKey = az redis list-keys `
  --name econeura-cache-staging `
  --resource-group rg-econeura-staging `
  --query primaryKey -o tsv

$redisUrl = "redis://econeura-cache-staging.redis.cache.windows.net:6380?password=${redisKey}&ssl=true"
Write-Host $redisUrl
```

**GUARDAR** → Secret `REDIS_URL`

### 5. JWT Secrets

```powershell
# Access Secret
$jwtAccess = -join ((48..57) + (65..90) + (97..122) | Get-Random -Count 64 | ForEach-Object {[char]$_})
Write-Host "JWT_ACCESS_SECRET: $jwtAccess"

# Refresh Secret
$jwtRefresh = -join ((48..57) + (65..90) + (97..122) | Get-Random -Count 64 | ForEach-Object {[char]$_})
Write-Host "JWT_REFRESH_SECRET: $jwtRefresh"
```

**GUARDAR AMBOS** → Secrets `JWT_ACCESS_SECRET` y `JWT_REFRESH_SECRET`

---

## ⚙️ CONFIGURAR APP SETTINGS

### Guardar Secrets en Key Vault

```powershell
# Database URL
az keyvault secret set `
  --vault-name econeura-keyvault-stg `
  --name DATABASE-URL `
  --value $connectionString

# Redis URL
az keyvault secret set `
  --vault-name econeura-keyvault-stg `
  --name REDIS-URL `
  --value $redisUrl

# JWT Access
az keyvault secret set `
  --vault-name econeura-keyvault-stg `
  --name JWT-ACCESS-SECRET `
  --value $jwtAccess

# JWT Refresh
az keyvault secret set `
  --vault-name econeura-keyvault-stg `
  --name JWT-REFRESH-SECRET `
  --value $jwtRefresh
```

### Configurar Backend App Settings

```powershell
az webapp config appsettings set `
  --name econeura-backend-staging `
  --resource-group rg-econeura-staging `
  --settings `
    NODE_ENV=production `
    WEBSITE_NODE_DEFAULT_VERSION="20-lts" `
    DATABASE_URL="@Microsoft.KeyVault(SecretUri=https://econeura-keyvault-stg.vault.azure.net/secrets/DATABASE-URL/)" `
    REDIS_URL="@Microsoft.KeyVault(SecretUri=https://econeura-keyvault-stg.vault.azure.net/secrets/REDIS-URL/)" `
    JWT_ACCESS_SECRET="@Microsoft.KeyVault(SecretUri=https://econeura-keyvault-stg.vault.azure.net/secrets/JWT-ACCESS-SECRET/)" `
    JWT_REFRESH_SECRET="@Microsoft.KeyVault(SecretUri=https://econeura-keyvault-stg.vault.azure.net/secrets/JWT-REFRESH-SECRET/)"
```

---

## ✅ VERIFICACIÓN FINAL

### 1. Listar Recursos

```powershell
az resource list `
  --resource-group rg-econeura-staging `
  --output table
```

Deberías ver **9 recursos** mínimo.

### 2. Test Health Endpoints

```powershell
# Backend
Invoke-WebRequest -Uri "https://econeura-backend-staging.azurewebsites.net/health"

# Frontend
Invoke-WebRequest -Uri "https://econeura-frontend-staging.azurestaticapps.net"
```

### 3. Verificar Key Vault

```powershell
az keyvault secret list `
  --vault-name econeura-keyvault-stg `
  --query "[].name" -o table
```

Deberías ver 4 secrets mínimo.

---

## 💰 COSTOS ESTIMADOS

| Recurso | SKU | Costo/mes (EUR) |
|---------|-----|-----------------|
| PostgreSQL Flexible | Standard_B1ms | ~€12 |
| Redis Cache | Basic C0 | ~€14 |
| App Service | B1 | ~€12 |
| Static Web App | Free | €0 |
| Storage | Standard LRS | ~€1 |
| Key Vault | Standard | ~€1 |
| Application Insights | Basic | €0-5 |
| **TOTAL** | | **~€40-50/mes** |

---

## 📝 SIGUIENTE PASO

Una vez completado:

1. ✅ Configura GitHub Secrets (ver `00-INICIO-AQUI.md`)
2. ✅ Sube los workflows
3. ✅ Verifica deployment automático

---

**Guía completa**  
**Versión**: 1.0  
**Fecha**: 14 Noviembre 2025

