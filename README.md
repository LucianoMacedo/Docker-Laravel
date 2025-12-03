# Docker Laravel

Ambiente Docker otimizado para desenvolvimento Laravel com PHP 8.2, Nginx, MySQL 8.0 e Redis.

## 🚀 Tecnologias

- Laravel 12 | PHP 8.2-FPM | Nginx | MySQL 8.0 | Redis

## 📋 Pré-requisitos

- Docker Engine 20.10+
- Docker Compose 2.0+

## 🛠️ Instalação Rápida

```bash
# 1. Clone o repositório
git clone <seu-repositorio>
cd Docker-Laravel

# 2. Instalar Laravel (se necessário)
docker run --rm -v $(pwd):/app composer create-project laravel/laravel temp
mv temp/* temp/.[!.]* . 2>/dev/null || cp -r temp/* .
rm -rf temp

# 3. Configurar ambiente
cp .env.example .env

# 4. Iniciar containers
docker compose up -d

# 5. Instalar dependências e configurar
docker compose run --rm composer install
docker compose exec app php artisan key:generate
docker compose exec app php artisan migrate
```

## 🎯 Comandos Principais

```bash
# Iniciar/Parar
docker compose up -d
docker compose down

# Artisan
docker compose exec app php artisan [comando]

# Composer
docker compose run --rm composer [comando]

# Logs
docker compose logs -f
```

## 🌐 Acessos

- **Aplicação**: http://localhost:8081
- **MySQL**: localhost:3306 (user: laravel, pass: root)
- **Redis**: localhost:6379

## 🐛 Troubleshooting

**Permissões:**
```bash
docker compose exec app chmod -R 775 storage bootstrap/cache
docker compose exec app chown -R www-data:www-data storage bootstrap/cache
```

**Porta ocupada:** Altere `8081:80` no `docker-compose.yml`

**Reconstruir:**
```bash
docker compose build app
docker compose up -d
```

## 📚 Recursos

- [Laravel Docs](https://laravel.com/docs)
- [Docker Docs](https://docs.docker.com/)

---

⭐ Se útil, considere dar uma estrela!
