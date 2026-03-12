# CorretorON - WhatsApp CRM para Corretores de Imóveis 🏠

Sistema completo de **WhatsApp + CRM** para gerenciar leads imobiliários com **automações inteligentes**, **relatórios PDF**, e **reativação automática de leads**.

## 🎯 Visão Geral

**CorretorON** é uma plataforma SaaS que funciona como um "WhatsApp turbinado com CRM invisível". Permite que corretores de imóveis:

- 💬 Gerenciar conversas WhatsApp em uma interface profissional
- 📊 Classificar leads automaticamente (Primeiro contato, Retornar, Enviando docs, etc)
- 🔄 Reativar leads inativos com 3 tentativas automáticas às 17:03
- 📄 Gerar relatórios PDF a cada 15 dias
- 🤖 Automatizar follow-ups com n8n
- 📧 Enviar documentos por email automaticamente
- 🌙 Interface dark mode profissional
- 📱 100% responsivo (desktop, tablet, mobile)

## 🏗️ Stack Tecnológico

| Componente | Descrição | Porta |
|-----------|-----------|-------|
| **Chatwoot** | CRM e central de conversas | 3000 |
| **Evolution API** | Integração WhatsApp com QR Code | 8080 |
| **n8n** | Automações e workflows | 5678 |
| **PostgreSQL** | Banco de dados | 5432 |
| **Redis** | Cache e sessions | 6379 |

## 📋 Requisitos

- Docker e Docker Compose
- 4GB RAM mínimo
- Conexão com internet (para WhatsApp)
- Conta Gmail (para envio de emails)

## 🚀 Instalação Local (5 minutos)

### 1️⃣ Clonar o repositório

```bash
git clone https://github.com/seu-usuario/corretoron.git
cd corretoron
```

### 2️⃣ Configurar variáveis de ambiente

```bash
cp .env.example .env
nano .env  # Editar com suas credenciais
```

**Variáveis importantes:**
- `POSTGRES_PASSWORD` - Senha do PostgreSQL
- `SECRET_KEY_BASE` - Chave secreta (gere com: `openssl rand -base64 32`)
- `EVOLUTION_API_KEY` - Chave da Evolution API
- `N8N_PASSWORD` - Senha do n8n
- `SMTP_USER` - Email Gmail
- `SMTP_PASSWORD` - Senha de app do Gmail

### 3️⃣ Executar setup

```bash
chmod +x scripts/setup.sh
./scripts/setup.sh
```

Ou manualmente:

```bash
docker-compose up -d
```

### 4️⃣ Acessar os sistemas

Após 2-3 minutos, acesse:

- **Chatwoot (CRM)**: http://localhost:3000
- **Evolution API**: http://localhost:8080
- **n8n (Automações)**: http://localhost:5678

## ⚙️ Configuração Inicial

### Chatwoot Setup

1. Acesse http://localhost:3000
2. Clique em "Create New Account"
3. Preencha dados da sua conta
4. Vá em **Settings → Integrations**
5. Adicione Evolution API como channel WhatsApp

### Evolution API Setup

1. Acesse http://localhost:8080
2. Clique em "Generate QR Code"
3. Abra seu WhatsApp no telefone
4. Vá em **Configurações → Dispositivos conectados**
5. Clique em "Conectar um dispositivo"
6. Escaneie o QR Code com a câmera
7. Conversas serão sincronizadas automaticamente ✅

### n8n Workflows

1. Acesse http://localhost:5678
2. Login: `admin` / (senha do `.env`)
3. Clique em **Import**
4. Importe os arquivos:
   - `workflows/followup-automation.json`
   - `workflows/report-generator.json`
5. Ative os workflows

## 🚢 Deploy no Railway (5 minutos)

### Passo 1: Preparar repositório GitHub

```bash
git init
git add .
git commit -m "Initial CorretorON setup"
git remote add origin https://github.com/seu-usuario/corretoron.git
git push -u origin main
```

### Passo 2: Deploy no Railway

1. Acesse https://railway.app
2. Clique em **New Project**
3. Selecione **Deploy from GitHub**
4. Conecte sua conta GitHub
5. Selecione o repositório `corretoron`
6. Railway detectará `railway.toml` automaticamente
7. Clique em **Deploy**

