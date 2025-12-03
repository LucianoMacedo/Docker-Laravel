# Docker Laravel

Estrutura Docker minimalista para projetos Laravel.

## Uso

```bash
# Criar projeto Laravel
docker run --rm -v $(pwd):/app composer create-project laravel/laravel temp
mv temp/* temp/.[!.]* . 2>/dev/null || cp -r temp/* .
rm -rf temp

# Configurar .env
cp env.example .env

# Iniciar containers
docker-compose up -d

# Instalar dependências
docker-compose run --rm composer install

# Gerar chave
docker-compose exec app php artisan key:generate

# Migrar banco
docker-compose exec app php artisan migrate
```

## Comandos

```bash
# Artisan
docker-compose exec app php artisan [comando]

# Composer
docker-compose run --rm composer [comando]

# Logs
docker-compose logs -f

# Parar
docker-compose down
```

## Acessos

- App: http://localhost:8080
- MySQL: localhost:3306
- Redis: localhost:6379

## Credenciais MySQL

- Database: laravel
- User: laravel
- Password: root

