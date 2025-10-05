#!/usr/bin/env python3
"""
Script para testar a aplicação localmente antes do deploy.
Simula o ambiente de produção do Render.
"""

import os
import sys
import subprocess
import shutil
from pathlib import Path

def log(message, level="INFO"):
    """Log formatado"""
    print(f"[{level}] {message}")

def check_flutter():
    """Verifica se Flutter está instalado"""
    try:
        result = subprocess.run(['flutter', '--version'], 
                              capture_output=True, text=True, check=True)
        log("Flutter encontrado!")
        return True
    except (subprocess.CalledProcessError, FileNotFoundError):
        log("Flutter não encontrado. Instale o Flutter primeiro.", "ERROR")
        return False

def build_flutter():
    """Builda o frontend Flutter"""
    log("Buildando frontend Flutter...")
    
    frontend_dir = Path("simple_split_frontend")
    if not frontend_dir.exists():
        log("Diretório simple_split_frontend não encontrado!", "ERROR")
        return False
    
    os.chdir(frontend_dir)
    
    try:
        # Get dependencies
        subprocess.run(['flutter', 'pub', 'get'], check=True)
        log("Dependências Flutter baixadas!")
        
        # Build for web
        subprocess.run(['flutter', 'build', 'web', '--release', '--web-renderer', 'html'], check=True)
        log("Build Flutter concluído!")
        
        # Verificar se build foi criado
        build_dir = Path("build/web")
        if build_dir.exists() and (build_dir / "index.html").exists():
            log(f"Arquivos buildados em: {build_dir.absolute()}")
            return True
        else:
            log("Build não gerou os arquivos esperados!", "ERROR")
            return False
            
    except subprocess.CalledProcessError as e:
        log(f"Erro no build Flutter: {e}", "ERROR")
        return False
    finally:
        os.chdir("..")

def setup_backend():
    """Configura o backend Flask"""
    log("Configurando backend...")
    
    backend_dir = Path("simple_split_backend")
    if not backend_dir.exists():
        log("Diretório simple_split_backend não encontrado!", "ERROR")
        return False
    
    os.chdir(backend_dir)
    
    try:
        # Instalar dependências
        subprocess.run([sys.executable, '-m', 'pip', 'install', '-r', 'requirements.txt'], check=True)
        log("Dependências Python instaladas!")
        return True
        
    except subprocess.CalledProcessError as e:
        log(f"Erro na instalação das dependências: {e}", "ERROR")
        return False
    finally:
        os.chdir("..")

def test_app():
    """Testa se a aplicação inicia corretamente"""
    log("Testando aplicação...")
    
    # Definir variáveis de ambiente de teste
    os.environ['FLASK_ENV'] = 'development'
    os.environ['SECRET_KEY'] = 'test-secret-key'
    os.environ['JWT_SECRET_KEY'] = 'test-jwt-secret'
    
    backend_dir = Path("simple_split_backend")
    os.chdir(backend_dir)
    
    try:
        log("Iniciando servidor Flask...")
        log("Acesse http://localhost:5000 para testar")
        log("Pressione Ctrl+C para parar o servidor")
        
        # Executar o servidor
        subprocess.run([sys.executable, 'run.py'], check=True)
        
    except KeyboardInterrupt:
        log("Servidor parado pelo usuário.")
    except subprocess.CalledProcessError as e:
        log(f"Erro ao executar o servidor: {e}", "ERROR")
    finally:
        os.chdir("..")

def main():
    """Função principal"""
    log("🚀 Testando Simple Split localmente...")
    
    # Verificar se estamos no diretório correto
    if not Path("render.yaml").exists():
        log("Execute este script na raiz do projeto!", "ERROR")
        sys.exit(1)
    
    # Verificar Flutter
    if not check_flutter():
        sys.exit(1)
    
    # Buildar Flutter
    if not build_flutter():
        sys.exit(1)
    
    # Configurar backend
    if not setup_backend():
        sys.exit(1)
    
    log("✅ Setup concluído! Iniciando servidor...")
    
    # Testar aplicação
    test_app()

if __name__ == "__main__":
    main()