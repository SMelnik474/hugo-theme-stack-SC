---
title: Деплой Hugo сайта в Yandex Cloud
date: 2024-01-25
description: Пошаговое руководство по настройке деплоя статического сайта Hugo в Yandex Cloud Object Storage.
tags:
    - yandex-cloud
    - деплой
    - ci-cd
    - s3
categories:
    - DevOps
---

В этой статье мы рассмотрим процесс настройки автоматического деплоя статического сайта Hugo в Yandex Cloud Object Storage с использованием SourceCraft CI/CD.

<!--more-->

## Архитектура решения

Наша архитектура деплоя состоит из следующих компонентов:

1. **SourceCraft** — платформа для хранения кода и CI/CD
2. **Hugo** — генератор статических сайтов
3. **Yandex Cloud Object Storage** — хранение статических файлов
4. **Yandex Lockbox** — безопасное хранение секретов
5. **SourceCraft CI** — автоматизация сборки и деплоя

## Настройка Yandex Cloud

### 1. Создание бакета Object Storage

```bash
# Создание бакета
yc storage bucket create \\n  --name my-hugo-site-bucket \\n  --default-storage-class standard \\n  --max-size 10737418240  # 10 GB

# Настройка публичного доступа
yc storage bucket update my-hugo-site-bucket \\n  --public-read \\n  --public-list
```

### 2. Создание сервисного аккаунта

```bash
# Создание сервисного аккаунта
yc iam service-account create \\n  --name hugo-deploy-sa \\n  --description "Service account for Hugo deployment"

# Назначение ролей
YC_SA_ID=$(yc iam service-account get hugo-deploy-sa --format json | jq -r .id)

# Роль для работы с Object Storage
yc resource-manager folder add-access-binding <folder-id> \\n  --role storage.editor \\n  --subject serviceAccount:$YC_SA_ID

# Роль для работы с Lockbox
yc resource-manager folder add-access-binding <folder-id> \\n  --role lockbox.payloadViewer \\n  --subject serviceAccount:$YC_SA_ID
```

### 3. Создание секрета в Lockbox

```bash
# Создание ключей доступа S3
ACCESS_KEY=$(yc iam access-key create \\n  --service-account-name hugo-deploy-sa \\n  --format json | jq -r .access_key.key_id)

SECRET_KEY=$(yc iam access-key create \\n  --service-account-name hugo-deploy-sa \\n  --format json | jq -r .secret)

# Создание секрета в Lockbox
yc lockbox secret create \\n  --name hugo-site-credentials \\n  --description "S3 credentials for Hugo site deployment" \\n  --payload '[{"key": "access_key", "text_value": "'$ACCESS_KEY'"}, {"key": "secret_key", "text_value": "'$SECRET_KEY'"}]' \\n  --labels domain-name=my-site-example-com
```

## Настройка SourceCraft CI

### Конфигурация .sourcecraft/ci.yaml

Мы создали конфигурацию CI/CD, которая:

1. **Проверяет версию Hugo** — убеждается, что используется Hugo 0.157.0 extended
2. **Получает IAM-токен** — аутентифицируется в Yandex Cloud
3. **Извлекает ключи S3** — получает credentials из Lockbox
4. **Инициализирует submodules** — загружает тему Hugo
5. **Собирает и деплоит сайт** — создаёт статический сайт и загружает в S3

### Конфигурация hugo.yaml

```yaml
deployment:
  targets:
    - name: "production"
      URL: "s3://my-hugo-site-bucket?region=ru-central1&s3ForcePathStyle=true"
```

## Процесс деплоя

### 1. Автоматический триггер

При пуше в ветку `main` автоматически запускается workflow:

```yaml
on:
  push:
    - workflows: hugo-deploy
      filter:
        branches: main
```

### 2. Получение токена доступа

```yaml
- name: get-iam-token
  env:
    ID_TOKEN: ${{ tokens.SERVICE_CONNECTION.id_token }}
    YC_SA_ID: ${{ tokens.SERVICE_CONNECTION.service_account_id }}
  image: cr.yandex/sourcecraft/yc-iam:latest
```

### 3. Извлечение ключей S3

```yaml
- name: get-s3-keys
  image: cr.yandex/sourcecraft/yc-cli:latest
  env:
    YC_IAM_TOKEN: ${{ cubes.get-iam-token.outputs.IAM_TOKEN }}
    YC_FOLDER_ID: ${{ tokens.SERVICE_CONNECTION.folder_id }}
  script: |
    # Извлечение ключей из Lockbox
    echo "S3_ACCESS_KEY_ID=$(yc lockbox payload get --id $SECRET_ID --key access_key)" >> $SOURCECRAFT_OUTPUT
    echo "S3_SECRET_ACCESS_KEY=$(yc lockbox payload get --id $SECRET_ID --key secret_key)" >> $SOURCECRAFT_OUTPUT
```

### 4. Сборка и деплой

```yaml
- name: hugo-deploy
  image: docker.io/hugomods/hugo:0.157.0
  env:
    AWS_ACCESS_KEY_ID: ${{ cubes.get-s3-keys.outputs.S3_ACCESS_KEY_ID }}
    AWS_SECRET_ACCESS_KEY: ${{ cubes.get-s3-keys.outputs.S3_SECRET_ACCESS_KEY }}
  script: |
    hugo build
    hugo deploy --target production
```

## Преимущества решения

1. **Полная автоматизация** — деплой происходит автоматически при изменении кода
2. **Безопасность** — ключи доступа хранятся в Lockbox, а не в коде
3. **Масштабируемость** — Object Storage легко масштабируется под любую нагрузку
4. **Экономичность** — платите только за фактически использованное хранилище и трафик
5. **Высокая доступность** — данные реплицируются в нескольких зонах доступности

## Заключение

Настроенный пайплайн CI/CD позволяет автоматически развертывать статические сайты Hugo в Yandex Cloud с минимальными усилиями. Решение безопасно, масштабируемо и экономически эффективно.