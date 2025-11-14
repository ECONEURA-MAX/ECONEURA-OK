# 🚀 GitHub Workflows - ECONEURA

## Workflows Disponibles

### 1. **ci.yml** - CI Básico ✅
**Trigger**: Push y PR a main  
**Función**: Tests backend + Build frontend  
**Requiere secrets**: ❌ No (usa Mock DB)

### 2. **complete-ci-cd.yml** - Pipeline Completo ✅
**Trigger**: Push, PR, manual  
**Función**: 
- Lint & format check
- Tests backend (Node 18.x y 20.x)
- Tests frontend con coverage
- Build frontend
- E2E tests (Playwright)
- Integration tests (PostgreSQL + Redis)
- Deployment readiness check

**Requiere secrets**: ❌ No para tests (opcional AZURE_CREDENTIALS para deploy check)

### 3. **azure-backend-deploy.yml** - Deploy Backend a Azure ✅
**Trigger**: Manual (workflow_dispatch) o push a main (solo si cambia /backend)  
**Función**: 
- Build backend
- Tests
- Deploy a Azure App Service
- Health check post-deployment

**Requiere secrets**: 
- ✅ `AZURE_CREDENTIALS` (staging)
- ✅ `AZURE_CREDENTIALS_PROD` (production)
- ✅ `JWT_ACCESS_SECRET`
- ✅ `JWT_REFRESH_SECRET`

### 4. **azure-frontend-deploy.yml** - Deploy Frontend a Azure ✅
**Trigger**: Manual, push a main, PR (solo si cambia /frontend)  
**Función**: 
- Build frontend
- Deploy a Azure Static Web Apps
- Preview deployments para PRs

**Requiere secrets**:
- ✅ `AZURE_STATIC_WEB_APPS_API_TOKEN` (staging)
- ✅ `AZURE_STATIC_WEB_APPS_API_TOKEN_PROD` (production)
- ✅ `VITE_API_URL` (opcional)
- ✅ `VITE_SENTRY_DSN` (opcional)

### 5. **security-scan.yml** - Security Scanning ✅
**Trigger**: Push, PR, schedule (Lunes 2 AM), manual  
**Función**:
- npm audit (backend + frontend)
- CodeQL security analysis
- Secret scanning (TruffleHog)
- License compliance check
- Docker image security scan (Trivy)

**Requiere secrets**: ❌ No (usa tokens automáticos de GitHub)

---

## 📋 GitHub Secrets a Configurar

### Para Backend Deploy

```bash
# Azure credentials para staging
AZURE_CREDENTIALS
{
  "clientId": "xxx",
  "clientSecret": "xxx",
  "subscriptionId": "a0991f95-16e0-4f03-85df-db3d69004d94",
  "tenantId": "xxx"
}

# Azure credentials para production
AZURE_CREDENTIALS_PROD
{
  "clientId": "xxx",
  "clientSecret": "xxx",
  "subscriptionId": "a0991f95-16e0-4f03-85df-db3d69004d94",
  "tenantId": "xxx"
}

# JWT secrets
JWT_ACCESS_SECRET=<tu-secret-64-chars>
JWT_REFRESH_SECRET=<tu-secret-64-chars>
```

### Para Frontend Deploy

```bash
# Token de Azure Static Web Apps (staging)
AZURE_STATIC_WEB_APPS_API_TOKEN=<token-from-azure>

# Token de Azure Static Web Apps (production)
AZURE_STATIC_WEB_APPS_API_TOKEN_PROD=<token-from-azure>

# API URL (opcional)
VITE_API_URL=https://api.econeura.com

# Sentry DSN (opcional)
VITE_SENTRY_DSN=<your-sentry-dsn>
```

---

## 🔧 Cómo Configurar Secrets en GitHub

1. Ve a tu repositorio: https://github.com/ECONEURA-MAX/ECONEURA-OK
2. Click en **Settings** → **Secrets and variables** → **Actions**
3. Click en **New repository secret**
4. Agrega cada secret con su valor

