# Use uma imagem base com Python e Flutter
FROM ubuntu:22.04

# Evitar prompts interativos durante a instalação
ENV DEBIAN_FRONTEND=noninteractive

# Instalar dependências do sistema
RUN apt-get update && apt-get install -y \
    curl \
    git \
    unzip \
    xz-utils \
    zip \
    libgconf-2-4 \
    gdb \
    libstdc++6 \
    libglu1-mesa \
    fonts-droid-fallback \
    lib32stdc++6 \
    python3 \
    python3-pip \
    python3-venv \
    && rm -rf /var/lib/apt/lists/*

# Instalar Flutter
ENV FLUTTER_VERSION=3.22.3
RUN curl -o flutter.tar.xz https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${FLUTTER_VERSION}-stable.tar.xz \
    && tar xf flutter.tar.xz \
    && mv flutter /opt/flutter \
    && rm flutter.tar.xz

# Adicionar Flutter ao PATH
ENV PATH="/opt/flutter/bin:/opt/flutter/bin/cache/dart-sdk/bin:${PATH}"

# Configurar Flutter
RUN flutter doctor --android-licenses || true
RUN flutter config --enable-web

# Definir diretório de trabalho
WORKDIR /app

# Copiar arquivos do projeto
COPY . .

# Buildar o frontend Flutter
WORKDIR /app/simple_split_frontend
RUN flutter pub get
RUN flutter build web --release --web-renderer html

# Voltar para o diretório raiz e configurar Python
WORKDIR /app/simple_split_backend

# Instalar dependências Python
RUN pip3 install -r requirements.txt

# Expor a porta
EXPOSE 5000

# Definir variáveis de ambiente
ENV FLASK_ENV=production
ENV PORT=5000

# Comando para executar a aplicação
CMD ["python3", "run.py"]