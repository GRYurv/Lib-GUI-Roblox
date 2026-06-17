# Публикация ALibRoblox на GitHub

Пошаговая инструкция для выкладки проекта и использования через `HttpGet`.

---

## Шаг 1. Создайте репозиторий на GitHub

1. Откройте [github.com/new](https://github.com/new)
2. **Repository name:** `ALibRoblox`
3. **Description:** `GUI library for Roblox executors and Studio`
4. Выберите **Public** (обязательно для raw.githubusercontent.com без токена)
5. **Не** добавляйте README, .gitignore или License — они уже есть в проекте
6. Нажмите **Create repository**

---

## Шаг 2. Инициализируйте Git локально

Откройте терминал в папке `c:\ALibRoblox`:

```powershell
cd c:\ALibRoblox

git init
git add .
git commit -m "Initial release: ALibRoblox GUI library v1.0.0"
```

---

## Шаг 3. Привяжите remote и отправьте код

Замените `YOUR_USERNAME` на ваш логин GitHub:

```powershell
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/ALibRoblox.git
git push -u origin main
```

При первом push GitHub может запросить авторизацию (браузер или Personal Access Token).

### Альтернатива: GitHub CLI

Если установлен [GitHub CLI](https://cli.github.com/):

```powershell
gh auth login
gh repo create ALibRoblox --public --source=. --remote=origin --push
```

---

## Шаг 4. Проверьте raw-URL

После push откройте в браузере:

```
https://raw.githubusercontent.com/YOUR_USERNAME/ALibRoblox/main/Library.lua
```

Должен отображаться исходный код библиотеки (не HTML-страница с 404).

---

## Шаг 5. Обновите URL в скриптах

### В executor-скриптах

```lua
local Library = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/YOUR_USERNAME/ALibRoblox/main/Library.lua"
))()
```

### В examples/Demo.lua

Замените `YOUR_RAW_URL` на тот же URL (без `/Library.lua` в конце, если используете полный путь к файлу).

---

## Шаг 6. Оформите репозиторий (рекомендуется)

### Topics (настройки репозитория → Topics)

```
roblox
luau
gui
executor
roblox-library
```

### Описание репозитория

```
Single-file Luau GUI library for Roblox. Tabs, themes, config, search, notifications.
```

### Releases (опционально)

1. GitHub → **Releases** → **Create a new release**
2. Tag: `v1.0.0`
3. Title: `ALibRoblox v1.0.0`
4. Прикрепите `Library.lua` как asset (опционально)

Для релизов URL будет:

```
https://github.com/YOUR_USERNAME/ALibRoblox/releases/download/v1.0.0/Library.lua
```

> Для `HttpGet` чаще используют **raw** URL из ветки `main` — он всегда указывает на последнюю версию.

---

## Обновление библиотеки

После изменений:

```powershell
git add .
git commit -m "Описание изменений"
git push
```

Пользователи с `HttpGet` на ветку `main` получат обновление при следующей загрузке.

---

## Структура репозитория

```
ALibRoblox/
├── Library.lua           # основной файл (для HttpGet)
├── README.md             # главная страница (EN)
├── LICENSE               # MIT
├── .gitignore
├── docs/
│   ├── README.ru.md      # руководство (RU)
│   ├── API.md            # API (EN)
│   └── PUBLISHING.md     # эта инструкция
└── examples/
    └── Demo.lua          # демо-скрипт
```

---

## Частые ошибки

| Проблема | Решение |
|----------|---------|
| 404 на raw URL | Репозиторий приватный → сделайте Public |
| 404 на raw URL | Неверная ветка → используйте `main` |
| HttpGet blocked | Включите HttpGet в настройках executor |
| Старый код загружается | Executor кэширует — перезапустите или смените URL |

---

## Безопасность

- Не храните токены и ключи в репозитории
- Публичный репозиторий виден всем — это нормально для open-source UI-библиотеки
- Пользователи должны доверять источнику `HttpGet` URL