---

## 🎯 Cómo Obtener AZURE_CREDENTIALS

### Opción 1: Usando Azure CLI (RECOMENDADO)

```bash
# 1. Login a Azure
az login

# 2. Crear Service Principal
az ad sp create-for-rbac \
  --name "econeura-github-actions" \
  --role contributor \
  --scopes /subscriptions/a0991f95-16e0-4f03-85df-db3d69004d94 \
  --sdk-auth

# 3. Copiar el JSON output completo a AZURE_CREDENTIALS
```

### Opción 2: Usando el Script PowerShell

```powershell
# En PowerShell (ya tienes el script)
.\infrastructure\azure\scripts\setup-github-secrets.ps1
```

---

## 🎯 Cómo Obtener AZURE_STATIC_WEB_APPS_API_TOKEN

### Desde Azure Portal:

1. Ve a tu Static Web App en Azure Portal
2. Click en **Manage deployment tokens**
3. Copia el token
4. Agrégalo como secret `AZURE_STATIC_WEB_APPS_API_TOKEN`

### Desde Azure CLI:

```bash
az staticwebapp secrets list \
  --name econeura-frontend-staging \
  --resource-group econeura-resources \
  --query properties.apiKey -o tsv
```

---

## 🚀 Uso de los Workflows

### Deploy Manual a Staging

1. Ve a **Actions** en GitHub
2. Selecciona **Deploy Backend to Azure** o **Deploy Frontend to Azure**
3. Click en **Run workflow**
4. Selecciona **staging**
5. Click en **Run workflow**

### Deploy Manual a Production

1. Ve a **Actions** en GitHub
2. Selecciona el workflow de deploy
3. Click en **Run workflow**
4. Selecciona **production**
5. Click en **Run workflow**

### Deploy Automático

- **Backend**: Se despliega automáticamente a staging cuando hay push a `main` que modifica `/backend`
- **Frontend**: Se despliega automáticamente a staging cuando hay push a `main` que modifica `/frontend`

---

## 📊 Monitoring

### Ver Status de Workflows

1. Ve a **Actions** en tu repositorio
2. Verás todos los workflows ejecutándose o completados
3. Click en cualquiera para ver detalles

### Badges en README

Ya están configurados en el README.md:

```markdown
[![CI](https://github.com/ECONEURA-MAX/ECONEURA-OK/actions/workflows/ci.yml/badge.svg)](https://github.com/ECONEURA-MAX/ECONEURA-OK/actions/workflows/ci.yml)
```

---

## 🔒 Security Best Practices

1. ✅ **Nunca** commitees secrets en el código
2. ✅ Usa **Azure Key Vault** para secrets en Azure
3. ✅ Rota **AZURE_CREDENTIALS** cada 90 días
4. ✅ Usa **environments** de GitHub para approvals en production
5. ✅ Revisa **security scan results** semanalmente

---

## 🐛 Troubleshooting

### Workflow falla con "AZURE_CREDENTIALS not found"
**Solución**: Configura el secret en GitHub Settings → Secrets

### Workflow falla en tests
**Solución**: Verifica que los tests pasen localmente primero

### Deploy falla con "App Service not found"
**Solución**: Actualiza `AZURE_WEBAPP_NAME` en el workflow con el nombre correcto de tu App Service

### Frontend deploy falla
**Solución**: Verifica que `AZURE_STATIC_WEB_APPS_API_TOKEN` esté configurado correctamente

---

## 📚 Documentación Adicional

- [GitHub Actions Docs](https://docs.github.com/en/actions)
- [Azure Web Apps Deploy Action](https://github.com/Azure/webapps-deploy)
- [Azure Static Web Apps Deploy Action](https://github.com/Azure/static-web-apps-deploy)
- [CodeQL Action](https://github.com/github/codeql-action)

---

**Última actualización**: 14 Noviembre 2025  
**Workflows totales**: 5  
**Estado**: ✅ LISTOS PARA USAR

