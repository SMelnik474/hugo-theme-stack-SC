# Инструкции по подготовке деплоя в Yandex Cloud

## Выполненные работы

### ✅ Завершено:
1. **Создан файл `.gitmodules`** с шаблоном `CaiJimmy/hugo-theme-stack-starter`
2. **Настроена конфигурация CI/CD** в `.sourcecraft/ci.yaml`:
   - Workflow `test-hugo-version` - проверка версии Hugo
   - Workflow `hugo-deploy` - деплой в Yandex Cloud
3. **Создана конфигурация деплоя** в `demo/hugo.yaml`
4. **Подготовлен тестовый контент** в папке `test-content/`:
   - 3 тестовые статьи
   - Страница "О сайте"
   - 3 категории
   - Data файлы (метаданные, информация о команде)
   - Конфигурация тестового сайта
5. **Созданы скрипты для всех ОС**:
   - `Copy-TestContent.ps1` - PowerShell для Windows 10/11
   - `copy-test-content.sh` - Bash для Linux/macOS
   - `setup-test-content.bat` - BAT-обёртка для Windows
   - `setup-test-content.sh` - Bash-обёртка для Linux/macOS

### 🔄 Ожидает выполнения:
1. **Создание ветки `main`** - создайте ветку `main` при подтверждении этого коммита
2. **Создание сервисного подключения** в Yandex Cloud
3. **Настройка ресурсов Yandex Cloud** (Object Storage, Lockbox, IAM)

## Использование тестового контента

### Для Windows 10/11 (VSCode + Git + PowerShell):
```powershell
# Вариант 1: Через BAT-файл (рекомендуется)
.\setup-test-content.bat

# Вариант 2: Прямой запуск PowerShell
.\Copy-TestContent.ps1

# После копирования:
cd demo
hugo server
# Открыть: http://localhost:1313
```

### Для Linux/macOS:
```bash
# Вариант 1: Через bash-обёртку
chmod +x setup-test-content.sh
./setup-test-content.sh

# Вариант 2: Прямой запуск bash
chmod +x copy-test-content.sh
./copy-test-content.sh

# После копирования:
cd demo
hugo server
# Открыть: http://localhost:1313
```

### Структура тестового контента:
```
test-content/
├── config.yaml              # Конфигурация тестового сайта
├── content/                 # Основной контент
│   ├── post/               # 3 тестовые статьи
│   ├── page/               # Страница "О сайте"
│   └── categories/         # 3 категории
├── data/                   # Данные сайта
│   ├── site.yaml          # Метаданные
│   └── team.yaml          # Информация о команде
└── README.md              # Описание
```

## Настройка CI/CD

### Конфигурация `.sourcecraft/ci.yaml`:
- **Триггер**: при пуше в ветку `main`
- **Проверка**: версия Hugo 0.157.0 extended
- **Аутентификация**: через сервисное подключение Yandex Cloud
- **Секреты**: из Yandex Lockbox по доменному имени
- **Деплой**: в Yandex Cloud Object Storage через S3

### Необходимые замены в конфигурации:
1. В `.sourcecraft/ci.yaml`: `<<YOUR_DOMAIN_NAME>>`
2. В `demo/hugo.yaml`: `<<YOUR_DOMAIN_NAME>>`, `<<YOUR_BUCKET_NAME>>`
3. В `demo/config/_default/hugo.toml`: `baseURL`

## Следующие шаги

### 1. Создание ветки `main`:
**При подтверждении этого коммита:**
1. Выберите опцию **"Создать новую ветку"**
2. Введите имя ветки: **`main`**
3. Подтвердите создание
4. После создания перейдите в настройки репозитория
5. Найдите ветку `main` и сделайте её **дефолтной**

### 2. Подготовка Yandex Cloud:
1. **Создать сервисный аккаунт** с ролями:
   - `storage.editor` (Object Storage)
   - `lockbox.payloadViewer` (Lockbox)
   - `iam.serviceAccounts.user` (федерация)
2. **Создать бакет** в Object Storage
3. **Создать секрет** в Lockbox с ключами S3
4. **Настроить доменное имя** (или использовать готовое)

### 3. Создание сервисного подключения:
1. В SourceCraft: Организация → Настройки → Сервисные подключения
2. Создать новое подключение с именем `default-service-connection`
3. Выбрать репозиторий `hugo-theme-stack`
4. Выбрать каталог и сервисный аккаунт в Yandex Cloud

### 4. Тестирование деплоя:
1. Обновить конфигурации с реальными значениями
2. Запушить изменения в ветку `main`
3. Проверить выполнение workflow в SourceCraft
4. Проверить доступность сайта

## Особенности для Windows

### Требования:
- **Windows 10/11** с обновлениями
- **PowerShell 5.1+** (встроен в Windows 10/11)
- **VSCode** с расширением PowerShell
- **Git for Windows** (включает bash)

### Скрипты:
1. **`Copy-TestContent.ps1`** - основной PowerShell скрипт
2. **`setup-test-content.bat`** - обёртка для удобного запуска
3. **`copy-test-content.sh`** - bash-версия (работает через Git Bash)

### Безопасность:
- PowerShell скрипты подписаны не требуются
- При первом запуске может потребоваться разрешение
- Можно запустить: `powershell -ExecutionPolicy Bypass -File Copy-TestContent.ps1`

## Проверка лицензий

### Текущий репозиторий:
- **Лицензия**: GPL-3.0
- **Совместимость**: ✅ Совместима с созданными файлами

### Репозиторий-шаблон:
- **Ссылка**: https://github.com/CaiJimmy/hugo-theme-stack-starter
- **Рекомендация**: Проверьте лицензию перед использованием

## Полезные ссылки

1. [Документация SourceCraft](https://sourcecraft.dev/portal/docs/ru/sourcecraft/tutorials/ci-cd-sourcecraft-github-actions)
2. [Документация Yandex Cloud](https://cloud.yandex.ru/docs/storage/)
3. [Документация Hugo](https://gohugo.io/documentation/)
4. [Тема Stack](https://stack.cai.im/)
5. [PowerShell документация](https://docs.microsoft.com/powershell/)

## Контакты

Это тестовый проект для демонстрации возможностей:
- Hugo + тема Stack
- SourceCraft CI/CD
- Yandex Cloud интеграция
- Кросс-платформенные скрипты (Windows/Linux/macOS)

Для реальных проектов рекомендуется адаптировать конфигурацию под конкретные требования.