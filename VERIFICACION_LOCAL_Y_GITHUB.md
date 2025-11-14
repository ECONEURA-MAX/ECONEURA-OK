# ✅ VERIFICACIÓN LOCAL Y GITHUB - ANTES DE AZURE

**Fecha**: 14 Noviembre 2025  
**Objetivo**: Asegurar que TODO funciona localmente y en GitHub antes de deployment Azure

---

## 🎯 PLAN DE VERIFICACIÓN

### FASE 1: VERIFICACIÓN LOCAL (15-20 min)
1. ✅ Backend: Tests + Server
2. ✅ Frontend: Build + Dev Server
3. ✅ Integration: Backend + Frontend juntos

### FASE 2: GITHUB (10 min)
1. ✅ Commit cambios organizados
2. ✅ Push a GitHub
3. ✅ Verificar workflows CI

### FASE 3: AZURE (60-90 min)
1. ✅ Crear recursos Azure
2. ✅ Configurar secrets
3. ✅ Deploy workflows

---

## 📋 FASE 1: VERIFICACIÓN LOCAL

### 1.1 BACKEND - Tests y Server

```powershell
# Ir al backend
cd C:\Users\Usuario\ECONEURA-OK\backend

# Ejecutar tests (54/54 deben pasar)
npm test

# Si los tests pasan, arrancar server
npm run dev
# Esperado: Server en http://localhost:3001
# Ctrl+C para detener
```

**Checks**:
- [ ] 54/54 tests pasan ✅
- [ ] Server arranca sin errores ✅
- [ ] Health endpoint responde: http://localhost:3001/health ✅

---

### 1.2 FRONTEND - Build y Dev Server

```powershell
# Ir al frontend (nueva terminal)
cd C:\Users\Usuario\ECONEURA-OK\frontend

# Build production (verifica que compila)
npm run build

# Si build OK, arrancar dev server
npm run dev
# Esperado: Server en http://localhost:5173
# Ctrl+C para detener
```

**Checks**:
- [ ] Build completa sin errores ✅
- [ ] Dev server arranca ✅
- [ ] UI carga en navegador ✅

---

### 1.3 INTEGRATION - Backend + Frontend

```powershell
# Terminal 1: Backend
cd C:\Users\Usuario\ECONEURA-OK\backend
npm run dev

# Terminal 2: Frontend
cd C:\Users\Usuario\ECONEURA-OK\frontend
npm run dev

# Abrir navegador: http://localhost:5173
# Verificar que frontend se conecta a backend
```

**Checks**:
- [ ] Frontend carga correctamente ✅
- [ ] Frontend se conecta a backend ✅
- [ ] No hay errores en consola navegador ✅

---

## 📋 FASE 2: GITHUB

### 2.1 COMMIT Cambios

```powershell
cd C:\Users\Usuario\ECONEURA-OK

# Ver cambios
git status

# Agregar todos los archivos organizados
git add .

# Commit con mensaje descriptivo
git commit -m "docs: organizacion completa proyecto - ready para Azure deployment

- Documentacion deployment completa (5 guias)
- Scripts Azure preparados (3 scripts)
- Workflows GitHub listos (5 workflows)
- Indices y estructura profesional
- Pre-flight check funcionando
- Backend y frontend verificados localmente"

# Ver log
git log -1
```

**Checks**:
- [ ] Commit creado exitosamente ✅
- [ ] Mensaje descriptivo ✅

---

### 2.2 PUSH a GitHub

```powershell
# Push a main
git push origin main

# Si hay conflictos:
git pull origin main --rebase
git push origin main
```

**Checks**:
- [ ] Push exitoso ✅
- [ ] Sin conflictos ✅

---

### 2.3 VERIFICAR Workflows en GitHub

1. Ve a: https://github.com/ECONEURA-MAX/ECONEURA-OK/actions

2. Verifica que el workflow **CI** se ejecute automáticamente

3. Espera a que complete (5-10 minutos):
   - Backend tests (54/54)
   - Frontend build

**Checks**:
- [ ] Workflow CI se ejecuta automáticamente ✅
- [ ] Backend tests pasan (54/54) ✅
- [ ] Frontend build completa ✅
- [ ] Workflow marca como exitoso (✓) ✅

---

## 📋 FASE 3: AZURE (Solo después de Fase 1 y 2 exitosas)

### 3.1 Pre-flight Check Final

```powershell
cd C:\Users\Usuario\ECONEURA-OK
.\infrastructure\azure\scripts\pre-flight-check.ps1
```

**Esperado**: 0 errores

---

### 3.2 Crear Recursos Azure

```powershell
cd infrastructure/azure/scripts
.\setup-azure-staging-v2.ps1
```

**Duración**: 60-90 minutos

---

### 3.3 Configurar GitHub Secrets

```powershell
.\setup-github-secrets.ps1 -Repository 'ECONEURA-MAX/ECONEURA-OK'
```

---

### 3.4 Test Deployment

```powershell
.\test-deployment.ps1 -Environment staging
```

---

## 🚨 TROUBLESHOOTING

### Backend Tests Fallan

```powershell
cd backend

# Reinstalar dependencias
rm -r node_modules
npm install

# Ejecutar tests de nuevo
npm test
```

### Frontend Build Falla

```powershell
cd frontend

# Limpiar cache
rm -r node_modules
rm -r dist
npm install

# Build de nuevo
npm run build
```

### Git Push Rechazado

```powershell
# Pull primero
git pull origin main --rebase

# Resolver conflictos si hay
# Luego push
git push origin main
```

---

## ✅ CHECKLIST FINAL

### Local ✅
- [ ] Backend tests: 54/54 pasan
- [ ] Backend server arranca sin errores
- [ ] Frontend build completa sin errores
- [ ] Frontend dev server arranca
- [ ] Integration backend+frontend funciona

### GitHub ✅
- [ ] Cambios commiteados
- [ ] Push exitoso a main
- [ ] Workflow CI ejecuta automáticamente
- [ ] Workflow CI pasa exitosamente

### Azure ✅
- [ ] Pre-flight check: 0 errores
- [ ] Recursos Azure creados
- [ ] GitHub secrets configurados
- [ ] Test deployment exitoso

---

## 🎯 COMANDOS RÁPIDOS - EJECUTAR EN ORDEN

### 1. Verificar Backend
```powershell
cd C:\Users\Usuario\ECONEURA-OK\backend
npm test
```

### 2. Verificar Frontend
```powershell
cd C:\Users\Usuario\ECONEURA-OK\frontend
npm run build
```

### 3. Commit y Push
```powershell
cd C:\Users\Usuario\ECONEURA-OK
git add .
git commit -m "docs: organizacion completa - ready para Azure"
git push origin main
```

### 4. Verificar CI en GitHub
Abrir: https://github.com/ECONEURA-MAX/ECONEURA-OK/actions

### 5. Crear Azure (solo si todo lo anterior OK)
```powershell
cd infrastructure/azure/scripts
.\setup-azure-staging-v2.ps1
```

---

**EMPECEMOS POR EL PASO 1: VERIFICAR BACKEND** ✅

