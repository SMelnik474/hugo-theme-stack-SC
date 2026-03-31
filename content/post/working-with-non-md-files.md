---
title: "Работа с файлами не-Markdown форматов"
date: 2025-01-21
draft: false
categories: ["Руководства"]
tags: ["hugo", "файлы", "конвертация"]
---

## Как работать с документами не в Markdown

В Hugo можно работать с любыми типами файлов. Вот основные подходы:

### 1. Ссылка на статический файл

Если у вас есть PDF, DOCX, XLSX или другие файлы, положите их в `static/`:

```
static/
└── files/
    ├── document.pdf
    ├── presentation.pptx
    └── spreadsheet.xlsx
```

Ссылка в статье:

[Скачать PDF-документ](/files/document.pdf)

### 2. Конвертация в Markdown

Для лучшей интеграции с темой конвертируйте документы в Markdown:

**Исходник:** `document.docx` → **Результат:** `document.md`

После конвертации создайте папку для статьи:

```
content/post/working-with-docs/
├── index.md          (основной файл в Markdown)
├── document.pdf      (оригинал для скачивания)
└── images/
    └── screenshot.png
```

### 3. Встраивание медиа

Изображения, аудио и видео можно встраивать прямо в Markdown:

![Скриншот](/files/screenshot.png)

### 4. Примеры файлов для скачивания

- 📄 [Документ PDF](/files/document.pdf)
- 📊 [Таблица Excel](/files/spreadsheet.xlsx)
- 📽️ [Презентация](/files/presentation.pptx)

## Заключение

Используйте подход, который лучше всего подходит для ваших задач. Для публикации контента в блоге рекомендуется конвертация в Markdown.