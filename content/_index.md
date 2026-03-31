---
title: "Главная"
---

# Добро пожаловать в Stack Theme

Это тестовая главная страница для проверки работы Hugo темы Stack.

## О теме

Stack - это современная карточная тема для Hugo, разработанная для блогеров.

### Особенности:

- Адаптивный дизайн
- Поддержка тёмной темы
- Быстрый поиск
- Поддержка математики
- Интеграция с комментариями

## Последние статьи

{% assign sorted_posts = site.Pages | where: "Type" "posts" | sort "Date" | reverse | first: 5 %}

{% for post in sorted_posts %}
- [{{ post.Title }}]({{ post.RelPermalink }}) - {{ post.Date.Format "02 Jan 2006" }}
{% endfor %}