# 📱 Instalação Manual do Flutter no Windows

Como o script automático teve problemas, vamos instalar manualmente:

## 🎯 Opção 1 - Download Direto (Mais Rápido)

### 1. Baixar Flutter
1. Acesse: https://flutter.dev/docs/get-started/install/windows
2. Clique em "Download Flutter SDK" 
3. Baixe o arquivo `flutter_windows_3.22.3-stable.zip`

### 2. Extrair e Configurar
1. Extraia o arquivo para `C:\flutter\` (crie a pasta se não existir)
2. Você deve ter: `C:\flutter\flutter\bin\flutter.exe`

### 3. Adicionar ao PATH
Execute este comando no PowerShell **como Administrador**:
```powershell
[Environment]::SetEnvironmentVariable("PATH", "$env:PATH;C:\flutter\flutter\bin", "Machine")
```

### 4. Testar
1. **Feche e abra um novo terminal**
2. Execute: `flutter --version`

## 🎯 Opção 2 - Via PowerShell (Uma linha)

Execute este comando no PowerShell **como Administrador**:

```powershell
# Baixar e instalar Flutter
mkdir C:\flutter -Force; 
cd C:\flutter; 
Invoke-WebRequest -Uri "https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.22.3-stable.zip" -OutFile "flutter.zip"; 
Expand-Archive -Path "flutter.zip" -DestinationPath "." -Force; 
Remove-Item "flutter.zip"; 
[Environment]::SetEnvironmentVariable("PATH", "$env:PATH;C:\flutter\flutter\bin", "Machine");
Write-Host "Flutter instalado! Feche e abra um novo terminal."
```

## 🎯 Opção 3 - Via Chocolatey (Se você tem)

```powershell
choco install flutter
```

## ✅ Verificar Instalação

Após instalar, **abra um novo terminal** e execute:

```bash
flutter --version
flutter doctor
```

## 🚀 Depois da Instalação

Quando o Flutter estiver funcionando, execute:

```bash
python test_local.py
```

## ❓ Problemas?

### Flutter não é reconhecido:
- Certifique-se de ter fechado e aberto um novo terminal
- Verifique se `C:\flutter\flutter\bin` está no PATH
- Execute como Administrador se necessário

### Erro de permissão:
- Execute o PowerShell como Administrador
- Ou use: `Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser`

### Download lento:
- Use um gerenciador de download
- Ou baixe de: https://github.com/flutter/flutter/releases

---

💡 **Dica**: Após instalar, o `flutter doctor` mostrará outras dependências opcionais (Android Studio, etc.), mas para web você só precisa do Flutter mesmo!