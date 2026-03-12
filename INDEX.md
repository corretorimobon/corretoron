# 📑 Índice do Projeto CorretorON

Guia de navegação completo do repositório.

## 🚀 Começar Aqui

1. **[QUICK_START.md](QUICK_START.md)** ⭐ - Comece em 5 minutos!
2. **[README.md](README.md)** - Visão geral do projeto

## 📚 Documentação

### Configuração
- **[docs/SETUP.md](docs/SETUP.md)** - Setup detalhado passo a passo
- **[docs/TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md)** - Solução de problemas

### Desenvolvimento
- **[docs/API.md](docs/API.md)** - Referência completa de API
- **[CONTRIBUTING.md](CONTRIBUTING.md)** - Como contribuir

## 🐳 Arquivos de Configuração

### Docker
- **[docker-compose.yml](docker-compose.yml)** - Orquestração de containers
  - PostgreSQL (banco de dados)
  - Redis (cache)
  - Chatwoot (CRM)
  - Evolution API (WhatsApp)
  - n8n (automações)

- **[Dockerfile](Dockerfile)** - Build para Railway
- **[railway.toml](railway.toml)** - Configuração Railway

### Ambiente
- **[.env.example](.env.example)** - Variáveis de exemplo (COPIAR E EDITAR)
- **[.env](.env)** - Variáveis locais (NÃO COMMITAR)
- **[.gitignore](.gitignore)** - Arquivos ignorados pelo Git

## 🔧 Scripts

### Automação
- **[scripts/setup.sh](scripts/setup.sh)** - Script de setup automático
- **[scripts/init-db.sql](scripts/init-db.sql)** - Inicialização do banco de dados

## 🤖 Workflows n8n

### Automações
- **[workflows/followup-automation.json](workflows/followup-automation.json)**
  - Follow-up automático às 17:03 diário
  - 3 tentativas de reativação
  - Marcação como inativo após tentativas

- **[workflows/report-generator.json](workflows/report-generator.json)**
  - Geração de PDF a cada 15 dias
  - Envio via WhatsApp
  - Envio por email

## 📋 Arquivos de Projeto

- **[LICENSE](LICENSE)** - Licença MIT
- **[.gitignore](.gitignore)** - Configuração Git

## 🗂️ Estrutura de Diretórios

```
corretoron/
├── 📄 Documentação
│   ├── README.md                    # Visão geral
│   ├── QUICK_START.md              # Início rápido
│   ├── INDEX.md                    # Este arquivo
│   ├── CONTRIBUTING.md             # Contribuições
│   └── LICENSE                     # Licença MIT
│
├── 🐳 Docker & Deployment
│   ├── docker-compose.yml          # Orquestração
│   ├── Dockerfile                  # Build
│   ├── railway.toml                # Railway config
│   ├── .env.example                # Variáveis exemplo
│   └── .env                        # Variáveis locais
│
├── 📚 Documentação Detalhada
│   └── docs/
│       ├── SETUP.md                # Setup detalhado
│       ├── TROUBLESHOOTING.md      # Solução de problemas
│       └── API.md                  # Referência de API
│
├── 🔧 Scripts
│   └── scripts/
│       ├── setup.sh                # Setup automático
│       └── init-db.sql             # Inicialização BD
│
├── 🤖 Workflows
│   └── workflows/
│       ├── followup-automation.json # Follow-up automático
│       └── report-generator.json    # Gerador de relatórios
│
├── ⚙️ Configuração
│   ├── config/                     # Configurações adicionais
│   └── nginx/                      # Configuração nginx
│
└── 🔐 Git
    └── .gitignore                  # Arquivos ignorados
```

## 🎯 Fluxo de Trabalho

### 1️⃣ Instalação Local
```
QUICK_START.md → scripts/setup.sh → docker-compose.yml
```

### 2️⃣ Configuração
```
.env.example → .env → docs/SETUP.md
```

### 3️⃣ Integração WhatsApp
```
Evolution API → Chatwoot → workflows/
```

### 4️⃣ Deploy
```
railway.toml → GitHub → Railway
```

## 🔍 Busca Rápida

### Preciso de...

**Setup local?**
→ [QUICK_START.md](QUICK_START.md)

**Fazer deploy?**
→ [README.md](README.md) seção "Deploy no Railway"

**Integrar com API?**
→ [docs/API.md](docs/API.md)

**Resolver problema?**
→ [docs/TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md)

**Contribuir?**
→ [CONTRIBUTING.md](CONTRIBUTING.md)

**Configurar WhatsApp?**
→ [docs/SETUP.md](docs/SETUP.md) seção "Evolution API Setup"

**Configurar automações?**
→ [docs/SETUP.md](docs/SETUP.md) seção "n8n Workflows"

## 📞 Suporte

- **Documentação**: Veja os arquivos `.md` acima
- **Issues**: GitHub Issues
- **Email**: suporte@corretoron.com
- **WhatsApp**: 19998403311

## 🎓 Aprender Mais

### Tecnologias
- [Chatwoot Docs](https://docs.chatwoot.com)
- [Evolution API Docs](https://evolution-api.com)
- [n8n Docs](https://docs.n8n.io)
- [Docker Docs](https://docs.docker.com)
- [Railway Docs](https://docs.railway.app)

### Comunidades
- [Chatwoot Community](https://community.chatwoot.com)
- [n8n Community](https://community.n8n.io)
- [Docker Community](https://www.docker.com/community)

---

**Versão**: 1.0.0 | **Última atualização**: Março 2026

**Dica**: Use Ctrl+F para buscar palavras-chave neste índice! 🔍
