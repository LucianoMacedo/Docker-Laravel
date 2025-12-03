#!/bin/bash
set -e

# Configurar permissões dos diretórios do Laravel
chown -R www-data:www-data /var/www/html/storage /var/www/html/bootstrap/cache
chmod -R 775 /var/www/html/storage /var/www/html/bootstrap/cache

# Executar o comando original
exec "$@"

