@echo off
REM Бат-файл для настройки тестового контента на Windows
REM Автоматически определяет, какой скрипт запускать

echo ========================================
echo  Настройка тестового контента для Hugo
echo ========================================
echo.

REM Проверяем, установлен ли PowerShell
where powershell >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ PowerShell не найден!
    echo Установите PowerShell для Windows
    pause
    exit /b 1
)

REM Проверяем версию PowerShell
for /f "tokens=2 delims= " %%i in ('powershell -Command "$PSVersionTable.PSVersion.Major"') do set PS_VERSION=%%i

if "%PS_VERSION%" LSS "5" (
    echo ⚠️  Обнаружен PowerShell версии %PS_VERSION%
    echo Рекомендуется использовать PowerShell 5.1 или выше
    echo.
)

echo 🔍 Определение ОС...
echo.

REM Запускаем PowerShell скрипт
echo 🚀 Запуск PowerShell скрипта...
echo.

powershell -ExecutionPolicy Bypass -File "%~dp0Copy-TestContent.ps1"

if %errorlevel% neq 0 (
    echo.
    echo ❌ Ошибка при выполнении скрипта!
    echo.
    echo 💡 Альтернативные варианты:
    echo 1. Запустите PowerShell от имени администратора
    echo 2. Выполните: powershell -ExecutionPolicy Bypass -File Copy-TestContent.ps1
    echo 3. Или запустите вручную: .\Copy-TestContent.ps1
) else (
    echo.
    echo ✅ Настройка завершена успешно!
)

echo.
pause