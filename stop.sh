#!/bin/bash

# Скрипт для остановки Docker проекта Laravel + Vue.js

echo "🛑 Остановка Docker проекта..."

# Проверяем наличие Docker Compose
if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose не установлен."
    exit 1
fi

# Показываем текущий статус
echo "📊 Текущий статус контейнеров:"
docker-compose ps

echo ""
echo "🔄 Остановка всех сервисов..."
docker-compose down

echo ""
read -p "🗑️  Удалить также volumes с данными? (y/N): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "🗂️  Удаление volumes..."
    docker-compose down -v
    echo "✅ Все данные удалены."
else
    echo "💾 Данные сохранены в volumes."
fi

echo ""
echo "🧹 Очистка неиспользуемых образов..."
read -p "Выполнить очистку Docker образов? (y/N): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    docker system prune -f
    echo "✅ Очистка завершена."
fi

echo ""
echo "✅ Проект остановлен!"
echo ""
echo "🔄 Для повторного запуска используйте:"
echo "   ./start.sh или docker-compose up -d"
