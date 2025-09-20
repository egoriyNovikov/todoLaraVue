# Docker Configuration для Laravel + Vue.js проекта

## Структура проекта

```
project/
├── docker-compose.yml          # Основная конфигурация Docker
├── docker.env                  # Переменные окружения
├── backend/                    # Laravel приложение
│   ├── Dockerfile             # Docker образ для backend
│   ├── .dockerignore          # Исключения для Docker
│   └── docker/                # Конфигурации
│       ├── nginx.conf         # Nginx для Laravel
│       └── supervisord.conf   # Supervisor для процессов
├── frontend/                  # Vue.js приложение
│   ├── Dockerfile            # Docker образ для frontend
│   ├── .dockerignore         # Исключения для Docker
│   └── nginx.conf            # Nginx для Vue.js
└── nginx/                    # Главный реверс-прокси
    ├── nginx.conf           # Основная конфигурация
    └── sites/               # Дополнительные сайты
```

## Сервисы

### 1. Database (MySQL 8.0)
- **Порт**: 3306
- **База данных**: laravel_db
- **Пользователь**: laravel_user
- **Пароль**: laravel_password

### 2. Redis
- **Порт**: 6379
- **Использование**: Кеширование и очереди Laravel

### 3. Backend (Laravel)
- **Порт**: 8000
- **Технологии**: PHP 8.2, Nginx, Supervisor
- **Процессы**: PHP-FPM, Nginx, Laravel Queue Workers

### 4. Frontend (Vue.js)
- **Порт**: 3000
- **Технологии**: Node.js 20, Nginx
- **Сборка**: Vite

### 5. Nginx (Reverse Proxy)
- **Порт**: 80, 443
- **Маршрутизация**:
  - `/api/*` → Backend (Laravel)
  - `/admin/*` → Backend (Laravel)
  - `/storage/*` → Backend (Laravel)
  - `/*` → Frontend (Vue.js)

## Быстрый запуск

### 1. Подготовка
```bash
# Клонируйте проект и перейдите в директорию
cd /path/to/project

# Скопируйте переменные окружения
cp docker.env .env
```

### 2. Первый запуск
```bash
# Соберите и запустите все контейнеры
docker-compose up --build -d

# Подождите пока все сервисы запустятся (30-60 секунд)
docker-compose logs -f

# Выполните миграции Laravel
docker-compose exec backend php artisan migrate

# Сгенерируйте ключ приложения
docker-compose exec backend php artisan key:generate
```

### 3. Проверка
- **Frontend**: http://localhost
- **Backend API**: http://localhost/api
- **Laravel Admin**: http://localhost/admin
- **Database**: localhost:3306

## Команды управления

### Запуск и остановка
```bash
# Запуск всех сервисов
docker-compose up -d

# Остановка всех сервисов
docker-compose down

# Остановка с удалением volumes
docker-compose down -v

# Перезапуск конкретного сервиса
docker-compose restart backend
```

### Логи
```bash
# Все логи
docker-compose logs -f

# Логи конкретного сервиса
docker-compose logs -f backend
docker-compose logs -f frontend
```

### Выполнение команд
```bash
# Laravel Artisan
docker-compose exec backend php artisan migrate
docker-compose exec backend php artisan cache:clear
docker-compose exec backend php artisan queue:work

# Composer
docker-compose exec backend composer install
docker-compose exec backend composer update

# NPM (если нужно)
docker-compose exec frontend npm install
docker-compose exec frontend npm run build
```

### Доступ к контейнерам
```bash
# Backend (Laravel)
docker-compose exec backend bash

# Frontend (Vue.js)
docker-compose exec frontend sh

# Database (MySQL)
docker-compose exec database mysql -u laravel_user -p laravel_db
```

## Разработка

### Режим разработки
Для разработки можно использовать volumes для синхронизации кода:

```yaml
# В docker-compose.yml уже настроены volumes:
volumes:
  - ./backend:/var/www/html
  - ./frontend:/app
```

### Горячая перезагрузка
Frontend поддерживает горячую перезагрузку через Vite.

## Производство

### Оптимизация для продакшена
1. Измените переменные окружения в `docker.env`
2. Установите `APP_DEBUG=false`
3. Используйте `--no-dev` для Composer
4. Настройте SSL сертификаты в nginx

### Мониторинг
- Логи nginx: `/var/log/nginx/`
- Логи Laravel: `storage/logs/`
- Supervisor логи: `/var/log/supervisor/`

## Устранение неполадок

### Частые проблемы

1. **Порты заняты**
```bash
# Проверьте какие порты используются
netstat -tulpn | grep :80
netstat -tulpn | grep :3306
```

2. **Права доступа**
```bash
# Установите права для Laravel
docker-compose exec backend chown -R www:www storage bootstrap/cache
```

3. **База данных не подключается**
```bash
# Проверьте статус контейнера
docker-compose ps
# Проверьте логи
docker-compose logs database
```

4. **Очистка Docker**
```bash
# Удалить все неиспользуемые образы
docker system prune -a

# Удалить все volumes
docker volume prune
```

## Безопасность

- Измените пароли по умолчанию в `docker.env`
- Используйте HTTPS в продакшене
- Настройте firewall для ограничения доступа к портам
- Регулярно обновляйте Docker образы

## Поддержка

При возникновении проблем:
1. Проверьте логи: `docker-compose logs`
2. Убедитесь, что все порты свободны
3. Проверьте права доступа к файлам
4. Перезапустите проблемные сервисы