### Passo 3: Configurar variáveis

No painel do Railway:

1. Vá em **Variables**
2. Adicione todas as variáveis do `.env.example`
3. Clique em **Deploy**

### Passo 4: Acessar sistema

Após 5-10 minutos, você terá:

- **Chatwoot**: `https://corretoron-xxx.railway.app`
- **Evolution API**: `https://corretoron-evolution-xxx.railway.app`
- **n8n**: `https://corretoron-n8n-xxx.railway.app`

## 📊 Funcionalidades

### ✅ WhatsApp Integration

- Conectar via QR Code
- Sincronizar conversas existentes
- Receber mensagens em tempo real
- Enviar mensagens direto do CRM
- Suporte a mídia (fotos, vídeos, documentos)

### ✅ CRM de Leads

- Classificação rápida com botões
- Salvar automaticamente no banco
- Histórico completo de conversas
- Anotações e tags personalizadas
- Priorização (Hot/Warm/Cold)

### ✅ Automações

- Follow-up automático (17:03 diário)
- Tentativas de reativação (3 dias)
- Marcação como inativo após 3 tentativas
- Reativação a cada 15 dias
- Workflows customizáveis no n8n

### ✅ Relatórios

- PDF com leads inativos
- Envio automático via WhatsApp (19998403311)
- Geração a cada 15 dias
- Histórico de conversas
- Envio por email (raamonsza@gmail.com)

### ✅ Documentos

- Receber fotos e PDFs
- Salvar no perfil do cliente
- Enviar automaticamente para email
- Registrar data e hora
- Armazenamento seguro

## 📁 Estrutura de Pastas

```
corretoron/
├── docker-compose.yml          # Orquestração de containers
├── railway.toml                # Configuração Railway
├── Dockerfile                  # Build para Railway
├── .env.example                # Variáveis de ambiente
├── README.md                   # Este arquivo
├── workflows/                  # Workflows n8n
│   ├── followup-automation.json
│   └── report-generator.json
├── scripts/                    # Scripts de setup
│   ├── setup.sh
│   └── init-db.sql
└── docs/                       # Documentação
    ├── SETUP.md
    ├── TROUBLESHOOTING.md
    └── API.md
```

## 🔧 Troubleshooting

### Chatwoot não conecta ao banco

```bash
docker-compose logs postgres
docker-compose exec postgres psql -U corretoron -d corretoron_chatwoot
```

### Evolution API sem QR Code

```bash
docker-compose logs evolution-api
docker-compose restart evolution-api
```

### n8n workflows não executam

```bash
docker-compose logs n8n
docker-compose exec n8n npm list
```

### Portas já em uso

```bash
# Encontrar processo usando porta
lsof -i :3000

# Matar processo
kill -9 <PID>
```

### Erro de conexão Redis

```bash
docker-compose restart redis
docker-compose logs redis
```

## 📚 Documentação

- [Chatwoot Docs](https://docs.chatwoot.com)
- [Evolution API Docs](https://evolution-api.com)
- [n8n Docs](https://docs.n8n.io)
- [Railway Docs](https://docs.railway.app)

## 🔐 Segurança

- Todas as senhas devem ser alteradas em produção
- Use HTTPS em produção
- Configure SSL/TLS no Railway
- Ative autenticação em todos os serviços
- Faça backups regulares do banco de dados

## 📞 Suporte

- **Email**: suporte@corretoron.com
- **WhatsApp**: 19998403311
- **Issues**: https://github.com/seu-usuario/corretoron/issues

## 📄 Licença

MIT

## 🎉 Próximos Passos

1. ✅ Deploy no Railway
2. ✅ Conectar WhatsApp via QR Code
3. ✅ Importar workflows n8n
4. ✅ Configurar email para relatórios
5. ✅ Testar follow-ups automáticos
6. ✅ Customizar mensagens de follow-up
7. ✅ Adicionar mais usuários (SaaS)
8. ✅ Implementar planos de preço

---

**Desenvolvido com ❤️ para corretores de imóveis**

Versão: 1.0.0 | Última atualização: Março 2026
