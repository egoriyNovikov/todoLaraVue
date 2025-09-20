#!/bin/bash

# Скрипт для запуска Docker проекта Laravel + Vue.js

echo "🚀 Запуск Docker проекта..."

# Проверяем наличие Docker
if ! command -v docker &> /dev/null; then
    echo "❌ Docker не установлен. Установите Docker и попробуйте снова."
    exit 1
fi

if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose не установлен. Установите Docker Compose и попробуйте снова."
    exit 1
fi

# Проверяем наличие файла окружения
if [ ! -f "docker.env" ]; then
    echo "❌ Файл docker.env не найден. Создайте его на основе docker.env.example"
    exit 1
fi

echo "📦 Сборка и запуск контейнеров..."
docker-compose up --build -d

echo "⏳ Ждем запуска всех сервисов..."
sleep 30

echo "🔧 Настройка Laravel..."

# Проверяем, запущен ли backend контейнер
if docker-compose ps | grep -q "project_backend.*Up"; then
    echo "📝 Генерация ключа приложения..."
    docker-compose exec -T backend php artisan key:generate --force
    
    echo "🗄️ Выполнение миграций..."
    docker-compose exec -T backend php artisan migrate --force
    
    echo "🧹 Очистка кеша..."
    docker-compose exec -T backend php artisan config:cache
    docker-compose exec -T backend php artisan route:cache
    docker-compose exec -T backend php artisan view:cache
    
    echo "📁 Установка прав доступа..."
    docker-compose exec -T backend chown -R www:www storage bootstrap/cache
    docker-compose exec -T backend chmod -R 755 storage bootstrap/cache
else
    echo "⚠️  Backend контейнер не запущен. Проверьте логи: docker-compose logs backend"
fi

echo "✅ Проект запущен!"
echo ""
echo "🌐 Доступные сервисы:"
echo "   Frontend (Vue.js): http://localhost"
echo "   Backend API:       http://localhost/api"
echo "   Laravel Admin:     http://localhost/admin"
echo "   MySQL Database:    localhost:3306"
echo "   Redis:             localhost:6379"
echo ""
echo "📊 Полезные команды:"
echo "   Логи всех сервисов:    docker-compose logs -f"
echo "   Логи backend:          docker-compose logs -f backend"
echo "   Логи frontend:         docker-compose logs -f frontend"
echo "   Остановка проекта:     docker-compose down"
echo "   Перезапуск:            docker-compose restart"
echo ""
echo "🔧 Доступ к контейнерам:"
echo "   Backend shell:         docker-compose exec backend bash"
echo "   Frontend shell:        docker-compose exec frontend sh"
echo "   MySQL shell:           docker-compose exec database mysql -u laravel_user -p"
