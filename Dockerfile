FROM php:8.2-fpm

# Instalar dependências do sistema (cache layer separado)
RUN apt-get update && apt-get install -y --no-install-recommends \
    git curl libpng-dev libonig-dev libxml2-dev zip unzip libzip-dev libicu-dev \
    && rm -rf /var/lib/apt/lists/*

# Instalar extensões PHP (cache layer separado)
RUN docker-php-ext-install -j$(nproc) pdo_mysql mbstring exif pcntl bcmath gd zip intl

# Instalar Redis (cache layer separado)
RUN pecl install redis && docker-php-ext-enable redis

# Copiar Composer (cache layer separado)
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Copiar script de entrypoint
COPY docker-entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

WORKDIR /var/www/html

ENTRYPOINT ["docker-entrypoint.sh"]
CMD ["php-fpm"]

