# 🚀 INICIO AQUÍ - DEPLOYMENT AZURE

**Última actualización**: 14 Noviembre 2025  
**Tiempo estimado**: 60-90 minutos  
**Prerequisitos**: Azure CLI, PowerShell 7, Subscription activa

---

## ⚡ QUICK START - 3 PASOS

### PASO 1: VERIFICAR REQUISITOS (5 min)

Abre **PowerShell 7** como Administrador:

```powershell
# Verificar versión PowerShell
$PSVersionTable.PSVersion

# Verificar Azure CLI
az --version

# Login a Azure
az login

# Verificar subscription correcta
az account show
```

✅ **Si todo OK, continúa al Paso 2**

❌ **Si falta algo**:
- PowerShell 7: `winget install Microsoft.PowerShell`
- Azure CLI: `winget install Microsoft.AzureCLI`

---

### PASO 2: CREAR RECURSOS AZURE (60-80 min)

```powershell
cd C:\Users\Usuario\ECONEURA-OK

# Ejecutar script automático
.\infrastructure\azure\scripts\setup-azure-staging-v2.ps1
```

**El script creará TODO automáticamente**:
- ✅ Resource Group
- ✅ PostgreSQL Flexible Server
- ✅ Redis Cache
- ✅ App Service Plan
- ✅ App Service (Backend)
- ✅ Static Web App (Frontend)
- ✅ Storage Account
- ✅ Key Vault
- ✅ Application Insights

**Durante la ejecución**:
1. Pedirá confirmación (presiona `Y`)
2. Mostrará progreso en tiempo real
3. Guardará log en archivo
4. Si falla algo, hará rollback automático

---

### PASO 3: CONFIGURAR GITHUB SECRETS (10 min)

#### 3.1: Obtener Azure Credentials

```powershell
az ad sp create-for-rbac `
  --name "econeura-github-actions" `
  --role contributor `
  --scopes /subscriptions/a0991f95-16e0-4f03-85df-db3d69004d94/resourceGroups/rg-econeura-staging `
  --sdk-auth
```

**COPIAR TODO EL JSON** que aparece.

#### 3.2: Obtener Static Web App Token

```powershell
az staticwebapp secrets list `
  --name econeura-frontend-staging `
  --resource-group rg-econeura-staging `
  --query properties.apiKey -o tsv
```

**COPIAR EL TOKEN** que aparece.

#### 3.3: Generar JWT Secrets

```powershell
# JWT Access Secret (64 caracteres)
-join ((48..57) + (65..90) + (97..122) | Get-Random -Count 64 | ForEach-Object {[char]$_})

# JWT Refresh Secret (64 caracteres)
-join ((48..57) + (65..90) + (97..122) | Get-Random -Count 64 | ForEach-Object {[char]$_})
```

**COPIAR AMBOS** que aparecen.

#### 3.4: Configurar en GitHub

Ve a: https://github.com/ECONEURA-MAX/ECONEURA-OK/settings/secrets/actions

Click en **New repository secret** y agrega:

| Name | Value |
|------|-------|
| `AZURE_CREDENTIALS` | JSON del paso 3.1 |
| `AZURE_STATIC_WEB_APPS_API_TOKEN` | Token del paso 3.2 |
| `JWT_ACCESS_SECRET` | Primer secret del paso 3.3 |
| `JWT_REFRESH_SECRET` | Segundo secret del paso 3.3 |

---

## ✅ VERIFICACIÓN

### Verificar Recursos en Azure

```powershell
az resource list --resource-group rg-econeura-staging --output table
```

Deberías ver **9 recursos** mínimo.

### Verificar Secrets en GitHub

Ve a: https://github.com/ECONEURA-MAX/ECONEURA-OK/settings/secrets/actions

Deberías ver **4 secrets** mínimo.

---

## 🚀 SIGUIENTE PASO: SUBIR WORKFLOWS

Una vez completado TODO lo anterior:

```powershell
cd C:\Users\Usuario\ECONEURA-OK

# Commit workflows
git add .github/workflows/
git commit -m "feat: workflows Azure con recursos reales configurados"
git push origin main
```

---

## 📚 DOCUMENTACIÓN ADICIONAL

Si necesitas más detalles, consulta:

- **Guía completa**: `docs/deployment/01-AZURE-PASO-A-PASO.md`
- **Troubleshooting**: `docs/deployment/03-TROUBLESHOOTING.md`
- **Workflows**: `.github/workflows/README.md`

---

## 🆘 NECESITAS AYUDA?

1. Revisa `docs/deployment/03-TROUBLESHOOTING.md`
2. Revisa los logs generados por el script
3. Verifica la documentación de workflows

---

**¡EMPECEMOS! Ejecuta el Paso 1 ahora** 🚀

