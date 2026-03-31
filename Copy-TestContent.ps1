# Скрипт PowerShell для копирования тестового контента в демо-папку
# Для Windows 10/11 с VSCode + Git + PowerShell

Write-Host "🔧 Копирование тестового контента в демо-папку..." -ForegroundColor Cyan

# Проверяем, существует ли папка test-content
if (-not (Test-Path "test-content")) {
    Write-Host "❌ Папка test-content не найдена!" -ForegroundColor Red
    exit 1
}

# Проверяем, существует ли папка demo
if (-not (Test-Path "demo")) {
    Write-Host "❌ Папка demo не найдена!" -ForegroundColor Red
    exit 1
}

# Функция для безопасного копирования с проверкой
function Safe-Copy {
    param(
        [string]$Source,
        [string]$Destination,
        [string]$Description
    )
    
    Write-Host "📁 $Description..." -ForegroundColor Yellow
    
    if (Test-Path $Source) {
        try {
            # Создаем целевую директорию, если её нет
            $destDir = Split-Path $Destination -Parent
            if (-not (Test-Path $destDir)) {
                New-Item -ItemType Directory -Path $destDir -Force | Out-Null
            }
            
            # Копируем с перезаписью
            Copy-Item -Path $Source -Destination $Destination -Recurse -Force -ErrorAction SilentlyContinue
            Write-Host "   ✅ Успешно" -ForegroundColor Green
        }
        catch {
            Write-Host "   ⚠️  Ошибка при копировании: $_" -ForegroundColor Yellow
        }
    }
    else {
        Write-Host "   ℹ️  Источник не найден: $Source" -ForegroundColor Gray
    }
}

# Копируем контент
Write-Host "`n📁 Копирование контента..." -ForegroundColor Cyan

# Копируем посты
Safe-Copy -Source "test-content\content\post\*" -Destination "demo\content\post\" -Description "Тестовые посты"

# Копируем страницы
Safe-Copy -Source "test-content\content\page\*" -Destination "demo\content\page\" -Description "Страницы"

# Копируем категории
Safe-Copy -Source "test-content\content\categories\*" -Destination "demo\content\categories\" -Description "Категории"

# Копируем главную страницу
Safe-Copy -Source "test-content\content\_index.md" -Destination "demo\content\_index.md" -Description "Главная страница"

# Копируем данные
Write-Host "`n📊 Копирование данных..." -ForegroundColor Cyan
Safe-Copy -Source "test-content\data\*" -Destination "demo\data\" -Description "Данные сайта"

# Копируем конфигурацию (только если её нет)
Write-Host "`n⚙️  Копирование конфигурации..." -ForegroundColor Cyan
if (-not (Test-Path "demo\config.yaml")) {
    Safe-Copy -Source "test-content\config.yaml" -Destination "demo\config.yaml" -Description "Конфигурация сайта"
}
else {
    Write-Host "   ℹ️  Конфигурация уже существует, пропускаем..." -ForegroundColor Gray
}

# Создаем инструкцию
Write-Host "`n📝 Создание инструкции..." -ForegroundColor Cyan
$instructions = @"
# Тестовый контент

Этот контент был скопирован из папки `test-content\` и может быть использован для тестирования сайта.

## Что было добавлено:

### Контент
- 3 тестовые статьи в `content\post\`:
  1. Руководство по синтаксису Markdown
  2. Введение в Hugo
  3. Деплой Hugo сайта в Yandex Cloud
- Страница "О сайте" в `content\page\about\`
- 3 категории в `content\categories\`:
  1. Документация
  2. Разработка
  3. DevOps

### Данные
- Метаданные сайта в `data\site.yaml`
- Информация о команде в `data	eam.yaml`

### Конфигурация
- Базовая конфигурация в `config.yaml` (если её не было)

## Использование

1. Перейдите в папку demo:
   ```powershell
   cd demo
   ```

2. Запустите Hugo сервер:
   ```powershell
   hugo server
   ```

3. Откройте браузер по адресу: http://localhost:1313

4. Для деплоя обновите конфигурацию в `hugo.yaml` с реальными значениями.

## Примечания

- Это тестовый контент для демонстрации
- Для реального использования замените контент на актуальный
- Обновите конфигурацию с реальными параметрами
- Работает на Windows 10/11 с PowerShell
"@

Set-Content -Path "demo\TEST_CONTENT_README.md" -Value $instructions -Encoding UTF8
Write-Host "   ✅ Инструкция создана" -ForegroundColor Green

Write-Host "`n" + ("="*60) -ForegroundColor Cyan
Write-Host "✅ Тестовый контент успешно подготовлен!" -ForegroundColor Green
Write-Host "="*60 -ForegroundColor Cyan

Write-Host "`n📋 Инструкции для Windows:" -ForegroundColor Yellow
Write-Host "1. Запустите скрипт: .\Copy-TestContent.ps1" -ForegroundColor White
Write-Host "2. Перейдите в папку demo: cd demo" -ForegroundColor White
Write-Host "3. Запустите Hugo: hugo server" -ForegroundColor White
Write-Host "4. Откройте http://localhost:1313 в браузере" -ForegroundColor White

Write-Host "`n📄 Подробнее в demo\TEST_CONTENT_README.md" -ForegroundColor Cyan
Write-Host "`n💡 Для Linux/macOS используйте: ./copy-test-content.sh" -ForegroundColor Gray