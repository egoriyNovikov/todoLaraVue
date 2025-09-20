#!/bin/bash

# Скрипт для запуска Docker проекта в режиме разработки

echo "🚀 Запуск проекта в режиме разработки..."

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

echo "📦 Сборка и запуск контейнеров в режиме разработки..."
docker-compose -f docker-compose.dev.yml up --build -d

echo "⏳ Ждем запуска всех сервисов..."
sleep 30

echo "🔧 Настройка Laravel для разработки..."

# Проверяем, запущен ли backend контейнер
if docker-compose -f docker-compose.dev.yml ps | grep -q "project_backend_dev.*Up"; then
    echo "📝 Генерация ключа приложения..."
    docker-compose -f docker-compose.dev.yml exec -T backend php artisan key:generate --force
    
    echo "🗄️ Выполнение миграций..."
    docker-compose -f docker-compose.dev.yml exec -T backend php artisan migrate --force
    
    echo "🌱 Заполнение базы данных тестовыми данными..."
    docker-compose -f docker-compose.dev.yml exec -T backend php artisan db:seed --force
    
    echo "📁 Установка прав доступа..."
    docker-compose -f docker-compose.dev.yml exec -T backend chown -R www:www storage bootstrap/cache
    docker-compose -f docker-compose.dev.yml exec -T backend chmod -R 755 storage bootstrap/cache
else
    echo "⚠️  Backend контейнер не запущен. Проверьте логи: docker-compose -f docker-compose.dev.yml logs backend"
fi

echo "✅ Проект запущен в режиме разработки!"
echo ""
echo "🌐 Доступные сервисы:"
echo "   Frontend (Vue.js):     http://localhost:3000"
echo "   Backend (Laravel):     http://localhost:8000"
echo "   MailHog (Email):       http://localhost:8025"
echo "   MySQL Database:        localhost:3306"
echo "   Redis:                 localhost:6379"
echo ""
echo "🔧 Особенности режима разработки:"
echo "   ✓ Горячая перезагрузка (Hot Reload)"
echo "   ✓ Xdebug включен для PHP"
echo "   ✓ Режим отладки Laravel включен"
echo "   ✓ MailHog для перехвата email"
echo "   ✓ Volumes для синхронизации кода"
echo ""
echo "📊 Полезные команды:"
echo "   Логи всех сервисов:    docker-compose -f docker-compose.dev.yml logs -f"
echo "   Логи backend:          docker-compose -f docker-compose.dev.yml logs -f backend"
echo "   Логи frontend:         docker-compose -f docker-compose.dev.yml logs -f frontend"
echo "   Остановка проекта:     docker-compose -f docker-compose.dev.yml down"
echo "   Перезапуск:            docker-compose -f docker-compose.dev.yml restart"
echo ""
echo "🔧 Доступ к контейнерам:"
echo "   Backend shell:         docker-compose -f docker-compose.dev.yml exec backend bash"
echo "   Frontend shell:        docker-compose -f docker-compose.dev.yml exec frontend sh"
echo "   MySQL shell:           docker-compose -f docker-compose.dev.yml exec database mysql -u laravel_user -p"
