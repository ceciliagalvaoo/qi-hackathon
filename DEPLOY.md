# Deploy no Render - Simple Split

Este guia explica como fazer o deploy da aplicação Simple Split (Flask + Flutter) no Render.

## 📋 Pré-requisitos

1. Conta no [Render](https://render.com)
2. Repositório no GitHub com o código
3. Flutter instalado localmente (para testes)

## 🚀 Passos para Deploy

### 1. Preparar o Repositório

Certifique-se de que todos os arquivos estão commitados:

```bash
git add .
git commit -m "Preparar para deploy no Render"
git push origin main
```

### 2. Configurar no Render

1. Acesse [Render Dashboard](https://dashboard.render.com)
2. Clique em "New +" e selecione "Web Service"
3. Conecte seu repositório GitHub
4. Selecione o repositório `qi-hackathon`

### 3. Configurações do Serviço

**Configurações básicas:**
- **Name:** `simple-split-app` (ou o nome que preferir)
- **Region:** Oregon (US West)
- **Branch:** `main`
- **Root Directory:** deixar em branco (raiz do projeto)

**Build & Deploy:**
- **Runtime:** Python 3
- **Build Command:**
  ```bash
  # Instalar Flutter
  wget -O flutter.tar.xz https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_3.22.3-stable.tar.xz
  tar -xf flutter.tar.xz
  export PATH="$PATH:$(pwd)/flutter/bin"
  
  # Build do Flutter
  cd simple_split_frontend
  flutter pub get
  flutter build web --release --web-renderer html
  cd ..
  
  # Instalar dependências Python
  cd simple_split_backend
  pip install -r requirements.txt
  ```

- **Start Command:**
  ```bash
  cd simple_split_backend && python run.py
  ```

**Variáveis de Ambiente:**
- `FLASK_ENV` = `production`
- `SECRET_KEY` = (será gerado automaticamente)
- `JWT_SECRET_KEY` = (será gerado automaticamente)
- `PORT` = `10000`

### 4. Deploy

1. Clique em "Create Web Service"
2. Aguarde o build (pode levar alguns minutos)
3. Após o deploy, você receberá uma URL como `https://seu-app.onrender.com`

## 🔧 Configurações Importantes

### Atualizar CORS

Após o deploy, atualize o arquivo `simple_split_backend/app/__init__.py` substituindo `your-app-name.onrender.com` pela URL real do seu app:

```python
allowed_origins = ["http://localhost:8081", "https://sua-url-real.onrender.com"]
```

### Configurar API Base URL no Flutter

No arquivo `simple_split_frontend/lib/services/api_service.dart`, atualize a baseURL para apontar para sua URL do Render:

```dart
static const String baseUrl = 'https://sua-url-real.onrender.com/api';
```

## 🧪 Testando Localmente

Para testar antes do deploy:

### Windows:
```bash
build.bat
```

### Linux/Mac:
```bash
chmod +x build.sh
./build.sh
```

Depois execute:
```bash
cd simple_split_backend
python run.py
```

Acesse `http://localhost:5000` para ver a aplicação.

## 📝 Estrutura do Deploy

```
📦 Render Deploy
├── 🌐 Frontend (Flutter Web)
│   └── Servido pelo Flask em /
├── 🔌 Backend API (Flask)
│   └── Todas as rotas /api/*
└── 🗄️ Database (SQLite)
    └── Arquivo local no Render
```

## ⚠️ Notas Importantes

1. **Banco de Dados:** O SQLite é reinicializado a cada deploy. Para produção, considere usar PostgreSQL do Render.

2. **Arquivos Estáticos:** Os arquivos do Flutter são servidos diretamente pelo Flask.

3. **CORS:** Configurado para permitir acesso da própria URL do Render.

4. **Gratuito:** O plano gratuito do Render tem limitações (sleep após 15 min de inatividade).

## 🔄 Atualizações

Para fazer atualizações:

1. Faça as alterações no código
2. Commit e push para o GitHub
3. O Render fará o redeploy automaticamente

## 🆘 Troubleshooting

- **Build falha:** Verifique os logs no dashboard do Render
- **Flutter não funciona:** Confirme que o build web foi gerado
- **API não responde:** Verifique as variáveis de ambiente
- **CORS errors:** Confirme se a URL está nas `allowed_origins`

## 📞 Suporte

Se encontrar problemas, verifique:
1. Logs do build no Render
2. Logs de runtime no Render
3. Console do navegador para erros de CORS