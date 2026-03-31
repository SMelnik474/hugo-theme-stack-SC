# Руководство по работе с контентом

## Структура папок

```
content/
├── _index.md          # Главная страница
├── drafts/            # Черновики статей (не публикуются)
│   └── article.md
├── post/              # Опубликованные статьи
│   └── my-post.md
└── pages/             # Дополнительные страницы
    └── about.md

static/               # Статические файлы (доступны как есть)
├── files/            # Документы PDF, DOCX, XLSX и т.д.
├── images/           # Изображения
└── uploads/          # Загружаемые медиафайлы
```

## 1. Черновики статей

### Создание черновика

1. Создайте файл в `content/drafts/` или `content/post/`
2. Добавьте `draft: true` в frontmatter:

```yaml
---
title: "Название статьи"
date: 2025-01-15
draft: true
categories: ["Категория"]
tags: ["тег1", "тег2"]
---
```

3. Черновик **не будет** публиковаться, пока `draft: true`

### Обработка черновиков

- Все черновики храните в `content/drafts/`
- Когда статья готова к публикации:
  - Перенесите в `content/post/` (или оставьте в `drafts/` и измените `draft: false`)
  - Заполните все обязательные поля frontmatter
  - Проверьте ссылки на изображения

## 2. Работа с файлами не-Markdown форматов

### Подход A: Статические файлы (для скачивания)

1. Положите файлы в `static/files/`:

```
static/files/
├── document.pdf
├── presentation.pptx
└── data.xlsx
```

2. Ссылка в Markdown:

```markdown
[Скачать PDF](/files/document.pdf)
```

### Подход B: Конвертация в Markdown (рекомендуется)

**Исходник:** `document.docx` → **Результат:** `article.md`

#### Конвертация:

- **Pandoc:** `pandoc input.docx -o output.md`
- **Онлайн-конвертеры:** поищите "docx to markdown converter"
- **VS Code:** расширение "Markdown Preview Enhanced"

#### Структура после конвертации:

```
content/post/my-article/
├── index.md          # Основной контент в Markdown
├── document.pdf      # Оригинал для скачивания (опционально)
└── images/           # Изображения из документа
    ├── figure1.png
    └── figure2.jpg
```

#### Ссылки на изображения:

```markdown
![Описание изображения](/my-article/images/figure1.png)
```

### Подход C: Встраивание медиа

Изображения можно встраивать прямо в Markdown:

```markdown
![Альтернативный текст](/files/image.png)
```

Аудио и видео (если поддерживается темой):

```markdown
{{< audio src="/files/audio.mp3" >}}
{{< video src="/files/video.mp4" >}}
```

## 3. Frontmatter (YAML-заголовок)

Обязательные поля для статьи:

```yaml
---
title: "Название статьи"      # Обязательно
date: 2025-01-15             # Обязательно (YYYY-MM-DD)
draft: false                 # false для публикации
categories: ["Блог"]         # Категории (папки)
tags: ["hugo", "тема"]       # Теги
---
```

Опциональные поля:

```yaml
description: "Краткое описание для SEO"
image: "preview.jpg"         # Изображение для карточки
author: "Имя автора"
readingTime: 5               # Время чтения в минутах
```

## 4. Проверка перед публикацией

1. **Локальный запуск:** `hugo server`
2. **Проверьте:**
   - Отображение статьи по адресу `http://localhost:1313/post/your-article/`
   - Изображения загружаются
   - Ссылки работают
   - Нет ошибок в консоли браузера
3. **Поиск черновиков:** Убедитесь, что `draft: true` только у незавершённых работ

## 5. Публикация

1. Добавьте файлы в git: `git add content/ static/`
2. Создайте коммит: `git commit -m "feat: добавлена статья ..."`
3. Отправьте на sourcecraft: `git push origin main1`

## Вопросы?

- Папка `drafts/` уже создана
- Папка `static/files/` готова для документов
- Примеры статей: `content/post/test-post.md` и `content/post/working-with-non-md-files.md`