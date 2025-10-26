#!/bin/bash
# Скрипт управления Telegram Aggregator

case "$1" in
    start)
        echo "🚀 Запуск сервисов..."
        systemctl start tgagr
        systemctl start tgagr-monitor
        echo "✅ Сервисы запущены"
        ;;
    stop)
        echo "⏹️ Остановка сервисов..."
        systemctl stop tgagr
        systemctl stop tgagr-monitor
        echo "✅ Сервисы остановлены"
        ;;
    restart)
        echo "🔄 Перезапуск сервисов..."
        systemctl restart tgagr
        systemctl restart tgagr-monitor
        echo "✅ Сервисы перезапущены"
        ;;
    status)
        echo "📊 Статус сервисов:"
        echo "=================="
        systemctl status tgagr --no-pager
        echo ""
        systemctl status tgagr-monitor --no-pager
        ;;
    logs)
        echo "📋 Логи (Ctrl+C для выхода):"
        echo "============================="
        journalctl -u tgagr -u tgagr-monitor -f
        ;;
    config)
        echo "⚙️ Открытие конфигурации..."
        nano .env
        ;;
    login)
        echo "🔐 Запуск авторизации..."
        python3 login.py
        ;;
    *)
        echo "🤖 Telegram Aggregator - Управление"
        echo "=================================="
        echo ""
        echo "Использование: $0 {start|stop|restart|status|logs|config|login}"
        echo ""
        echo "Команды:"
        echo "  start   - Запустить сервисы"
        echo "  stop    - Остановить сервисы"
        echo "  restart - Перезапустить сервисы"
        echo "  status  - Показать статус"
        echo "  logs    - Показать логи"
        echo "  config  - Редактировать конфигурацию"
        echo "  login   - Запустить авторизацию"
        echo ""
        ;;
esac
