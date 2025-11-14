# 🔧 TROUBLESHOOTING - AZURE & GITHUB

**Guía de solución de problemas comunes**

---

## 📋 ÍNDICE

1. [Problemas Azure CLI](#problemas-azure-cli)
2. [Problemas Creación Recursos](#problemas-creación-recursos)
3. [Problemas GitHub Secrets](#problemas-github-secrets)
4. [Problemas Workflows](#problemas-workflows)
5. [Problemas Deployment](#problemas-deployment)

---

## 🔵 PROBLEMAS AZURE CLI

### Error: "az: command not found"

**Causa**: Azure CLI no está instalado

**Solución**:
```powershell
winget install Microsoft.AzureCLI
# Reinicia PowerShell después
```

### Error: "Please run 'az login'"

**Causa**: No hay sesión activa

**Solución**:
```powershell
az login
az account set --subscription a0991f95-16e0-4f03-85df-db3d69004d94
```

### Error: "Insufficient privileges"

**Causa**: Tu usuario no tiene permisos suficientes

**Solución**:
```powershell
# Verifica tu rol
az role assignment list --assignee <tu-email>

# Necesitas rol "Owner" o "Contributor"
# Contacta al administrador de la subscription
```

---

## 🏗️ PROBLEMAS CREACIÓN RECURSOS

### Error: "Resource name already exists"

**Causa**: El nombre ya está en uso globalmente

**Solución**:
```powershell
# Agrega un sufijo único
$suffix = Get-Random -Maximum 9999
$appName = "econeura-backend-staging-$suffix"

# O cambia la región
--location northeurope  # en lugar de westeurope
```

### Error: "Quota exceeded"

**Causa**: Has alcanzado el límite de recursos

**Solución**:
```powershell
# Ver cuotas actuales
az vm list-usage --location westeurope -o table

# Opciones:
# 1. Eliminar recursos no usados
# 2. Cambiar a SKUs más pequeños
# 3. Solicitar aumento de cuota
```

### Error: "Location not available"

**Causa**: El servicio no está disponible en esa región

**Solución**:
```powershell
# Ver regiones disponibles para un servicio
az provider show --namespace Microsoft.Web --query "resourceTypes[?resourceType=='sites'].locations"

# Cambiar a una región disponible
--location northeurope
```

### Error: "Cannot create PostgreSQL server"

**Causa**: Nombre ya existe o validación falla

**Solución**:
```powershell
# Verificar disponibilidad del nombre
az postgres flexible-server show --name econeura-db-staging --resource-group rg-econeura-staging

# Si existe, usar nombre diferente
--name econeura-db-staging-v2
```

---

## 🔐 PROBLEMAS GITHUB SECRETS

### Error: "Secret value is invalid"

**Causa**: El valor contiene caracteres no válidos

**Solución**:
- Asegúrate de copiar TODO el JSON (incluye `{}`)
- No agregues espacios adicionales
- Usa el formato exacto mostrado en la guía

### Secret no se actualiza

**Causa**: GitHub cachea secrets

**Solución**:
```bash
# 1. Elimina el secret
# 2. Espera 30 segundos
# 3. Crea uno nuevo con el mismo nombre
```

### Workflow no puede acceder a secret

**Causa**: Permisos del workflow

**Solución**:
```yaml
# En el workflow, verifica:
permissions:
  contents: read
  # Asegúrate que no hay restricciones adicionales
```

---

## ⚙️ PROBLEMAS WORKFLOWS

### Workflow no se ejecuta

**Causa**: Trigger no configurado correctamente

**Solución**:
```yaml
# Verifica que el workflow tenga:
on:
  push:
    branches: [main]
  workflow_dispatch:  # Para ejecutar manualmente
```

### Error: "AZURE_CREDENTIALS not found"

**Causa**: Secret no configurado

**Solución**:
1. Ve a Settings → Secrets → Actions
2. Verifica que `AZURE_CREDENTIALS` existe
3. Re-crea el Service Principal si es necesario

### Error: "App Service not found"

**Causa**: El nombre en el workflow no coincide con Azure

**Solución**:
```yaml
# En azure-backend-deploy.yml, verifica:
env:
  AZURE_WEBAPP_NAME: 'econeura-backend-staging'  # Debe coincidir exactamente
```

### Tests fallan en CI

**Causa**: Dependencias o configuración diferente

**Solución**:
```yaml
# Asegúrate de usar:
env:
  NODE_ENV: test
  USE_MOCK_DB: true  # Para no necesitar DB real
```

---

## 🚀 PROBLEMAS DEPLOYMENT

### Backend deploy falla

**Causa**: Build o configuración incorrecta

**Solución**:
```powershell
# Ver logs de Azure
az webapp log tail --name econeura-backend-staging --resource-group rg-econeura-staging

# O desde portal
# Azure Portal → App Service → Logs → Log stream
```

### Frontend deploy falla

**Causa**: Token incorrecto o build falla

**Solución**:
```powershell
# Regenerar token
az staticwebapp secrets list --name econeura-frontend-staging --resource-group rg-econeura-staging

# Actualizar secret en GitHub
```

### Error: "Connection refused"

**Causa**: Firewall o red

**Solución**:
```powershell
# Verificar que App Service permite tráfico
az webapp show --name econeura-backend-staging --resource-group rg-econeura-staging --query "httpsOnly"

# Agregar tu IP a firewall de PostgreSQL
az postgres flexible-server firewall-rule create \
  --resource-group rg-econeura-staging \
  --name econeura-db-staging \
  --rule-name AllowMyIP \
  --start-ip-address <TU_IP> \
  --end-ip-address <TU_IP>
```

### Health check falla

**Causa**: Aplicación no arranca correctamente

**Solución**:
```powershell
# Ver logs detallados
az webapp log download --name econeura-backend-staging --resource-group rg-econeura-staging

# Verificar App Settings
az webapp config appsettings list --name econeura-backend-staging --resource-group rg-econeura-staging
```

---

## 🗄️ PROBLEMAS DATABASE

### Cannot connect to PostgreSQL

**Causa**: Firewall o credentials

**Solución**:
```powershell
# 1. Verificar firewall
az postgres flexible-server firewall-rule list \
  --resource-group rg-econeura-staging \
  --name econeura-db-staging

# 2. Permitir Azure services
az postgres flexible-server firewall-rule create \
  --resource-group rg-econeura-staging \
  --name econeura-db-staging \
  --rule-name AllowAzureServices \
  --start-ip-address 0.0.0.0 \
  --end-ip-address 0.0.0.0

# 3. Test conexión
psql "host=econeura-db-staging.postgres.database.azure.com port=5432 dbname=econeura_staging user=econeuradmin password=PASSWORD sslmode=require"
```

### Redis connection timeout

**Causa**: Configuración SSL o firewall

**Solución**:
```powershell
# Verificar acceso Redis
az redis show --name econeura-cache-staging --resource-group rg-econeura-staging --query "enableNonSslPort"

# Redis en Azure REQUIERE SSL
REDIS_URL=redis://econeura-cache-staging.redis.cache.windows.net:6380?password=KEY&ssl=true
```

---

## 💰 PROBLEMAS COSTOS

### Costos más altos de lo esperado

**Causa**: SKUs más caros o uso inesperado

**Solución**:
```powershell
# Ver costos actuales
az consumption usage list --start-date 2025-11-01 --end-date 2025-11-14

# Reducir costos:
# 1. Cambiar a SKUs más baratos
az appservice plan update --name econeura-plan-staging --sku F1  # Free tier

# 2. Detener recursos cuando no se usen
az webapp stop --name econeura-backend-staging --resource-group rg-econeura-staging

# 3. Usar auto-scaling solo cuando sea necesario
```

---

## 🔍 DEBUGGING GENERAL

### Ver todos los recursos

```powershell
az resource list --resource-group rg-econeura-staging --output table
```

### Ver logs de creación

```powershell
# Si usaste el script
Get-Content .\azure-setup-*.log | Select-String "ERROR"
```

### Test manual endpoints

```powershell
# Backend health
Invoke-WebRequest -Uri "https://econeura-backend-staging.azurewebsites.net/health"

# Frontend
Invoke-WebRequest -Uri "https://econeura-frontend-staging.azurestaticapps.net"
```

### Limpiar todo y empezar de nuevo

```powershell
# ⚠️ CUIDADO: Esto eliminará TODOS los recursos
az group delete --name rg-econeura-staging --yes --no-wait

# Esperar 5 minutos y recrear
```

---

## 📞 OBTENER MÁS AYUDA

### Azure Support

- Portal: https://portal.azure.com/#blade/Microsoft_Azure_Support/HelpAndSupportBlade
- Docs: https://docs.microsoft.com/azure

### GitHub Support

- Discussions: https://github.com/ECONEURA-MAX/ECONEURA-OK/discussions
- Issues: https://github.com/ECONEURA-MAX/ECONEURA-OK/issues

### Logs importantes

1. **Azure setup log**: `azure-setup-*.log`
2. **GitHub Actions logs**: En la pestaña Actions del repositorio
3. **Azure App Service logs**: Portal Azure → App Service → Logs
4. **Application Insights**: Portal Azure → Application Insights → Logs

---

**Guía de Troubleshooting**  
**Versión**: 1.0  
**Fecha**: 14 Noviembre 2025

