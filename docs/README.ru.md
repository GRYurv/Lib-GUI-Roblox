# ALibRoblox — Руководство пользователя

**ALibRoblox** — библиотека для создания UI-меню в Roblox. Предназначена для использования через executor (с `HttpGet`) и в Roblox Studio (через `require`).

| | |
|---|---|
| Версия | 1.0.0 |
| Файл библиотеки | [`Library.lua`](../Library.lua) |
| Пример | [`examples/Demo.lua`](../examples/Demo.lua) |
| API (EN) | [API.md](API.md) |

---

## Содержание

1. [Установка](#установка)
2. [Быстрый старт](#быстрый-старт)
3. [Создание окна](#создание-окна)
4. [Вкладки и секции](#вкладки-и-секции)
5. [Виджеты](#виджеты)
6. [Темы оформления](#темы-оформления)
7. [Уведомления](#уведомления)
8. [Конфигурация и флаги](#конфигурация-и-флаги)
9. [Поиск](#поиск)
10. [Watermark](#watermark)
11. [Мультиязычность](#мультиязычность)
12. [Управление окном](#управление-окном)
13. [Работа с элементами в runtime](#работа-с-элементами-в-runtime)
14. [Roblox Studio vs Executor](#roblox-studio-vs-executor)
15. [Решение проблем](#решение-проблем)

---

## Установка

### Способ 1: Executor (рекомендуется)

```lua
local Library = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/GRYurv/Lib-GUI-Roblox/main/Library.lua"
))()
```

**Требования:**
- Executor должен поддерживать `game:HttpGet` (или аналог)
- `loadstring` должен быть доступен

### Способ 2: Roblox Studio

1. Создайте **ScreenGui** в `StarterGui` (опционально).
2. Добавьте **ModuleScript** с именем `Library`.
3. Вставьте содержимое файла `Library.lua`.
4. Создайте **LocalScript**:

```lua
local Library = require(script.Parent.Library)
```

### Способ 3: Локальный файл в executor

Если executor поддерживает `readfile` — поместите `Library.lua` рядом со скриптом и используйте `loadstring(readfile("Library.lua"))()`.

---

## Быстрый старт

### Способ 1: inject.lua (рекомендуется)

Скопируйте **весь** файл [`inject.lua`](../inject.lua) в executor и выполните. Меню появится сразу.

### Способ 2: одна строка

```lua
loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/GRYurv/Lib-GUI-Roblox/main/Library.lua"
))():RunDemo()
```

### Способ 3: вручную

```lua
local Library = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/GRYurv/Lib-GUI-Roblox/main/Library.lua"
))()

Library:SetLanguage("ru")

local Window = Library:CreateWindow({
    title = "Мой скрипт",
    theme = "Dark",
})

local Tab = Window:AddTab("Главная", "🏠")
local Section = Tab:AddSection("Основное")

Section:AddToggle("ESP", false, function(v)
    print("ESP:", v)
end)

Section:AddButton("Сохранить", function()
    Library:SaveConfig()
end)

Library:LoadConfig()
Window:Build()
```

Полный пример — в [`examples/Demo.lua`](../examples/Demo.lua).

---

## Создание окна

### `Library:CreateWindow(config)`

```lua
local Window = Library:CreateWindow({
    title = "ALib Demo",           -- заголовок в шапке
    name = "ALibMenu",             -- имя ScreenGui
    theme = "Dark",                -- начальная тема
    position = UDim2.new(0.5, -280, 0.5, -220),
    size = Vector2.new(560, 440),  -- размер окна
    minSize = Vector2.new(400, 300),
    displayOrder = 10,
    parent = nil,                  -- PlayerGui по умолчанию
})
```

| Параметр | Тип | По умолчанию | Описание |
|----------|-----|--------------|----------|
| `title` | string | `"ALib"` | Текст в заголовке |
| `name` | string | `"ALibMenu"` | Имя ScreenGui |
| `theme` | string | `"Dark"` | Имя темы |
| `position` | UDim2 | центр экрана | Позиция окна |
| `size` | Vector2 | 560×440 | Размер окна |
| `minSize` | Vector2 | 400×300 | Минимальный размер |
| `displayOrder` | number | 10 | Z-порядок ScreenGui |
| `parent` | Instance | PlayerGui | Родитель GUI |

### `Window:Build()`

Создаёт вкладку **«Настройки»** с выбором темы и редактором цветов. Вызывайте после добавления всех элементов:

```lua
Window:Build()
```

`Library:Toggle()` также вызовет `Build()` автоматически, если окно ещё не собрано.

---

## Вкладки и секции

### Вкладки

```lua
local Tab = Window:AddTab("Combat", "⚔")
-- icon: Unicode-символ или "rbxassetid://123456"
```

Если вкладок больше, чем помещается по ширине — появляются кнопки **◀** / **▶** для прокрутки.

### Секции

```lua
local Section = Tab:AddSection("Aimbot")
```

Секции группируют виджеты и отображают заголовок.

---

## Виджеты

### Кнопка

```lua
Section:AddButton("Выполнить", function()
    print("Нажато!")
end, {
    tooltip = "Подсказка при наведении",
    description = "текст для поиска",
    flag = "custom_flag",  -- опционально
})
```

### Переключатель (Toggle)

```lua
local toggle = Section:AddToggle("ESP", false, function(enabled)
    print("ESP:", enabled)
end)
```

### Слайдер

```lua
Section:AddSlider("FOV", 60, 120, 90, function(value)
    print("FOV:", value)
end)
```

Значения округляются до целых чисел.

### Выпадающий список (Dropdown)

```lua
Section:AddDropdown("Режим", { "Legit", "Rage", "Silent" }, "Legit", function(selected)
    print("Выбрано:", selected)
end)
```

### Выбор цвета (Colorpicker)

```lua
Section:AddColorpicker("Цвет ESP", Color3.fromRGB(255, 80, 80), function(color)
    print("Цвет:", color)
end)
```

HSV-панель с квадратом насыщенности/яркости и полоской оттенка.

### Привязка клавиши (Bind)

```lua
-- Режим toggle: callback при каждом нажатии клавиши
Section:AddBind("Toggle Menu", Enum.KeyCode.RightShift, function(key)
    print("Key:", key)
end, { mode = "toggle" })

-- Режим hold: callback(true) при нажатии, callback(false) при отпускании
Section:AddBind("Aim", Enum.KeyCode.E, function(holding)
    print("Holding:", holding)
end, { mode = "hold" })
```

| Клавиша в режиме ожидания | Действие |
|---------------------------|----------|
| Любая клавиша | Назначить клавишу |
| `Backspace` / `Delete` | Сбросить |
| `Escape` | Отменить |
| Повторный клик | Выйти из режима ожидания |

### Текст

```lua
local label = Section:AddLabel("Загрузка...")
label:SetText("Готово!")

Section:AddParagraph("Заголовок", "Описание или информационный текст.")
```

### Контекстное меню

```lua
local btn = Section:AddButton("Действие", function() end)
btn:AddContextMenu({
    { name = "Копировать", callback = function() print("copy") end },
    { name = "Сбросить", callback = function() end },
})
```

ПКМ по элементу открывает меню.

---

## Темы оформления

### Встроенные темы

| Имя | Описание |
|-----|----------|
| `Dark` | Тёмная (по умолчанию) |
| `Light` | Светлая |
| `Neon` | Неоновая |

### Смена темы

```lua
Library:SetTheme("Neon")
-- или на уровне окна:
Window:ApplyTheme("Light")
```

### Создание своей темы

```lua
Library:CreateTheme({
    name = "Ocean",
    backgroundColor = Color3.fromRGB(5, 15, 30),
    backgroundColor2 = Color3.fromRGB(10, 25, 50),
    accentColor = Color3.fromRGB(0, 200, 255),
    accentColor2 = Color3.fromRGB(0, 120, 200),
    textColor = Color3.fromRGB(255, 255, 255),
})

Library:SetTheme("Ocean")
```

### Поля темы

| Поле | Назначение |
|------|------------|
| `backgroundColor` | Фон окна |
| `backgroundColor2` | Второй цвет градиента |
| `tabBarColor` | Панель вкладок |
| `contentColor` | Фон контента |
| `accentColor` | Основной акцент |
| `accentColor2` | Второй акцент |
| `textColor` | Основной текст |
| `subTextColor` | Второстепенный текст |
| `strokeColor` | Границы |
| `elementColor` | Фон карточек |
| `hoverColor` | Наведение в списках |
| `knobColor` | Ручка toggle/slider |
| `toggleOnColor` / `toggleOffColor` | Цвет тоггла |
| `searchBarColor` | Поле поиска |
| `tooltipColor` | Подсказки |
| `cornerRadius` | Скругление (px) |
| `elementHeight` | Высота строки (px) |

Вкладка **«Настройки»** (после `Build()`) содержит редактор тем с live preview.

---

## Уведомления

```lua
Library:Notification("Успех", "Настройки сохранены.", 4, "success")
Library:Notification("Инфо", "Текст", 3, "info")
Library:Notification("Внимание", "Текст", 3, "warning")
Library:Notification("Ошибка", "Текст", 3, "error")
```

Уведомления показываются **по очереди** (не накладываются). Видны даже при скрытом меню.

| Параметр | Тип | По умолчанию |
|----------|-----|--------------|
| `title` | string | — |
| `text` | string | `""` |
| `duration` | number | `3` (секунды) |
| `type` | string | `"info"` |

---

## Конфигурация и флаги

### Автоматические флаги

Путь `Window → Tab → Section → Element` генерирует флаг:

```
ALibDemo_Главная_Основное_ESP
```

### Кастомный флаг

```lua
Section:AddToggle("Silent", false, function() end, {
    flag = "Silent_Enabled",
})
```

### Сохранение и загрузка

```lua
Library:SaveConfig()          -- ALibRoblox/config.json
Library:LoadConfig()

-- Получить значение из любого места скрипта:
local esp = Library:GetFlag("ALibDemo_Главная_Основное_ESP")
```

**Хранение:**
1. `writefile` / `readfile` (executor) → `ALibRoblox/config.json`
2. Fallback: `_G.ALibRoblox_Config`

Сохраняются: toggle, slider, dropdown, color, bind, позиция/размер окна, тема, язык.

---

## Поиск

В шапке окна есть поле **«Поиск...»**. При вводе фильтруются элементы по названию и `description` из `opts`:

```lua
Section:AddToggle("ESP", false, fn, { description = "wallhack esp" })
```

Пустые секции скрываются автоматически.

---

## Watermark

```lua
Library:CreateWatermark("My Script", {
    color = Color3.fromRGB(255, 255, 255),
    showFps = true,
    showTime = true,
    position = "top-right",  -- top-left, bottom-right, bottom-left
})

Library:RemoveWatermark()
```

Использует **Drawing** API если доступен, иначе ScreenGui.

---

## Мультиязычность

```lua
Library:SetLanguage("ru")  -- или "en"

Library:LoadLanguage({
    search_placeholder = "Искать...",
    settings = "Параметры",
})
```

Переводятся: кнопки окна, вкладка настроек, placeholder поиска, watermark, bind UI.

---

## Управление окном

| Метод | Действие |
|-------|----------|
| `Library:Toggle()` | Показать/скрыть с анимацией |
| `Window:Close()` | Скрыть окно |
| `Window:Destroy()` | Удалить окно |
| `Library:Destroy()` | Удалить всё (окна, watermark, уведомления) |

Окно можно **перетаскивать** за верхнюю часть заголовка и **растягивать** за правый нижний угол или края.

---

## Работа с элементами в runtime

```lua
local esp = Section:AddToggle("ESP", false, function(v) end)

print(esp:GetValue())   -- false
esp:SetValue(true)      -- вызовет callback

local btn = Section:AddButton("Статус", function() end)
btn:SetText("Готово!")

esp:SetVisible(false)
esp:SetTooltip("Новая подсказка")
```

| Виджет | Методы |
|--------|--------|
| Button | `SetText`, `SetVisible`, `SetTooltip`, `AddContextMenu` |
| Toggle | `GetValue`, `SetValue`, `SetVisible`, `SetTooltip` |
| Slider | `GetValue`, `SetValue`, `SetVisible`, `SetTooltip` |
| Dropdown | `GetValue`, `SetValue`, `Close`, `SetVisible` |
| Colorpicker | `GetValue`, `SetValue`, `Close`, `SetVisible` |
| Bind | `GetValue`, `SetValue`, `CancelListen`, `SetVisible` |
| Label | `SetText`, `SetVisible` |
| Paragraph | `SetText(title, text)`, `SetVisible` |

---

## Roblox Studio vs Executor

| | Executor | Studio |
|---|----------|--------|
| Загрузка | `loadstring(game:HttpGet(url))()` | `require(ModuleScript)` |
| Родитель GUI | PlayerGui / CoreGui | PlayerGui |
| HttpGet | Нужен для загрузки с GitHub | Не нужен при require |
| Конфиг | readfile/writefile | `_G` fallback |
| ResetOnSpawn | `false` | Меню сохраняется при респавне |

---

## Решение проблем

### Меню не появляется

1. Убедитесь, что скрипт — **LocalScript** (Studio) или executor запускает клиентский код.
2. Проверьте URL в `HttpGet` (ветка `main`, файл `Library.lua`).
3. Вызовите `Window:Build()`.

### HttpGet возвращает 404

- Репозиторий должен быть **публичным**
- Путь: `https://raw.githubusercontent.com/GRYurv/Lib-GUI-Roblox/main/Library.lua`
- Убедитесь, что файл залит в ветку `main`

### Конфиг не сохраняется

В Studio без executor filesystem используется `_G.ALibRoblox_Config`. В executor включите `writefile`/`readfile`.

### Dropdown / Colorpicker не закрывается

Клик вне элемента закрывает popup. Программно: `element:Close()`.

---

## Ссылки

- [README (EN)](../README.md)
- [API Reference (EN)](API.md)
- [Публикация на GitHub](PUBLISHING.md)
