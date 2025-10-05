#!/bin/bash

# Script de build para deployment no Render
echo "🚀 Iniciando build do Simple Split..."

# Verificar se estamos no diretório correto
if [ ! -f "render.yaml" ]; then
    echo "❌ Erro: Execute este script na raiz do projeto"
    exit 1
fi

# Buildar o frontend Flutter
echo "📱 Buildando frontend Flutter..."
cd simple_split_frontend

# Verificar se Flutter está instalado
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter não encontrado. Instale o Flutter primeiro."
    exit 1
fi

# Instalar dependências e buildar
flutter pub get
flutter build web --release --web-renderer html

if [ $? -eq 0 ]; then
    echo "✅ Frontend Flutter buildado com sucesso!"
else
    echo "❌ Erro no build do Flutter"
    exit 1
fi

# Voltar para a raiz
cd ..

# Verificar se o build foi criado
if [ -d "simple_split_frontend/build/web" ]; then
    echo "✅ Arquivos web gerados em simple_split_frontend/build/web"
    ls -la simple_split_frontend/build/web/
else
    echo "❌ Diretório de build não encontrado"
    exit 1
fi

# Instalar dependências do backend
echo "🐍 Instalando dependências do backend..."
cd simple_split_backend
pip install -r requirements.txt

if [ $? -eq 0 ]; then
    echo "✅ Dependências do backend instaladas!"
else
    echo "❌ Erro na instalação das dependências do backend"
    exit 1
fi

echo "🎉 Build concluído com sucesso!"
echo "📝 Para testar localmente, execute:"
echo "   cd simple_split_backend && python run.py"