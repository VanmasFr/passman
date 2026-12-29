#!/usr/bin/env bash
set -e
# Installation de Nextcloud si le dossier est vide
if [ ! -f /workspace/index.php ] && [ ! -f /workspace/composer.json ]; then
  echo "Dossier vide : récupération de Nextcloud..."
  git clone --depth 1 --recursive --shallow-submodules \
    https://github.com/nextcloud/server.git /tmp/nc \
    && rsync -a /tmp/nc/ /workspace/ && rm -rf /tmp/nc
fi
php -m | grep -q zip || echo "Attention : extension zip manquante"
opencode --version
