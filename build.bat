@echo off
echo 🚀 Iniciando build do Simple Split...

REM Verificar se estamos no diretório correto
if not exist "render.yaml" (
    echo ❌ Erro: Execute este script na raiz do projeto
    exit /b 1
)

REM Buildar o frontend Flutter
echo 📱 Buildando frontend Flutter...
cd simple_split_frontend

REM Verificar se Flutter está instalado
flutter --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Flutter não encontrado. Instale o Flutter primeiro.
    exit /b 1
)

REM Instalar dependências e buildar
flutter pub get
flutter build web --release --web-renderer html

if errorlevel 1 (
    echo ❌ Erro no build do Flutter
    exit /b 1
)

echo ✅ Frontend Flutter buildado com sucesso!

REM Voltar para a raiz
cd ..

REM Verificar se o build foi criado
if exist "simple_split_frontend\build\web" (
    echo ✅ Arquivos web gerados em simple_split_frontend\build\web
    dir simple_split_frontend\build\web
) else (
    echo ❌ Diretório de build não encontrado
    exit /b 1
)

REM Instalar dependências do backend
echo 🐍 Instalando dependências do backend...
cd simple_split_backend
pip install -r requirements.txt

if errorlevel 1 (
    echo ❌ Erro na instalação das dependências do backend
    exit /b 1
)

echo ✅ Dependências do backend instaladas!

echo 🎉 Build concluído com sucesso!
echo 📝 Para testar localmente, execute:
echo    cd simple_split_backend ^&^& python run.py