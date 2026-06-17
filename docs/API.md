# ALibRoblox API Reference

Version: **1.0.0**

---

## Loader

```lua
local Library = loadstring(game:HttpGet(URL))()
-- Studio:
local Library = require(path.To.Library)
```

Returns a singleton `Library` table. `Library.Version` is `"1.0.0"`.

---

## Library methods

### `Library:CreateWindow(config) → Window`

| Field | Type | Default |
|-------|------|---------|
| `title` | string | `"ALib"` |
| `name` | string | `"ALibMenu"` |
| `theme` | string | `"Dark"` |
| `position` | UDim2 | centered |
| `size` | Vector2 | `560, 440` |
| `minSize` | Vector2 | `400, 300` |
| `displayOrder` | number | `10` |
| `parent` | Instance | `PlayerGui` |

### `Library:Toggle()`

Animated show/hide of the active window. Calls `Window:Build()` if not built.

### `Library:Destroy()`

Destroys all windows, watermark, notifications, tooltips, connections.

### `Library:SetTheme(name)`

Applies theme globally to all windows.

### `Library:CreateTheme(table) → theme`

Registers a custom theme. Requires `table.name`. Unspecified fields inherit from `Dark`.

### `Library:Notification(title, text, duration?, type?)`

| `type` | Color |
|--------|-------|
| `success` | green |
| `info` | blue |
| `warning` | yellow |
| `error` | red |

Notifications are queued (FIFO).

### `Library:SaveConfig(path?)` / `Library:LoadConfig(path?) → bool`

Default path: `ALibRoblox/config.json`. Fallback: `_G.ALibRoblox_Config`.

### `Library:GetFlag(flag) → value`

### `Library:SetLanguage("ru" | "en")`

### `Library:LoadLanguage(table)`

Merge custom strings into the current language.

### `Library:CreateWatermark(text, options?)`

| Option | Type | Default |
|--------|------|---------|
| `color` | Color3 | white |
| `showFps` | boolean | `true` |
| `showTime` | boolean | `true` |
| `position` | string | `"top-right"` |

Positions: `top-right`, `top-left`, `bottom-right`, `bottom-left`.

### `Library:RemoveWatermark()`

---

## Window

### `Window:AddTab(name, icon?) → Tab`

`icon`: `rbxassetid://...` or Unicode character.

### `Window:Build()`

Creates Settings tab with theme picker and color editor.

### `Window:ApplyTheme(name)`

### `Window:Close()`

Hides the window.

### `Window:Destroy()`

---

## Tab

### `Tab:AddSection(name) → Section`

---

## Section widgets

All widgets accept optional `opts` table:

| Key | Type | Description |
|-----|------|-------------|
| `tooltip` | string | Hover tooltip |
| `flag` | string | Custom config flag |
| `description` | string | Search filter text |
| `contextMenu` | array | `{name, callback}` items |

### `Section:AddButton(name, callback, opts?) → Element`

### `Section:AddToggle(name, default, callback, opts?) → Element`

### `Section:AddSlider(name, min, max, default, callback, opts?) → Element`

### `Section:AddDropdown(name, options, default, callback, opts?) → Element`

### `Section:AddColorpicker(name, defaultColor, callback, opts?) → Element`

### `Section:AddBind(name, defaultKey, callback, opts?) → Element`

| `opts.mode` | Behavior |
|-------------|----------|
| `"toggle"` (default) | `callback(keyCode)` on key press |
| `"hold"` | `callback(true)` on press, `callback(false)` on release |

### `Section:AddLabel(text) → Element`

### `Section:AddParagraph(title, text) → Element`

---

## Element runtime API

| Method | Applies to |
|--------|------------|
| `GetValue()` | toggle, slider, dropdown, colorpicker, bind |
| `SetValue(val)` | toggle, slider, dropdown, colorpicker, bind |
| `SetText(text)` or `SetText(title, text)` | button, label, paragraph |
| `SetVisible(bool)` | all |
| `SetTooltip(text)` | interactive elements |
| `AddContextMenu(items)` | button, toggle, slider, etc. |
| `Close()` | dropdown, colorpicker |

Callbacks receive the current value when applicable.

---

## Flag naming

Auto flag format:

```
{WindowName}_{TabName}_{SectionName}_{ElementName}
```

Non-alphanumeric characters become `_`.

---

## Theme fields

`backgroundColor`, `backgroundColor2`, `tabBarColor`, `contentColor`, `accentColor`, `accentColor2`, `textColor`, `subTextColor`, `strokeColor`, `elementColor`, `hoverColor`, `knobColor`, `buttonTextColor`, `toggleOnColor`, `toggleOffColor`, `searchBarColor`, `tooltipColor`, `cornerRadius`, `elementHeight`

---

## i18n keys

`close`, `minimize`, `search_placeholder`, `settings`, `theme`, `reset_theme`, `theme_editor`, `press_key`, `none`, `bind_toggle`, `bind_hold`, `notify_success`, `notify_info`, `notify_warning`, `notify_error`, `fps`, `time`, `appearance`
