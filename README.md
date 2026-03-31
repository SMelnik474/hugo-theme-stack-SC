![image](https://user-images.githubusercontent.com/5889006/190859441-141b5f81-8483-40d2-bd96-ebf85616a46d.png)

# Hugo Theme Stack с CI/CD для Yandex Cloud

[![SourceCraft CI/CD](https://img.shields.io/badge/SourceCraft-CI%2FCD-blue)](https://sourcecraft.dev)
[![Hugo](https://img.shields.io/badge/Hugo-0.157.0_extended-ff4088)](https://gohugo.io)
[![Yandex Cloud](https://img.shields.io/badge/Yandex_Cloud-Object_Storage-orange)](https://cloud.yandex.ru)

<img align="right" width="150" alt="logo" src="https://user-images.githubusercontent.com/5889006/190859553-5b229b4f-c476-4cbd-928f-890f5265ca4c.png">

Card-style Hugo theme designed for bloggers with automated CI/CD deployment to Yandex Cloud.

## 🚀 Быстрый старт

### Для Windows 10/11 (VSCode + Git + PowerShell):
```powershell
# 1. Установите необходимое ПО (см. ниже)
# 2. Скопируйте тестовый контент
.\setup-test-content.bat

# 3. Запустите Hugo сервер
cd demo
hugo server

# 4. Откройте в браузере
# http://localhost:1313
```

### Для Linux/macOS:
```bash
# 1. Установите необходимое ПО (см. ниже)
# 2. Скопируйте тестовый контент
chmod +x setup-test-content.sh
./setup-test-content.sh

# 3. Запустите Hugo сервер
cd demo
hugo server

# 4. Откройте в браузере
# http://localhost:1313
```

## 📦 Установка необходимого ПО

### Требуемые версии (соответствуют CI/CD конфигурации):

| Программа | Версия | Требования |
|-----------|---------|------------|
| **Hugo** | 0.157.0 extended | Обязательно extended версия |
| **Git** | 2.40+ | Для работы с репозиторием |
| **Go** | 1.25.5 | Для сборки тем (опционально) |
| **Node.js** | 24.12.0 | Для JavaScript зависимостей |
| **Dart Sass** | 1.97.1 | Для компиляции SCSS |

### Установка на Windows:

#### 1. Hugo Extended (обязательно!)
```powershell
# Способ 1: Через Chocolatey
choco install hugo-extended -version 0.157.0

# Способ 2: Вручную
# 1. Скачайте с https://github.com/gohugoio/hugo/releases/tag/v0.157.0
# 2. Выберите hugo_0.157.0_windows-amd64.zip (extended)
# 3. Распакуйте и добавьте в PATH

# Проверка установки
hugo version
# Должно быть: hugo v0.157.0+extended windows/amd64
```

#### 2. Git
```powershell
# Скачайте с https://git-scm.com/download/win
# Установите с опцией "Git Bash"
```

#### 3. Node.js (опционально)
```powershell
# Через Chocolatey
choco install nodejs-lts --version=24.12.0

# Или скачайте с https://nodejs.org/dist/v24.12.0/
```

#### 4. Go (опционально)
```powershell
# Через Chocolatey
choco install golang --version=1.25.5
```

### Установка на Linux (Ubuntu/Debian):

```bash
# 1. Hugo Extended
wget https://github.com/gohugoio/hugo/releases/download/v0.157.0/hugo_extended_0.157.0_linux-amd64.deb
sudo dpkg -i hugo_extended_0.157.0_linux-amd64.deb

# 2. Git
sudo apt-get update
sudo apt-get install git

# 3. Node.js
curl -fsSL https://deb.nodesource.com/setup_24.x | sudo -E bash -
sudo apt-get install -y nodejs

# 4. Go
wget https://go.dev/dl/go1.25.5.linux-amd64.tar.gz
sudo tar -C /usr/local -xzf go1.25.5.linux-amd64.tar.gz
echo 'export PATH=$PATH:/usr/local/go/bin' >> ~/.bashrc
source ~/.bashrc

# Проверка
hugo version
git --version
node --version
go version
```

### Установка на macOS:

```bash
# 1. Hugo Extended
brew install hugo

# Проверьте версию, если не 0.157.0:
brew uninstall hugo
brew install https://raw.githubusercontent.com/Homebrew/homebrew-core/685f6b7c3b5b7b2d6b2f64c9324e5e6c8f5a5a5c/Formula/hugo.rb

# 2. Git (уже установлен или через brew)
# brew install git

# 3. Node.js
brew install node@24

# 4. Go
brew install go@1.25

# Проверка
hugo version
```

## 📁 Структура проекта

```
├── .sourcecraft/           # Конфигурация SourceCraft CI/CD
│   └── ci.yaml           # Пайплайн деплоя в Yandex Cloud
├── demo/                  # Демо-сайт Hugo
│   ├── config/           # Конфигурация Hugo
│   ├── content/          # Контент сайта
│   ├── hugo.yaml         # Конфигурация деплоя
│   └── public/           # Сгенерированный сайт
├── test-content/         # Тестовый контент для быстрого старта
├── scripts/              # Вспомогательные скрипты
├── .gitmodules           # Ссылка на шаблон темы
├── copy-test-content.sh  # Bash скрипт (Linux/macOS)
├── Copy-TestContent.ps1  # PowerShell скрипт (Windows)
├── setup-test-content.*  # Скрипты-обёртки
├── INSTRUCTIONS.md       # Полные инструкции
└── QUICK_START.md       # Краткое руководство
```

## ⚙️ CI/CD Пайплайн

### Конфигурация (`.sourcecraft/ci.yaml`):
- **Триггер**: При пуше в ветку `main`
- **Проверка**: Hugo 0.157.0 extended
- **Аутентификация**: Сервисное подключение Yandex Cloud
- **Секреты**: Yandex Lockbox
- **Деплой**: Yandex Cloud Object Storage (S3)

### Этапы:
1. ✅ Проверка версий зависимостей
2. 🔐 Аутентификация в Yandex Cloud
3. 📦 Получение ключей S3 из Lockbox
4. 🏗️ Сборка статического сайта
5. 🚀 Загрузка в Object Storage

## 🔧 Настройка для разработки

### 1. Клонирование и настройка:
```bash
git clone <репозиторий>
cd hugo-theme-stack

# Копирование тестового контента
# Для Windows:
.\setup-test-content.bat

# Для Linux/macOS:
chmod +x setup-test-content.sh
./setup-test-content.sh
```

### 2. Локальная разработка:
```bash
cd demo

# Запуск сервера разработки
hugo server -D

# Сборка для production
hugo --minify

# Создание нового поста
hugo new post/мой-новый-пост.md
```

### 3. Структура контента:
```bash
demo/content/
├── post/          # Статьи (посты)
├── page/          # Страницы
├── categories/    # Категории
└── _index.md     # Главная страница
```

## 🚀 Деплой в Yandex Cloud

### Предварительные требования:
1. **Аккаунт Yandex Cloud** с доступом к:
   - Object Storage
   - Lockbox
   - IAM
2. **Сервисный аккаунт** с ролями:
   - `storage.editor`
   - `lockbox.payloadViewer`
   - `iam.serviceAccounts.user`
3. **Бакет** в Object Storage
4. **Секрет** в Lockbox с ключами S3

### Настройка:
1. **Обновите конфигурацию** в `demo/hugo.yaml`:
   ```yaml
   baseURL: "https://ВАШ_ДОМЕН/"
   deployment:
     targets:
       - name: "production"
         URL: "s3://ВАШ_БАКЕТ?region=ru-central1"
   ```

2. **Создайте сервисное подключение** в SourceCraft:
   - Организация → Настройки → Сервисные подключения
   - Имя: `default-service-connection`
   - Выберите репозиторий и сервисный аккаунт

3. **Запустите деплой**:
   ```bash
   git add .
   git commit -m "Подготовка к деплою"
   git push origin main
   ```

## Quickstart (Оригинальная документация темы)

Use this template: [CaiJimmy/hugo-theme-stack-starter](https://github.com/CaiJimmy/hugo-theme-stack-starter)

## Demo

Check [demo.stack.cai.im](https://demo.stack.cai.im)

## Documentation

- [English](https://stack.cai.im)
- [中文](https://stack.cai.im/zh)

## 🐛 Устранение неполадок

### Проблема: Hugo не extended версия
```
❌ ОШИБКА: Не extended версия Hugo! Требуется extended версия
```
**Решение:** Установите Hugo extended версию 0.157.0

### Проблема: Скрипты не запускаются на Windows
```
.\setup-test-content.bat : Не удается загрузить файл...
```
**Решение:** Запустите PowerShell от администратора:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
.\Copy-TestContent.ps1
```

### Проблема: Отсутствуют зависимости
```
Error: Dart Sass not found
```
**Решение:** Установите Dart Sass 1.97.1 или обновите тему

### Проблема: CI/CD пайплайн не запускается
**Решение:** Проверьте:
1. Ветка `main` существует и дефолтная
2. Сервисное подключение настроено
3. Секреты в Lockbox созданы
4. Домен в конфигурации указан правильно

## 📚 Полезные ссылки

- [Документация Hugo](https://gohugo.io/documentation/)
- [Тема Stack](https://stack.cai.im/)
- [SourceCraft CI/CD](https://sourcecraft.dev/portal/docs/ru/sourcecraft/tutorials/ci-cd-sourcecraft-github-actions)
- [Yandex Cloud Object Storage](https://cloud.yandex.ru/docs/storage/)
- [Yandex Lockbox](https://cloud.yandex.ru/docs/lockbox/)

## Copyright

**Licensed under the GNU General Public License v3.0**

Please do not remove the "*Theme Stack designed by Jimmy*" text and link.

If you want to port this theme to another blogging platform, please let me know🙏.

## 📄 Лицензии

- **Тема Hugo Stack**: [GPL-3.0](LICENSE)
- **Тестовый контент**: Для демонстрационных целей
- **Конфигурации и скрипты**: MIT-совместимые

## 🤝 Участие в разработке

1. Форкните репозиторий
2. Создайте ветку для фичи (`git checkout -b feature/amazing-feature`)
3. Зафиксируйте изменения (`git commit -m 'Add amazing feature'`)
4. Запушьте ветку (`git push origin feature/amazing-feature`)
5. Создайте Pull Request

## 📞 Поддержка

- **Проблемы с установкой**: Проверьте версии ПО
- **Проблемы с CI/CD**: Проверьте конфигурацию в `.sourcecraft/ci.yaml`
- **Проблемы с деплоем**: Проверьте настройки Yandex Cloud

---

**💡 Важно**: Все конфигурации CI/CD используют конкретные версии ПО. Убедитесь, что локальные версии соответствуют указанным в `.sourcecraft/ci.yaml`.