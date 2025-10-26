#!/bin/bash
# Скрипт для миграции данных из SQLite в PostgreSQL

echo "🔄 Миграция данных из SQLite в PostgreSQL"
echo "========================================="

# Проверяем наличие SQLite файла
if [ -f "bot_database.db" ]; then
    echo "📂 Найден SQLite файл, запускаем миграцию..."
    python3 migrate_to_postgres.py
    echo "✅ Миграция завершена"
else
    echo "ℹ️ SQLite файл не найден, пропускаем миграцию"
fi

echo "🎉 Готово!"
