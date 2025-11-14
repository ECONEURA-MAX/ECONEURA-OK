# 📚 ÍNDICE MAESTRO - ECONEURA

**Mapa completo del proyecto organizado y funcional**

---

## 🎯 INICIO RÁPIDO

### Para Desarrolladores
1. 📖 Lee el [README.md](README.md) principal
2. 🔧 Instala dependencias (ver sección Setup)
3. ▶️ Ejecuta local (ver comandos abajo)

### Para Deployment
1. 🚀 Lee [DEPLOYMENT.md](DEPLOYMENT.md)
2. 📋 Sigue [docs/deployment/00-INICIO-AQUI.md](docs/deployment/00-INICIO-AQUI.md)
3. ✅ Verifica con scripts de `infrastructure/azure/scripts/`

---

## 📂 ESTRUCTURA DEL PROYECTO

```
ECONEURA-OK/
│
├── 📄 Documentación Principal
│   ├── README.md                    # Overview completo del proyecto
│   ├── DEPLOYMENT.md               # Guía maestra de deployment
│   ├── INDEX.md                    # 👈 ESTE ARCHIVO
│   ├── CHANGELOG.md                # Historial de cambios
│   ├── CONTRIBUTING.md             # Guía para contribuir
│   ├── SECURITY.md                 # Política de seguridad
│   └── LICENSE                     # MIT License
│
├── 📚 docs/ - DOCUMENTACIÓN DETALLADA
│   ├── deployment/                 # 🚀 DEPLOYMENT AZURE
│   │   ├── 00-INICIO-AQUI.md      # ⭐ START HERE (60-90 min)
│   │   ├── 01-AZURE-PASO-A-PASO.md # Guía completa
│   │   ├── 02-GITHUB-SECRETS.md   # Configurar secrets
│   │   ├── 03-TROUBLESHOOTING.md  # Solución problemas
│   │   └── README.md               # Índice deployment
│   │
│   ├── api/                        # 🔌 API DOCUMENTATION
│   │   └── README.md
│   │
│   ├── compliance/                 # ⚖️ LEGAL & COMPLIANCE
│   │   ├── GDPR/
│   │   │   └── DPA.md
│   │   └── AI_ACT/
│   │       └── TRANSPARENCY.md
│   │
│   ├── evidence/                   # 🏆 EVIDENCE & METRICS
│   │   └── README.md
│   │
│   ├── finops/                     # 💰 FINOPS
│   │   └── FINOPS.md
│   │
│   ├── ops/                        # 🔧 OPERATIONS
│   │   └── SLO_SLA.md
│   │
│   ├── product/                    # 📦 PRODUCT DOCS
│   │   └── README.md
│   │
│   ├── PRICING.md                  # 💵 Pricing model
│   └── STAGING.md                  # 🧪 Staging environment
│
├── 🔙 backend/ - NODE.JS BACKEND
│   ├── server.js                   # Main entry point
│   ├── package.json                # Dependencies
│   ├── swagger.json                # API documentation
│   ├── Dockerfile                  # Container setup
│   │
│   ├── api/                        # API endpoints
│   │   ├── agents.js
│   │   ├── auth/
│   │   ├── health.js
│   │   ├── integration/
│   │   ├── invoke/
│   │   ├── library.js
│   │   ├── metrics.js
│   │   ├── proposals.js
│   │   └── webhooks.js
│   │
│   ├── config/                     # Configuration
│   │   ├── auth.js
│   │   ├── database.js
│   │   ├── redis.js
│   │   ├── envValidation.js
│   │   ├── chatgpt-agents.json
│   │   ├── n8n-agents.json
│   │   └── neura-agents-map.json
│   │
│   ├── routes/                     # Express routes
│   │   ├── agent.js
│   │   ├── ai-gateway.js
│   │   ├── auth.js
│   │   ├── chat.js
│   │   ├── integration.js
│   │   ├── invoke.js
│   │   ├── neura-agents.js
│   │   └── neura-chat-enhanced.js
│   │
│   ├── services/                   # Business logic
│   │   ├── azureBlob.js
│   │   ├── functionRegistry.js
│   │   ├── generatorsBridge.js
│   │   ├── jwtService.js
│   │   ├── keyVaultService.js
│   │   ├── logger.js
│   │   ├── makeService.js
│   │   ├── neuraAgentExecutor.js
│   │   ├── neuraAnalysisService.js
│   │   ├── openaiService.js
│   │   ├── pdfIngest.js
│   │   ├── resilientAIGateway.js
│   │   └── tokenStore.js
│   │
│   ├── middleware/                 # Express middleware
│   │   ├── auth.js
│   │   ├── cacheHeaders.js
│   │   ├── rateLimiter.js
│   │   ├── requestId.js
│   │   ├── securityHeaders.js
│   │   └── validation.js
│   │
│   ├── prompts/                    # 11 NEURA AI prompts
│   │   ├── index.js
│   │   ├── neura-ceo.js
│   │   ├── neura-ia.js
│   │   ├── neura-cto.js
│   │   ├── neura-cfo.js
│   │   ├── neura-chro.js
│   │   ├── neura-cmo.js
│   │   ├── neura-coo.js
│   │   ├── neura-cso.js
│   │   ├── neura-cdo.js
│   │   ├── neura-ciso.js
│   │   └── neura-cino.js
│   │
│   ├── functions/                  # NEURA callable functions
│   │   ├── agendarReunion.js
│   │   ├── consultarDatos.js
│   │   ├── ejecutarWebhook.js
│   │   ├── enviarAlerta.js
│   │   ├── generarReporte.js
│   │   └── listarAgentesDisponibles.js
│   │
│   ├── tests/                      # Backend tests (54/54 ✅)
│   │   ├── auth-middleware.test.js
│   │   ├── health.test.js
│   │   ├── jwt.test.js
│   │   ├── retry.test.js
│   │   ├── setup.js
│   │   └── validation.test.js
│   │
│   ├── utils/                      # Utilities
│   │   ├── errorHandler.js
│   │   └── retry.js
│   │
│   ├── SECURITY_WARNING.md         # Security notes
│   └── VARIABLES_REQUERIDAS.md     # Required env vars
│
├── 🎨 frontend/ - REACT FRONTEND
│   ├── src/
│   │   ├── main.tsx                # Entry point
│   │   ├── App.tsx                 # App wrapper
│   │   ├── EconeuraCockpit.tsx    # Main component (2738 lines)
│   │   │
│   │   ├── components/             # UI Components (37 files)
│   │   ├── hooks/                  # Custom hooks (12 files)
│   │   ├── contexts/               # React contexts
│   │   ├── services/               # API services
│   │   ├── utils/                  # Utilities (8 files)
│   │   ├── types/                  # TypeScript types
│   │   ├── data/                   # Static data
│   │   │   └── departments.ts      # 11 NEURA config
│   │   └── test/                   # Test setup
│   │
│   ├── tests/
│   │   ├── e2e/                    # Playwright E2E
│   │   │   ├── chat.spec.ts
│   │   │   ├── login.spec.ts
│   │   │   └── neuras.spec.ts
│   │   └── __tests__/              # Unit tests (21 files)
│   │
│   ├── public/                     # Static assets
│   ├── package.json                # Dependencies
│   ├── vite.config.ts              # Vite config
│   ├── tsconfig.json               # TypeScript config
│   ├── tailwind.config.js          # Tailwind CSS
│   └── playwright.config.ts        # Playwright config
│
├── 🏗️ infrastructure/ - INFRASTRUCTURE AS CODE
│   └── azure/
│       └── scripts/
│           ├── setup-azure-staging-v2.ps1      # 🚀 Setup automático
│           ├── setup-github-secrets.ps1         # Configurar secrets
│           ├── test-deployment.ps1              # Test deployment
│           ├── pre-flight-check.ps1             # Pre-flight check
│           └── cleanup-resources.ps1            # Limpiar recursos
│
├── ⚙️ .github/ - CI/CD WORKFLOWS
│   └── workflows/
│       ├── ci.yml                              # CI simple
│       ├── complete-ci-cd.yml                  # CI/CD completo
│       ├── azure-backend-deploy.yml            # Deploy backend
│       ├── azure-frontend-deploy.yml           # Deploy frontend
│       ├── security-scan.yml                   # Security scanning
│       └── README.md                           # Workflows docs
│
├── 📜 scripts/ - UTILITY SCRIPTS
│   ├── create-snapshot.ps1         # Crear snapshot
│   ├── get-appsettings.ps1         # Get Azure settings
│   ├── health-check.ps1            # Health check
│   ├── set-appsettings.ps1         # Set Azure settings
│   └── smoke-test.ps1              # Smoke test
│
├── ⚖️ legal/ - LEGAL DOCUMENTS
│   ├── PRIVACY_POLICY.md           # Privacy policy
│   ├── SLA.md                      # SLA document
│   └── TERMS_OF_SERVICE.md         # Terms of service
│
└── 🗄️ database/
    └── schema.sql                  # PostgreSQL schema
```

