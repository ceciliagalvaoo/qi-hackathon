@echo off
echo 🚀 Instalando Flutter no Windows...
echo.

REM Criar diretório para Flutter
set FLUTTER_HOME=C:\flutter
echo 📁 Criando diretório %FLUTTER_HOME%...

if not exist "%FLUTTER_HOME%" (
    mkdir "%FLUTTER_HOME%"
)

cd /d "%FLUTTER_HOME%"

REM Baixar Flutter
echo 📥 Baixando Flutter SDK...
echo Isso pode levar alguns minutos dependendo da sua conexão...

powershell -Command "& {Invoke-WebRequest -Uri 'https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.22.3-stable.zip' -OutFile 'flutter.zip'}"

if errorlevel 1 (
    echo ❌ Erro ao baixar Flutter
    pause
    exit /b 1
)

echo ✅ Download concluído!

REM Extrair Flutter
echo 📦 Extraindo Flutter...
powershell -Command "& {Expand-Archive -Path 'flutter.zip' -DestinationPath '.' -Force}"

if errorlevel 1 (
    echo ❌ Erro ao extrair Flutter
    pause
    exit /b 1
)

REM Limpar arquivo zip
del flutter.zip

echo ✅ Flutter extraído com sucesso!

REM Adicionar ao PATH temporariamente para esta sessão
set PATH=%FLUTTER_HOME%\flutter\bin;%PATH%

REM Testar Flutter
echo 🧪 Testando Flutter...
flutter --version

if errorlevel 1 (
    echo ❌ Erro na instalação do Flutter
    pause
    exit /b 1
)

echo.
echo ✅ Flutter instalado com sucesso!
echo.
echo 📋 IMPORTANTE - Adicione Flutter ao PATH permanentemente:
echo.
echo 1. Pressione Win + R, digite 'sysdm.cpl' e pressione Enter
echo 2. Na aba "Avançado", clique em "Variáveis de Ambiente"
echo 3. Em "Variáveis do sistema", encontre e selecione "Path", clique "Editar"
echo 4. Clique "Novo" e adicione: %FLUTTER_HOME%\flutter\bin
echo 5. Clique "OK" em todas as janelas
echo 6. Feche e abra um novo terminal
echo.
echo Ou execute este comando como Administrador:
echo setx PATH "%%PATH%%;%FLUTTER_HOME%\flutter\bin" /M
echo.
echo 🎯 Após configurar o PATH, execute: flutter doctor
echo.
pause