# Мой сайт на Hugo с темой Stack

[![SourceCraft CI/CD](https://img.shields.io/badge/SourceCraft-CI%2FCD-blue)](https://sourcecraft.dev)
[![Hugo](https://img.shields.io/badge/Hugo-0.157.0_extended-ff4088)](https://gohugo.io)
[![Yandex Cloud](https://img.shields.io/badge/Yandex_Cloud-Object_Storage-orange)](https://cloud.yandex.ru)

**Автор:** Світлана Мельник <melnik.svitlan@yandex.ru>  
**GitHub:** [SMelnik474](https://github.com/SMelnik474)

Статический сайт на Hugo с автоматическим деплоем в Yandex Cloud Object Storage через SourceCraft CI/CD.

## 🎯 Особенности проекта

### ✅ Стабильность и воспроизводимость:
- **Локальная тема** - тема Stack включена в проект (папка `themes/stack`)
- **Фиксированные версии** - Hugo 0.157.0 extended, Go 1.25.5
- **Независимость** - нет внешних зависимостей через git submodules
- **Воспроизводимые сборки** - одинаковый результат локально и в CI/CD

### ✅ Автоматизация:
- **CI/CD пайплайн** - автоматический деплой при пуше в ветку `main`
- **Yandex Cloud интеграция** - Object Storage + Lockbox + IAM
- **Безопасность** - ключи хранятся в Yandex Lockbox
- **CDN готовность** - домен третьего уровня для Yandex Cloud CDN

### ✅ Оптимизация:
- **Закрытый бакет** - Object Storage закрыт для публичного доступа
- **CDN через CNAME** - `myHugo.my-site.ru` → Yandex Cloud CDN
- **Минимизация** - Hugo сборка с флагом `--minify`
- **Кэширование** - настройки кэширования в конфигурации

## 📁 Структура проекта

```
├── .sourcecraft/ci.yaml          # Конфигурация CI/CD пайплайна
├── content/                      # Контент сайта
│   ├── posts/                   # Статьи (посты)
│   └── pages/                   # Страницы
├── data/                        # Данные сайта
├── themes/stack/                # Локальная копия темы Stack
│   ├── archetypes/             # Шаблоны контента
│   ├── assets/                 # Ресурсы (SCSS, JS)
│   ├── layouts/                # HTML шаблоны
│   ├── i18n/                   # Локализация
│   ├── images/                 # Изображения темы
│   └── theme.toml              # Метаданные темы
├── hugo.yaml                    # Основная конфигурация Hugo
├── .gitignore                   # Игнорируемые файлы
└── README.md                    # Эта документация
```

## 🚀 Быстрый старт

### 1. Установка необходимого ПО

#### Hugo 0.157.0 extended (обязательно!):
```powershell
# Windows (Chocolatey)
choco install hugo-extended -version 0.157.0

# Linux (Ubuntu/Debian)
wget https://github.com/gohugoio/hugo/releases/download/v0.157.0/hugo_extended_0.157.0_linux-amd64.deb
sudo dpkg -i hugo_extended_0.157.0_linux-amd64.deb

# macOS (Homebrew)
brew install hugo
# Проверьте версию: hugo version
# Должно быть: hugo v0.157.0+extended
```

#### Git (для работы с репозиторием):
- [Скачать Git](https://git-scm.com/download/)

### 2. Локальная разработка

```bash
# Клонирование репозитория
git clone <ваш-репозиторий>
cd hugo-theme-stack

# Запуск сервера разработки
hugo server

# Открыть в браузере: http://localhost:1313
```

### 3. Создание контента

```bash
# Новая статья
hugo new posts/моя-новая-статья.md

# Новая страница
hugo new pages/о-сайте.md
```

## ⚙️ Настройка деплоя в Yandex Cloud

### 1. Подготовка Yandex Cloud ресурсов:

#### Создание сервисного аккаунта:
```bash
yc iam service-account create --name hugo-deploy-sa
```

#### Назначение ролей:
```bash
# Object Storage
yc resource-manager folder add-access-binding <folder-id> \
  --role storage.editor \
  --subject serviceAccount:<service-account-id>

# Lockbox
yc resource-manager folder add-access-binding <folder-id> \
  --role lockbox.payloadViewer \
  --subject serviceAccount:<service-account-id>

# IAM (федерация)
yc resource-manager folder add-access-binding <folder-id> \
  --role iam.serviceAccounts.user \
  --subject serviceAccount:<service-account-id>
```

#### Создание бакета Object Storage:
```bash
yc storage bucket create \
  --name my-hugo-bucket \
  --default-storage-class standard \
  --max-size 10737418240  # 10 GB
```

#### Создание секрета в Lockbox:
```bash
# Создание ключей доступа
ACCESS_KEY=$(yc iam access-key create \
  --service-account-name hugo-deploy-sa \
  --format json | jq -r .access_key.key_id)

SECRET_KEY=$(yc iam access-key create \
  --service-account-name hugo-deploy-sa \
  --format json | jq -r .secret)

# Создание секрета
yc lockbox secret create \
  --name hugo-site-credentials \
  --payload '[{"key": "access_key", "text_value": "'$ACCESS_KEY'"}, {"key": "secret_key", "text_value": "'$SECRET_KEY'"}]' \
  --labels domain-name=myHugo-my-site-ru
```

### 2. Настройка домена:
- Домен: `myHugo.my-site.ru` (третьего уровня)
- CNAME запись: `myHugo.my-site.ru` → CDN Yandex Cloud
- В Yandex Cloud: создать CDN ресурс для бакета

### 3. Создание сервисного подключения в SourceCraft:
1. Организация → Настройки → Сервисные подключения
2. Создать новое подключение: `default-service-connection`
3. Выбрать репозиторий: `hugo-theme-stack`
4. Выбрать каталог и сервисный аккаунт Yandex Cloud

### 4. Обновление конфигурации:

В файле `hugo.yaml` заменить:
```yaml
baseURL: "https://myHugo.my-site.ru/"

deployment:
  targets:
    - name: "production"
      URL: "s3://my-hugo-bucket?region=ru-central1&s3ForcePathStyle=true"
      cloudFrontDistributionID: <<YOUR_CLOUDFRONT_DISTRIBUTION_ID>>
```

## 🔧 CI/CD Пайплайн

### Триггеры:
- При пуше в ветку `main`
- Ручной запуск через SourceCraft

### Этапы:
1. **Проверка версий** - Hugo 0.157.0 extended
2. **Аутентификация** - через сервисное подключение Yandex Cloud
3. **Получение секретов** - ключи S3 из Yandex Lockbox
4. **Сборка** - Hugo с локальной темой
5. **Деплой** - в Yandex Cloud Object Storage

### Конфигурация: `.sourcecraft/ci.yaml`

## 📝 Управление контентом

### Структура контента:
- `content/posts/` - статьи (посты) в формате Markdown
- `content/pages/` - статические страницы
- `data/` - YAML/JSON файлы с данными

### Формат файлов контента:
```markdown
---
title: "Заголовок статьи"
date: 2024-03-31
description: "Краткое описание"
tags: ["тег1", "тег2"]
categories: ["Категория"]
draft: false
---

Содержание статьи в Markdown...
```

### RSS/Atom фиды:
- Автоматически генерируются Hugo
- Доступны по адресам:
  - `/index.xml` (RSS)
  - `/posts/index.xml` (RSS статей)
  - `/categories/категория/index.xml` (RSS по категориям)

## 🐛 Устранение неполадок

### Проблема: Hugo не extended версия
```
❌ ОШИБКА: Не extended версия Hugo!
```
**Решение:** Установите Hugo extended версию 0.157.0

### Проблема: Сборка не работает
```
Error: Dart Sass not found
```
**Решение:** Тема использует локальный Sass, проблем быть не должно

### Проблема: CI/CD не запускается
**Решение:** Проверьте:
1. Сервисное подключение создано
2. Секреты в Lockbox существуют
3. Домен в конфигурации указан правильно

### Проблема: Деплой не работает
**Решение:** Проверьте:
1. Бакет Object Storage существует
2. Ключи доступа в Lockbox корректны
3. CDN ресурс в Yandex Cloud настроен

## 📄 Лицензии

- **Тема Hugo Stack**: GPL-3.0 (включена локально)
- **Конфигурации и скрипты**: MIT
- **Контент**: Авторские права Світлана Мельник

## 🔗 Полезные ссылки

- [Документация Hugo](https://gohugo.io/documentation/)
- [Тема Stack](https://stack.cai.im/)
- [SourceCraft CI/CD](https://sourcecraft.dev/portal/docs/ru/sourcecraft/tutorials/ci-cd-sourcecraft-github-actions)
- [Yandex Cloud Object Storage](https://cloud.yandex.ru/docs/storage/)
- [Yandex Cloud CDN](https://cloud.yandex.ru/docs/cdn/)

## 📞 Контакты

**Автор:** Світлана Мельник  
**Email:** melnik.svitlan@yandex.ru  
**GitHub:** [SMelnik474](https://github.com/SMelnik474)

---

**💡 Важно:** Все версии зафиксированы для воспроизводимости.  
При обновлении проверяйте совместимость с локальной темой в `themes/stack/`.