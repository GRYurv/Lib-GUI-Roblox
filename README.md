# ALibRoblox

**ALibRoblox** is a single-file Luau GUI library for Roblox executors and Studio. Build feature-rich script menus with tabs, sections, themes, config persistence, search, notifications, and watermarks.

| | |
|---|---|
| Version | 1.0.0 |
| Library file | [`Library.lua`](Library.lua) |
| Demo | [`examples/Demo.lua`](examples/Demo.lua) |
| Russian guide | [docs/README.ru.md](docs/README.ru.md) |
| API reference | [docs/API.md](docs/API.md) |

---

## Features

- Window with drag, resize, animated show/hide
- Hierarchy: `Window` → `Tab` → `Section` → widgets
- Widgets: Button, Toggle, Slider, Dropdown, Colorpicker, Bind, Label, Paragraph
- Built-in themes: `Dark`, `Light`, `Neon` + custom themes
- Config save/load (`readfile`/`writefile` or `_G` fallback)
- Auto flags: `Window_Tab_Section_Element`
- Search bar with live filtering
- Scrollable tabs with arrow buttons
- Tab icons (rbxassetid or Unicode)
- Tooltips, context menus
- Bind modes: `toggle` and `hold`
- Notification queue with types: `success`, `info`, `warning`, `error`
- Watermark with FPS/time (Drawing + ScreenGui fallback)
- i18n: Russian and English
- Settings tab with live theme editor

---

## Installation

### Executor (recommended)

```lua
local Library = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/GRYurv/Lib-GUI-Roblox/main/Library.lua"
))()
```

**Requirements:** `game:HttpGet` (or equivalent) and `loadstring`.

### Roblox Studio

1. Create a **ModuleScript** named `Library` and paste [`Library.lua`](Library.lua).
2. In a **LocalScript**:

```lua
local Library = require(script.Parent.Library)
```

---

## Быстрый старт (executor)

**Самый простой способ** — скопируйте и выполните весь файл [`inject.lua`](inject.lua):

```lua
-- Загружает библиотеку и сразу показывает демо-меню
-- RightShift = скрыть/показать
```

Или вручную:

```lua
local Library = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/GRYurv/Lib-GUI-Roblox/main/Library.lua"
))()
Library:RunDemo()  -- готовое меню одной строкой
```

Или настройте сами:

```lua
local Library = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/GRYurv/Lib-GUI-Roblox/main/Library.lua"
))()

Library:SetLanguage("ru")

local Window = Library:CreateWindow({
    title = "My Script",
    theme = "Dark",
    size = Vector2.new(560, 440),
})

local Tab = Window:AddTab("Main", "🏠")
local Section = Tab:AddSection("General")

Section:AddToggle("ESP", false, function(enabled)
    print("ESP:", enabled)
end)

Section:AddSlider("FOV", 60, 120, 90, function(value)
    print("FOV:", value)
end)

Section:AddButton("Save", function()
    Library:SaveConfig()
    Library:Notification("Success", "Config saved!", 3, "success")
end)

Library:LoadConfig()
Window:Build()
```

Full demo: [`examples/Demo.lua`](examples/Demo.lua)

---

## Publish to GitHub

See [docs/PUBLISHING.md](docs/PUBLISHING.md) for a step-by-step guide (Russian).

After publishing, update URLs in your scripts:

```
https://raw.githubusercontent.com/GRYurv/Lib-GUI-Roblox/main/Library.lua
```

---

## Documentation

| Document | Description |
|----------|-------------|
| [docs/README.ru.md](docs/README.ru.md) | Full user guide (Russian) |
| [docs/API.md](docs/API.md) | API reference (English) |
| [docs/PUBLISHING.md](docs/PUBLISHING.md) | How to publish on GitHub |

---

## License

[MIT](LICENSE)