---

## 🚀 COMANDOS RÁPIDOS

### Setup Local

```bash
# Backend
cd backend
npm install
npm test                            # 54/54 tests ✅
npm run dev

# Frontend
cd frontend
npm install
npm test                            # Unit tests
npm run build
npm run dev
```

### Azure Deployment

```powershell
# Pre-flight check
cd infrastructure/azure/scripts
.\pre-flight-check.ps1

# Setup completo
.\setup-azure-staging-v2.ps1

# Configurar secrets
.\setup-github-secrets.ps1

# Test deployment
.\test-deployment.ps1
```

### Workflows

```bash
# Ver status
git push origin main                # Triggers CI/CD

# Manual deployment
# GitHub → Actions → Select workflow → Run workflow
```

---

## 📊 MÉTRICAS DEL PROYECTO

### Backend
- **Líneas de código**: ~15,000
- **Tests**: 54/54 (100% ✅)
- **Endpoints API**: 15+
- **Middlewares**: 6
- **Services**: 13
- **NEURA Agents**: 11

### Frontend
- **Líneas de código**: ~35,000
- **Components**: 37
- **Custom Hooks**: 12
- **E2E Tests**: 3 suites
- **Unit Tests**: 21 archivos

### Infrastructure
- **Azure Resources**: 9
- **PowerShell Scripts**: 5
- **GitHub Workflows**: 5
- **Documentation**: 20+ archivos

