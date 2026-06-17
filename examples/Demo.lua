--[[
    ALibRoblox — полный демо-скрипт
    Executor: загрузите Library.lua через HttpGet
    Studio: require(ModuleScript) с Library.lua
]]

local Library

if script and script.Parent then
    Library = require(script.Parent.Parent.Library)
else
    -- Замените YOUR_USERNAME после публикации на GitHub:
    Library = loadstring(game:HttpGet(
        "https://raw.githubusercontent.com/YOUR_USERNAME/ALibRoblox/main/Library.lua"
    ))()
end

Library:SetLanguage("ru")

Library:CreateTheme({
    name = "Ocean",
    backgroundColor = Color3.fromRGB(5, 15, 30),
    backgroundColor2 = Color3.fromRGB(10, 25, 50),
    accentColor = Color3.fromRGB(0, 200, 255),
    accentColor2 = Color3.fromRGB(0, 120, 200),
})

local Window = Library:CreateWindow({
    title = "ALib Demo",
    name = "ALibDemo",
    theme = "Ocean",
    size = Vector2.new(580, 460),
})

local Main = Window:AddTab("Главная", "🏠")
local Combat = Window:AddTab("Бой", "⚔")
local Visual = Window:AddTab("Визуал", "👁")

-- Главная
local mainSec = Main:AddSection("Основное")
mainSec:AddButton("Привет!", function()
    Library:Notification("Успех", "Кнопка нажата!", 3, "success")
end, { tooltip = "Нажми меня", description = "demo hello button" })

mainSec:AddToggle("ESP", false, function(v)
    print("[ALib] ESP:", v)
end, { description = "wallhack esp toggle" })

mainSec:AddSlider("FOV", 60, 120, 90, function(v)
    print("[ALib] FOV:", v)
end, { tooltip = "Поле зрения" })

mainSec:AddDropdown("Режим", { "Legit", "Rage", "Silent" }, "Legit", function(v)
    print("[ALib] Mode:", v)
end)

mainSec:AddColorpicker("Цвет ESP", Color3.fromRGB(255, 80, 80), function(c)
    print("[ALib] Color:", c)
end)

mainSec:AddLabel("Статус: загружено")
mainSec:AddParagraph("Информация", "Демонстрация библиотеки ALibRoblox с поиском, конфигами и темами.")

-- Бой
local combatSec = Combat:AddSection("Аим")
combatSec:AddToggle("Silent Aim", false, function(v) end, { flag = "Silent_Enabled" })
combatSec:AddBind("Удержание", Enum.KeyCode.E, function(state)
    print("[ALib] Hold:", state)
end, { mode = "hold", tooltip = "Удерживай E" })

combatSec:AddBind("Переключение", Enum.KeyCode.X, function(key)
    print("[ALib] Toggle key:", key)
end, { mode = "toggle" })

-- Визуал
local visualSec = Visual:AddSection("Эффекты")
visualSec:AddToggle("Chams", false, function(v) end)
visualSec:AddSlider("Яркость", 0, 100, 50, function(v) end)

-- Watermark
Library:CreateWatermark("ALib Demo v" .. Library.Version, {
    showFps = true,
    showTime = true,
    position = "top-right",
    color = Color3.fromRGB(0, 220, 255),
})

-- Конфиг
Library:LoadConfig()

-- Финализация (вкладка «Настройки» + редактор тем)
Window:Build()

-- Очередь уведомлений
Library:Notification("Инфо", "Библиотека загружена", 3, "info")
Library:Notification("Успех", "Всё работает!", 3, "success")
Library:Notification("Внимание", "Проверьте настройки", 3, "warning")
Library:Notification("Ошибка", "Пример ошибки", 3, "error")

-- Анимированное скрытие/показ (RightShift)
local UIS = game:GetService("UserInputService")
UIS.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        Library:Toggle()
    end
end)

print("[ALib] Demo loaded. Press RightShift to toggle menu.")
