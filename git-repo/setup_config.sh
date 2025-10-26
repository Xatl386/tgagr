#!/bin/bash
# Скрипт для настройки конфигурации

echo "🔧 Настройка Telegram Aggregator"
echo "================================"
echo ""

# Проверка .env файла
if [ ! -f ".env" ]; then
    echo "❌ Файл .env не найден!"
    exit 1
fi

echo "📝 Текущие настройки в .env:"
echo "----------------------------"
grep -E "^(API_ID|API_HASH|PHONE_NUMBER|BOT_TOKEN|ADMIN_USER_ID|TARGET_CHANNEL_ID)" .env | sed 's/=.*/=***/'
echo ""

echo "🔑 Необходимые данные:"
echo "1. API_ID и API_HASH - получите на https://my.telegram.org/apps"
echo "2. BOT_TOKEN - получите у @BotFather"
echo "3. ADMIN_USER_ID - ваш Telegram ID"
echo "4. TARGET_CHANNEL_ID - ID канала для пересылки"
echo "5. PHONE_NUMBER - ваш номер телефона с кодом страны"
echo ""

read -p "Хотите отредактировать .env файл сейчас? (y/n): " edit_now

if [ "$edit_now" = "y" ]; then
    nano .env
    echo "✅ .env файл обновлен"
fi

echo ""
echo "📋 Следующие шаги:"
echo "1. Заполните .env файл своими данными"
echo "2. Запустите: python3 login.py (для авторизации)"
echo "3. Запустите: systemctl start tgagr"
echo "4. Запустите: systemctl start tgagr-monitor"
echo "5. Проверьте: systemctl status tgagr"
