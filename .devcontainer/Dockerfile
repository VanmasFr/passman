FROM mcr.microsoft.com/devcontainers/php:1-8.3-bookworm

# Dépendances PHP pour Nextcloud
RUN apt-get update && export DEBIAN_FRONTEND=noninteractive \
    && apt-get install -y --no-install-recommends \
       mariadb-client libmagickwand-dev libzip-dev \
    && pecl install zip && docker-php-ext-enable zip \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Node + npm pour le front Nextcloud
RUN curl -fsSL https://deb.nodesource.com/setup_lts.x | bash - \
    && apt-get install -y nodejs && apt-get clean

# opencode, installé dans l'image (pas au post-create, pour être reproductible)
RUN curl -fsSL https://opencode.ai/install | bash
