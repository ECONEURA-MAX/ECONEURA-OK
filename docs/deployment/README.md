# 📚 DOCUMENTACIÓN DEPLOYMENT AZURE

**Guías completas para deployment de ECONEURA a Azure**

---

## 🎯 QUICK START

### EMPIEZA AQUÍ 👉 [00-INICIO-AQUI.md](00-INICIO-AQUI.md)

Guía rápida de 3 pasos (60-90 minutos):
1. Verificar requisitos
2. Crear recursos Azure
3. Configurar GitHub secrets

---

## 📖 GUÍAS DISPONIBLES

### 1. [00-INICIO-AQUI.md](00-INICIO-AQUI.md) ⭐ RECOMENDADO
**Quick start de 3 pasos**
- Pre-requisitos
- Comando único de setup
- Configuración secrets
- 60-90 minutos total

### 2. [01-AZURE-PASO-A-PASO.md](01-AZURE-PASO-A-PASO.md)
**Guía completa detallada**
- Opción A: Script automático
- Opción B: Creación manual paso a paso
- Configuración app settings
- Key Vault setup
- 90-120 minutos

### 3. [02-GITHUB-SECRETS.md](02-GITHUB-SECRETS.md)
**Configuración de secrets**
- Azure Credentials (Service Principal)
- Static Web App Token
- JWT Secrets
- Database & Redis URLs
- 10-15 minutos

### 4. [03-TROUBLESHOOTING.md](03-TROUBLESHOOTING.md)
**Solución de problemas**
- Problemas Azure CLI
- Errores de creación recursos
- Problemas workflows
- Debugging general
- Referencia rápida

---

## 🏗️ ARQUITECTURA AZURE

### Recursos que se crearán:

```
rg-econeura-staging (Resource Group)
├── econeura-db-staging (PostgreSQL Flexible Server)
│   └── econeura_staging (Database)
├── econeura-cache-staging (Redis Cache)
├── econeura-plan-staging (App Service Plan)
├── econeura-backend-staging (App Service)
├── econeura-frontend-staging (Static Web App)
├── econeurastorestg (Storage Account)
├── econeura-keyvault-stg (Key Vault)
└── econeura-insights (Application Insights)
```

**Total**: 9 recursos  
**Costo estimado**: €40-50/mes (staging SKUs)

---

## 🔄 FLUJO DE TRABAJO

### Fase 1: Preparación Local
```
✅ Código completo en repositorio
✅ Scripts Azure preparados
✅ Documentación completa
✅ Workflows creados (local, no commiteados)
```

### Fase 2: Azure Setup
```
1. Verificar pre-requisitos
2. Login a Azure
3. Ejecutar setup script
4. Verificar recursos creados
```

### Fase 3: GitHub Configuration
```
1. Crear Service Principal
2. Obtener tokens/secrets
3. Configurar en GitHub
4. Verificar secrets
```

### Fase 4: Workflows Deployment
```
1. Commit workflows
2. Push a GitHub
3. Workflows se ejecutan automáticamente
4. Verificar deployment
```

---

## 📋 CHECKLIST COMPLETO

### Pre-requisitos
- [ ] PowerShell 7+ instalado
- [ ] Azure CLI instalado
- [ ] Node.js 20+ instalado
- [ ] Git configurado
- [ ] Azure subscription activa

### Azure Resources
- [ ] Resource Group creado
- [ ] PostgreSQL servidor + DB
- [ ] Redis Cache
- [ ] App Service Plan
- [ ] App Service (Backend)
- [ ] Static Web App (Frontend)
- [ ] Storage Account
- [ ] Key Vault
- [ ] Application Insights

### GitHub Secrets
- [ ] AZURE_CREDENTIALS
- [ ] AZURE_STATIC_WEB_APPS_API_TOKEN
- [ ] JWT_ACCESS_SECRET
- [ ] JWT_REFRESH_SECRET

