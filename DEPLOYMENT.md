# 🚀 DEPLOYMENT GUIDE - ECONEURA

**Guía maestra para deployment a Azure**

---

## 🎯 INICIO RÁPIDO

### 1. Lee la guía de inicio

📖 **[docs/deployment/00-INICIO-AQUI.md](docs/deployment/00-INICIO-AQUI.md)**

Quick start de 3 pasos (60-90 minutos):
- Verificar requisitos
- Crear recursos Azure  
- Configurar GitHub secrets

---

## 📚 DOCUMENTACIÓN COMPLETA

Toda la documentación está en: **[docs/deployment/](docs/deployment/)**

### Guías Disponibles:

| Guía | Descripción | Duración |
|------|-------------|----------|
| [00-INICIO-AQUI.md](docs/deployment/00-INICIO-AQUI.md) | ⭐ Quick start 3 pasos | 60-90 min |
| [01-AZURE-PASO-A-PASO.md](docs/deployment/01-AZURE-PASO-A-PASO.md) | Guía completa detallada | 90-120 min |
| [02-GITHUB-SECRETS.md](docs/deployment/02-GITHUB-SECRETS.md) | Configurar secrets | 10-15 min |
| [03-TROUBLESHOOTING.md](docs/deployment/03-TROUBLESHOOTING.md) | Solución problemas | Referencia |
| [README.md](docs/deployment/README.md) | Índice documentación | - |

---

## 🏗️ ARQUITECTURA

### Azure Resources (9 recursos)

```
rg-econeura-staging/
├── PostgreSQL Flexible Server
├── Redis Cache
├── App Service Plan
├── App Service (Backend)
├── Static Web App (Frontend)
├── Storage Account
├── Key Vault
└── Application Insights
```

**Costo**: ~€40-50/mes (staging)

---

## ⚙️ SCRIPTS DISPONIBLES

### Azure Setup

```powershell
# Setup completo automático
.\infrastructure\azure\scripts\setup-azure-staging-v2.ps1

# Con parámetros
.\infrastructure\azure\scripts\setup-azure-staging-v2.ps1 `
  -ResourceGroup "mi-resource-group" `
  -Location "northeurope" `
  -SkipConfirmation
```

### GitHub Secrets Setup

```powershell
# Configurar secrets automáticamente
.\infrastructure\azure\scripts\setup-github-secrets.ps1
```

### Tests & Health Checks

```powershell
# Test deployment
.\infrastructure\azure\scripts\test-deployment.ps1

# Pre-flight check
.\infrastructure\azure\scripts\pre-flight-check.ps1
```

---

## 🔄 WORKFLOWS

### GitHub Actions Workflows

Ubicación: `.github/workflows/`

| Workflow | Trigger | Función |
|----------|---------|---------|
| **ci.yml** | Push, PR | Tests backend + build frontend |
| **complete-ci-cd.yml** | Push, PR | Pipeline completo (E2E, integration) |
| **azure-backend-deploy.yml** | Manual, Push | Deploy backend a Azure |
| **azure-frontend-deploy.yml** | Manual, Push | Deploy frontend a Azure |
| **security-scan.yml** | Schedule, Manual | Security scanning |

**Documentación**: [.github/workflows/README.md](.github/workflows/README.md)

---

## 📋 CHECKLIST

### Antes de Empezar
- [ ] PowerShell 7+ instalado
- [ ] Azure CLI instalado
- [ ] Azure subscription activa
- [ ] Permisos Contributor/Owner

### Deployment
- [ ] Recursos Azure creados
- [ ] GitHub secrets configurados
- [ ] Workflows commiteados
- [ ] Health checks passing

---

## 🆘 AYUDA

### Problemas?

1. ✅ Revisa [docs/deployment/03-TROUBLESHOOTING.md](docs/deployment/03-TROUBLESHOOTING.md)
2. ✅ Revisa logs generados por scripts
3. ✅ Consulta [.github/workflows/README.md](.github/workflows/README.md)

---

## 🎯 FLUJO DE TRABAJO

```mermaid
graph TD
    A[Código Local] --> B[Crear Azure Resources]
    B --> C[Configurar GitHub Secrets]
    C --> D[Commit Workflows]
    D --> E[Push a GitHub]
    E --> F[CI/CD se ejecuta]
    F --> G[Deploy Automático]
```

---

## 📞 MÁS INFORMACIÓN

- **Workflows**: `.github/workflows/README.md`
- **Azure Scripts**: `infrastructure/azure/scripts/`
- **Deployment Docs**: `docs/deployment/`
- **Main README**: `README.md`

---

**¿LISTO PARA EMPEZAR?** 🚀  
Abre: **[docs/deployment/00-INICIO-AQUI.md](docs/deployment/00-INICIO-AQUI.md)**

