# Многоэтапная сборка для Vue.js приложения

# Этап сборки
FROM node:20-alpine as build-stage

# Устанавливаем рабочую директорию
WORKDIR /app

# Копируем package.json и package-lock.json
COPY package*.json ./

# Устанавливаем зависимости
RUN npm ci --only=production

# Копируем исходный код
COPY . .

# Собираем приложение для продакшена
RUN npm run build

# Этап продакшена
FROM nginx:alpine as production-stage

# Устанавливаем дополнительные пакеты
RUN apk add --no-cache curl

# Копируем собранное приложение из этапа сборки
COPY --from=build-stage /app/dist /usr/share/nginx/html

# Копируем конфигурацию nginx
COPY nginx.conf /etc/nginx/nginx.conf

# Создаем пользователя nginx
RUN addgroup -g 1000 -S www && \
    adduser -u 1000 -D -S -G www www

# Устанавливаем права доступа
RUN chown -R www:www /usr/share/nginx/html && \
    chown -R www:www /var/cache/nginx && \
    chown -R www:www /var/log/nginx && \
    chown -R www:www /etc/nginx/conf.d

# Создаем директории для nginx
RUN touch /var/run/nginx.pid && \
    chown -R www:www /var/run/nginx.pid

# Переключаемся на пользователя www
USER www

# Открываем порт 3000
EXPOSE 3000

# Проверка здоровья контейнера
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD curl -f http://localhost:3000/ || exit 1

# Запускаем nginx
CMD ["nginx", "-g", "daemon off;"]