### Workflows
- [ ] Workflows actualizados
- [ ] Commiteados a GitHub
- [ ] Pusheados a main
- [ ] Ejecutándose correctamente

### Verification
- [ ] Backend health check OK
- [ ] Frontend accesible
- [ ] Database conectada
- [ ] Redis conectado
- [ ] Logs funcionando
- [ ] CI/CD passing

---

## 🚀 DEPLOYMENT WORKFLOW

### Automatic Deployment

Cuando pusheas a `main`:

1. **CI Workflow** se ejecuta automáticamente
   - Backend tests (54/54)
   - Frontend build
   - Linting

2. **Backend Deploy** (si cambió `/backend`)
   - Build
   - Tests
   - Deploy a Azure App Service
   - Health check

3. **Frontend Deploy** (si cambió `/frontend`)
   - Build
   - Deploy a Static Web App
   - URL preview para PRs

4. **Security Scan** (schedule semanal)
   - npm audit
   - CodeQL analysis
   - Secret scanning
   - License compliance

### Manual Deployment

Desde GitHub Actions:
1. Ve a **Actions**
2. Selecciona workflow
3. Click **Run workflow**
4. Selecciona environment (staging/production)
5. Click **Run**

---

## 💰 COSTOS

### Staging Environment

| Recurso | SKU | Costo/mes |
|---------|-----|-----------|
| PostgreSQL | Standard_B1ms | €12 |
| Redis | Basic C0 | €14 |
| App Service | B1 | €12 |
| Static Web App | Free | €0 |
| Storage | Standard LRS | €1 |
| Key Vault | Standard | €1 |
| App Insights | Basic | €0-5 |
| **Total** | | **€40-50** |

### Production Environment (estimado)

| Recurso | SKU | Costo/mes |
|---------|-----|-----------|
| PostgreSQL | Standard_D2s_v3 | €100 |
| Redis | Standard C1 | €60 |
| App Service | P1V2 | €70 |
| Static Web App | Standard | €9 |
| Storage | Standard LRS | €5 |
| Key Vault | Standard | €1 |
| App Insights | Basic | €10 |
| **Total** | | **€255** |

---

## 🔐 SEGURIDAD

### Implementaciones

- ✅ Service Principal para GitHub Actions
- ✅ Azure Key Vault para secrets
- ✅ Managed Identities para servicios
- ✅ HTTPS obligatorio
- ✅ SSL/TLS en PostgreSQL y Redis
- ✅ Firewall rules configurables
- ✅ Network security groups
- ✅ Application Insights monitoring

### Best Practices

1. Rotar secrets cada 90 días
2. Usar Azure Key Vault para production
3. Habilitar backup automático de DB
4. Configurar alertas de costos
5. Revisar logs de seguridad
6. Mantener Azure CLI actualizado

---

## 📞 SOPORTE

### Documentación

- **Workflows**: Ver `.github/workflows/README.md`
- **Backend**: Ver `backend/README.md` (si existe)
- **Frontend**: Ver `frontend/README.md` (si existe)
- **Infrastructure**: Ver `infrastructure/azure/scripts/`

### Ayuda

1. Revisa [03-TROUBLESHOOTING.md](03-TROUBLESHOOTING.md)
2. Revisa logs generados por scripts
3. Consulta Azure Portal logs
4. Revisa GitHub Actions logs

---

## 🎯 PRÓXIMOS PASOS

### Después de Setup Staging

1. ✅ Test completo de la aplicación
2. ✅ Configurar monitoring alerts
3. ✅ Setup production environment
4. ✅ Configurar custom domains
5. ✅ Setup backup automático
6. ✅ Documentar runbooks

---

**Documentación Deployment**  
**Versión**: 1.0  
**Última actualización**: 14 Noviembre 2025  
**Autor**: ECONEURA Team

---

**🚀 EMPIEZA AHORA**: [00-INICIO-AQUI.md](00-INICIO-AQUI.md)

