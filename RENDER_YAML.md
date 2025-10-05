# Render.yaml - Configuração Automática

Este projeto inclui um arquivo `render.yaml` que configura automaticamente o deployment no Render.

## 🎯 Como usar o render.yaml

### Opção 1: Deploy Automático via render.yaml

1. **Fork/Clone este repositório**
2. **Conecte no Render:**
   - Vá em https://dashboard.render.com
   - Clique em "New +" → "Blueprint"
   - Conecte seu repositório GitHub
   - Selecione este repositório

3. **O Render detectará automaticamente o render.yaml** e configurará:
   - Build commands (Flutter + Python)
   - Start command (Flask server)  
   - Variáveis de ambiente
   - Plano gratuito

### Opção 2: Deploy Manual

Se preferir configurar manualmente, siga as instruções no `DEPLOY.md`.

## 📋 O que o render.yaml faz

```yaml
buildCommand: |
  # 1. Baixa e instala Flutter
  # 2. Builda o frontend Flutter para web
  # 3. Instala dependências Python do backend
  
startCommand: |
  # Executa o servidor Flask que serve tanto API quanto frontend
```

## 🔧 Personalizações

Após o primeiro deploy, você pode querer ajustar:

1. **Nome do serviço:** Edite `name: simple-split-app` no render.yaml
2. **Região:** Altere `region: oregon` se necessário  
3. **Plano:** Mude `plan: free` para um plano pago se quiser

## ⚡ Vantagens do render.yaml

- ✅ **Deploy em 1 clique** - Sem configuração manual
- ✅ **Versionado** - Configuração fica no código  
- ✅ **Reproduzível** - Mesmo setup sempre
- ✅ **Automático** - Render detecta sozinho

## 🔄 Atualizações

Qualquer mudança no render.yaml será aplicada no próximo deploy automático.