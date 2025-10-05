# Script PowerShell para instalar Flutter no Windows
# Execute como Administrador para configurar PATH automaticamente

Write-Host "🚀 Instalando Flutter no Windows..." -ForegroundColor Green
Write-Host ""

$FlutterHome = "C:\flutter"
$FlutterUrl = "https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.22.3-stable.zip"
$ZipPath = "$FlutterHome\flutter.zip"

# Função para adicionar ao PATH
function Add-ToPath {
    param($PathToAdd)
    
    $CurrentPath = [Environment]::GetEnvironmentVariable("PATH", "Machine")
    if ($CurrentPath -notlike "*$PathToAdd*") {
        try {
            [Environment]::SetEnvironmentVariable("PATH", "$CurrentPath;$PathToAdd", "Machine")
            Write-Host "✅ PATH atualizado com sucesso!" -ForegroundColor Green
            return $true
        }
        catch {
            Write-Host "❌ Erro ao atualizar PATH. Execute como Administrador." -ForegroundColor Red
            return $false
        }
    }
    else {
        Write-Host "✅ Flutter já está no PATH" -ForegroundColor Yellow
        return $true
    }
}

try {
    # Criar diretório
    Write-Host "📁 Criando diretório $FlutterHome..." -ForegroundColor Cyan
    if (!(Test-Path $FlutterHome)) {
        New-Item -ItemType Directory -Path $FlutterHome -Force | Out-Null
    }

    Set-Location $FlutterHome

    # Verificar se já existe
    if (Test-Path "$FlutterHome\flutter\bin\flutter.exe") {
        Write-Host "✅ Flutter já está instalado!" -ForegroundColor Yellow
    }
    else {
        # Baixar Flutter
        Write-Host "📥 Baixando Flutter SDK..." -ForegroundColor Cyan
        Write-Host "Isso pode levar alguns minutos..." -ForegroundColor Yellow
        
        Invoke-WebRequest -Uri $FlutterUrl -OutFile $ZipPath -UseBasicParsing
        Write-Host "✅ Download concluído!" -ForegroundColor Green

        # Extrair
        Write-Host "📦 Extraindo Flutter..." -ForegroundColor Cyan
        Expand-Archive -Path $ZipPath -DestinationPath $FlutterHome -Force
        
        # Limpar
        Remove-Item $ZipPath -Force
        Write-Host "✅ Flutter extraído!" -ForegroundColor Green
    }

    # Adicionar ao PATH
    Write-Host "🔧 Configurando PATH..." -ForegroundColor Cyan
    $FlutterBinPath = "$FlutterHome\flutter\bin"
    
    if (Add-ToPath $FlutterBinPath) {
        # Atualizar PATH da sessão atual
        $env:PATH = "$env:PATH;$FlutterBinPath"
        
        # Testar Flutter
        Write-Host "🧪 Testando Flutter..." -ForegroundColor Cyan
        & "$FlutterBinPath\flutter.exe" --version
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host ""
            Write-Host "🎉 Flutter instalado com sucesso!" -ForegroundColor Green
            Write-Host ""
            Write-Host "📋 Próximos passos:" -ForegroundColor Cyan
            Write-Host "1. Feche e abra um novo terminal"
            Write-Host "2. Execute: flutter doctor"
            Write-Host "3. Execute: python test_local.py"
            Write-Host ""
        }
        else {
            Write-Host "❌ Erro na instalação do Flutter" -ForegroundColor Red
        }
    }
}
catch {
    Write-Host "❌ Erro durante a instalação: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host "Pressione qualquer tecla para continuar..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")