---

## 🔑 VARIABLES DE ENTORNO

### Backend (.env)

```env
NODE_ENV=development
PORT=3001

# Database
POSTGRES_HOST=localhost
POSTGRES_PORT=5432
POSTGRES_USER=postgres
POSTGRES_PASSWORD=your_password
POSTGRES_DB=econeura

# Redis
REDIS_HOST=localhost
REDIS_PORT=6379

# JWT
JWT_ACCESS_SECRET=your-64-char-secret
JWT_REFRESH_SECRET=your-64-char-secret

# OpenAI
OPENAI_API_KEY=sk-...

# Azure (opcional local)
AZURE_STORAGE_CONNECTION_STRING=...
AZURE_KEY_VAULT_NAME=...
```

Ver: `backend/VARIABLES_REQUERIDAS.md`

### Frontend (.env)

```env
VITE_API_URL=http://localhost:3001
VITE_ENABLE_ANALYTICS=false
VITE_SENTRY_DSN=
```

---

## 🧪 TESTING

### Backend Tests

```bash
cd backend
npm test                    # All tests
npm test -- --coverage      # With coverage
npm test -- auth            # Specific suite
```

### Frontend Tests

```bash
cd frontend
npm test                    # Unit tests (Vitest)
npm run test:e2e            # E2E tests (Playwright)
npm run test:coverage       # With coverage
```

---

## 🔐 SEGURIDAD

### Archivos Importantes
- [SECURITY.md](SECURITY.md) - Política de seguridad
- [backend/SECURITY_WARNING.md](backend/SECURITY_WARNING.md) - Advertencias
- [docs/compliance/GDPR/DPA.md](docs/compliance/GDPR/DPA.md) - GDPR

### Best Practices
- ✅ Nunca commitear secrets
- ✅ Usar Azure Key Vault en production
- ✅ Rotar secrets cada 90 días
- ✅ Revisar logs de seguridad
- ✅ Mantener dependencias actualizadas

---

## 📚 DOCUMENTACIÓN ADICIONAL

### Por Tema

| Tema | Documento |
|------|-----------|
| **Deployment** | [DEPLOYMENT.md](DEPLOYMENT.md) |
| **API** | [docs/api/README.md](docs/api/README.md) |
| **Compliance** | [docs/compliance/](docs/compliance/) |
| **FinOps** | [docs/finops/FINOPS.md](docs/finops/FINOPS.md) |
| **Operations** | [docs/ops/SLO_SLA.md](docs/ops/SLO_SLA.md) |
| **Pricing** | [docs/PRICING.md](docs/PRICING.md) |
| **Workflows** | [.github/workflows/README.md](.github/workflows/README.md) |

---

## 🎯 PRÓXIMOS PASOS

### Como Desarrollador
1. ✅ Clone el repo
2. ✅ Instala dependencias
3. ✅ Setup local environment
4. ✅ Lee [CONTRIBUTING.md](CONTRIBUTING.md)
5. ✅ Ejecuta tests
6. ✅ Empieza a contribuir

### Para Deployment
1. ✅ Lee [DEPLOYMENT.md](DEPLOYMENT.md)
2. ✅ Sigue [docs/deployment/00-INICIO-AQUI.md](docs/deployment/00-INICIO-AQUI.md)
3. ✅ Ejecuta pre-flight check
4. ✅ Ejecuta setup Azure
5. ✅ Configura GitHub secrets
6. ✅ Deploy workflows

---

## 📞 CONTACTO & SOPORTE

### Recursos
- **Documentación**: Este repositorio
- **Issues**: GitHub Issues
- **Discussions**: GitHub Discussions

### Contributors
- Ver [CONTRIBUTING.md](CONTRIBUTING.md)
- Ver [CHANGELOG.md](CHANGELOG.md)

---

**ÍNDICE MAESTRO**  
**Versión**: 1.0  
**Última actualización**: 14 Noviembre 2025  
**Proyecto**: ECONEURA - AI Agents SaaS Platform

---

**🚀 START HERE**: [README.md](README.md) o [DEPLOYMENT.md](DEPLOYMENT.md)

