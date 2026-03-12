# ⚡ Quick Start - CorretorON

Comece em 5 minutos! 🚀

## 📥 Opção 1: Deploy Local (Teste)

### 1. Extrair ZIP

```bash
unzip corretoron-complete.zip
cd corretoron-deploy
```

### 2. Configurar

```bash
cp .env.example .env
# Edite .env com suas credenciais
```

### 3. Iniciar

```bash
chmod +x scripts/setup.sh
./scripts/setup.sh
```

### 4. Acessar

- **Chatwoot**: http://localhost:3000
- **Evolution API**: http://localhost:8080
- **n8n**: http://localhost:5678

---

## 🚀 Opção 2: Deploy no Railway (Produção)

### 1. Criar repositório GitHub

```bash
# Criar novo repositório em https://github.com/new
# Nome: corretoron

# Clonar
git clone https://github.com/seu-usuario/corretoron.git
cd corretoron

# Copiar arquivos
cp -r /caminho/para/corretoron-deploy/* .

# Fazer commit
git add .
git commit -m "Initial CorretorON setup"
git push origin main
```

### 2. Deploy no Railway

1. Acesse https://railway.app
2. Clique em **New Project**
3. Selecione **Deploy from GitHub**
4. Escolha o repositório `corretoron`
5. Railway faz deploy automaticamente! 🎉

### 3. Configurar variáveis

No painel do Railway, adicione:

```
POSTGRES_PASSWORD=corretoron_secure_2024
SECRET_KEY_BASE=gere-uma-chave-segura
EVOLUTION_API_KEY=gere-uma-chave
N8N_PASSWORD=escolha-uma-senha
SMTP_USER=seu-email@gmail.com
SMTP_PASSWORD=sua-senha-app-gmail
```

### 4. Acessar

Após 5-10 minutos:

- **Chatwoot**: https://corretoron-xxx.railway.app
- **Evolution API**: https://corretoron-evolution-xxx.railway.app
- **n8n**: https://corretoron-n8n-xxx.railway.app

---

## 🔧 Configuração Inicial

### Chatwoot

1. Acesse http://localhost:3000 (ou URL Railway)
2. Crie conta admin
3. Vá em **Settings → Integrations**
4. Adicione Evolution API

### Evolution API

1. Acesse http://localhost:8080
2. Clique em **Generate QR Code**
3. Escaneie com seu WhatsApp
4. Pronto! ✅

### n8n

1. Acesse http://localhost:5678
2. Login: admin / (senha do .env)
3. Importe workflows de `workflows/`
4. Ative os workflows

---

## 📚 Documentação Completa

- [README.md](README.md) - Visão geral
- [docs/SETUP.md](docs/SETUP.md) - Setup detalhado
- [docs/TROUBLESHOOTING.md](docs/TROUBLESHOOTING.md) - Solução de problemas
- [docs/API.md](docs/API.md) - Referência de API

---

## 🆘 Problemas?

### Chatwoot não inicia

```bash
docker-compose logs chatwoot
docker-compose restart postgres
```

### Evolution API sem QR Code

```bash
docker-compose logs evolution-api
docker-compose restart evolution-api
```

### Porta já em uso

```bash
lsof -i :3000
kill -9 <PID>
```

---

## ✅ Checklist

- [ ] Extrair ZIP
- [ ] Configurar .env
- [ ] Iniciar serviços
- [ ] Acessar Chatwoot
- [ ] Conectar WhatsApp
- [ ] Importar workflows n8n
- [ ] Testar follow-up automático
- [ ] Gerar relatório PDF

---

**Pronto!** Seu CorretorON está funcionando! 🎉

Dúvidas? Veja a [documentação completa](README.md)
