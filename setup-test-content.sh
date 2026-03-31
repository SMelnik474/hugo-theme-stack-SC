#!/bin/bash

# Скрипт-обёртка для настройки тестового контента на Linux/macOS
# Автоматически определяет ОС и запускает правильный скрипт

echo "========================================"
echo " Настройка тестового контента для Hugo"
echo "========================================"
echo ""

# Определяем ОС
OS="$(uname -s)"
case "${OS}" in
    Linux*)     OS_NAME="Linux" ;;
    Darwin*)    OS_NAME="macOS" ;;
    CYGWIN*)    OS_NAME="Cygwin" ;;
    MINGW*)     OS_NAME="MinGW" ;;
    MSYS*)      OS_NAME="MSYS" ;;
    *)          OS_NAME="UNKNOWN:${OS}" ;;
esac

echo "🔍 Обнаружена ОС: $OS_NAME"
echo ""

# Проверяем, существует ли bash-скрипт
if [ ! -f "copy-test-content.sh" ]; then
    echo "❌ Файл copy-test-content.sh не найден!"
    echo ""
    exit 1
fi

# Даём права на выполнение
chmod +x copy-test-content.sh

echo "🚀 Запуск bash скрипта..."
echo ""

# Запускаем bash-скрипт
./copy-test-content.sh

EXIT_CODE=$?

if [ $EXIT_CODE -ne 0 ]; then
    echo ""
    echo "❌ Ошибка при выполнении скрипта!"
    echo ""
    echo "💡 Альтернативные варианты:"
    echo "1. Проверьте права доступа: chmod +x copy-test-content.sh"
    echo "2. Запустите вручную: ./copy-test-content.sh"
    echo "3. Для Windows используйте: setup-test-content.bat"
else
    echo ""
    echo "✅ Настройка завершена успешно!"
fi

echo ""