# 🔐 CONFIGURAR GITHUB SECRETS

**Pre-requisito**: Recursos Azure creados  
**Duración**: 10-15 minutos  
**URL GitHub**: https://github.com/ECONEURA-MAX/ECONEURA-OK/settings/secrets/actions

---

## 📋 SECRETS NECESARIOS

### Mínimos Requeridos (4)

| Secret Name | Descripción | Dónde obtenerlo |
|-------------|-------------|-----------------|
| `AZURE_CREDENTIALS` | Service Principal JSON | Paso 1 |
| `AZURE_STATIC_WEB_APPS_API_TOKEN` | Token Static Web App | Paso 2 |
| `JWT_ACCESS_SECRET` | JWT secret (64 chars) | Paso 3 |
| `JWT_REFRESH_SECRET` | JWT secret (64 chars) | Paso 3 |

### Opcionales Recomendados (3)

| Secret Name | Descripción |
|-------------|-------------|
| `DATABASE_URL` | PostgreSQL connection string |
| `REDIS_URL` | Redis connection string |
| `OPENAI_API_KEY` | OpenAI API key para NEURA agents |

---

## 🔑 PASO 1: AZURE CREDENTIALS

### 1.1 Crear Service Principal

```powershell
az ad sp create-for-rbac `
  --name "econeura-github-actions" `
  --role contributor `
  --scopes /subscriptions/a0991f95-16e0-4f03-85df-db3d69004d94/resourceGroups/rg-econeura-staging `
  --sdk-auth
```

### 1.2 Copiar JSON Completo

El comando mostrará algo como:

```json
{
  "clientId": "12345678-1234-1234-1234-123456789012",
  "clientSecret": "tu-client-secret-aqui",
  "subscriptionId": "a0991f95-16e0-4f03-85df-db3d69004d94",
  "tenantId": "87654321-4321-4321-4321-210987654321",
  "activeDirectoryEndpointUrl": "https://login.microsoftonline.com",
  "resourceManagerEndpointUrl": "https://management.azure.com/",
  "activeDirectoryGraphResourceId": "https://graph.windows.net/",
  "sqlManagementEndpointUrl": "https://management.core.windows.net:8443/",
  "galleryEndpointUrl": "https://gallery.azure.com/",
  "managementEndpointUrl": "https://management.core.windows.net/"
}
```

**COPIAR TODO EL JSON**

### 1.3 Agregar a GitHub

1. Ve a: https://github.com/ECONEURA-MAX/ECONEURA-OK/settings/secrets/actions
2. Click **New repository secret**
3. Name: `AZURE_CREDENTIALS`
4. Value: **PEGAR TODO EL JSON**
5. Click **Add secret**

---

## 🌐 PASO 2: STATIC WEB APP TOKEN

### 2.1 Obtener Token

```powershell
az staticwebapp secrets list `
  --name econeura-frontend-staging `
  --resource-group rg-econeura-staging `
  --query properties.apiKey -o tsv
```

**COPIAR EL TOKEN** (será una cadena larga)

### 2.2 Agregar a GitHub

1. Click **New repository secret**
2. Name: `AZURE_STATIC_WEB_APPS_API_TOKEN`
3. Value: **PEGAR EL TOKEN**
4. Click **Add secret**

---

## 🔒 PASO 3: JWT SECRETS

### 3.1 Generar JWT Access Secret

```powershell
$jwtAccess = -join ((48..57) + (65..90) + (97..122) | Get-Random -Count 64 | ForEach-Object {[char]$_})
Write-Host "JWT_ACCESS_SECRET:" -ForegroundColor Green
Write-Host $jwtAccess -ForegroundColor Yellow
```

**COPIAR EL STRING** generado

### 3.2 Agregar JWT Access a GitHub

1. Click **New repository secret**
2. Name: `JWT_ACCESS_SECRET`
3. Value: **PEGAR EL STRING**
4. Click **Add secret**

### 3.3 Generar JWT Refresh Secret

```powershell
$jwtRefresh = -join ((48..57) + (65..90) + (97..122) | Get-Random -Count 64 | ForEach-Object {[char]$_})
Write-Host "JWT_REFRESH_SECRET:" -ForegroundColor Green
Write-Host $jwtRefresh -ForegroundColor Yellow
```

**COPIAR EL STRING** generado

### 3.4 Agregar JWT Refresh a GitHub

1. Click **New repository secret**
2. Name: `JWT_REFRESH_SECRET`
3. Value: **PEGAR EL STRING**
4. Click **Add secret**

---

## ✅ VERIFICACIÓN

### Verificar Secrets en GitHub

Ve a: https://github.com/ECONEURA-MAX/ECONEURA-OK/settings/secrets/actions

Deberías ver:

```
✅ AZURE_CREDENTIALS
✅ AZURE_STATIC_WEB_APPS_API_TOKEN
✅ JWT_ACCESS_SECRET
✅ JWT_REFRESH_SECRET
```

### Test Secret Access

Los workflows de GitHub Actions podrán acceder a estos secrets así:

```yaml
env:
  JWT_SECRET: ${{ secrets.JWT_ACCESS_SECRET }}
```

---

## 🔐 SECRETS OPCIONALES

### DATABASE_URL (Opcional)

Si quieres ejecutar tests de integración en GitHub Actions:

```powershell
$dbHost = "econeura-db-staging.postgres.database.azure.com"
$dbUser = "econeuradmin"
$dbPassword = "TU_PASSWORD"
$dbName = "econeura_staging"
$dbUrl = "postgresql://${dbUser}:${dbPassword}@${dbHost}:5432/${dbName}?sslmode=require"

Write-Host $dbUrl
```

Agregar como secret `DATABASE_URL`

### REDIS_URL (Opcional)

```powershell
$redisKey = az redis list-keys `
  --name econeura-cache-staging `
  --resource-group rg-econeura-staging `
  --query primaryKey -o tsv

$redisUrl = "redis://econeura-cache-staging.redis.cache.windows.net:6380?password=${redisKey}&ssl=true"

Write-Host $redisUrl
```

Agregar como secret `REDIS_URL`

### OPENAI_API_KEY (Opcional)

Si tienes una API key de OpenAI para los NEURA agents:

```
sk-...
```

Agregar como secret `OPENAI_API_KEY`

---

## 🛡️ SEGURIDAD

### ✅ Buenas Prácticas

1. **NUNCA** commitees secrets en el código
2. **NUNCA** compartas secrets en mensajes/emails
3. **ROTA** secrets cada 90 días
4. **USA** Azure Key Vault para production
5. **REVISA** access logs periódicamente

### ⚠️ Si un Secret se Expone

1. **Inmediatamente** elimina el secret de GitHub
2. **Rota** el secret en Azure
3. **Genera** un nuevo secret
4. **Actualiza** el secret en GitHub
5. **Revisa** logs de acceso

### Rotar Service Principal

```powershell
# 1. Eliminar el anterior
az ad sp delete --id <APP_ID>

# 2. Crear uno nuevo
az ad sp create-for-rbac --name "econeura-github-actions-v2" ...

# 3. Actualizar secret en GitHub
```

---

## 📝 SIGUIENTE PASO

Una vez configurados todos los secrets:

1. ✅ Verifica que los 4 secrets mínimos estén configurados
2. ✅ Ve a `00-INICIO-AQUI.md` Paso 3 final
3. ✅ O continúa con subir workflows

---

## 🆘 TROUBLESHOOTING

### Error: "Service principal not found"

```powershell
# Verifica que tengas permisos
az role assignment list --assignee <tu-email>
```

### Error: "Static web app not found"

```powershell
# Verifica que el nombre sea correcto
az staticwebapp list --resource-group rg-econeura-staging --query "[].name"
```

### Secret demasiado largo

GitHub secrets tienen límite de **65,536 caracteres**. Si tu secret es más largo:
1. Comprime el JSON
2. O usa Azure Key Vault

---

**Guía de Secrets**  
**Versión**: 1.0  
**Fecha**: 14 Noviembre 2025

