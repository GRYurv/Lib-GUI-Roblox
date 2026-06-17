--[[
    ALibRoblox — вставьте ВЕСЬ этот скрипт в executor и выполните.
    Меню появится сразу. RightShift — скрыть/показать.
]]

local LIB_URL = "https://raw.githubusercontent.com/GRYurv/Lib-GUI-Roblox/main/Library.lua"

local function notifyError(msg)
	warn("[ALib] ОШИБКА: " .. msg)
	print("[ALib] ОШИБКА: " .. msg)
	pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", {
			Title = "ALib Error",
			Text = tostring(msg),
			Duration = 10,
		})
	end)
end

local ok, err = pcall(function()
	local source
	local httpOk, httpResult = pcall(function()
		return game:HttpGet(LIB_URL)
	end)
	if httpOk and httpResult and httpResult ~= "" then
		source = httpResult
	else
		if syn and syn.request then
			source = syn.request({ Url = LIB_URL, Method = "GET" }).Body
		elseif request then
			source = request({ Url = LIB_URL, Method = "GET" }).Body
		end
	end
	if not source or source == "" then
		error("HttpGet не вернул данные. Включите HttpGet в executor.")
	end
	if source:find("<!DOCTYPE", 1, true) then
		error("Сервер вернул 404. Проверьте интернет и URL.")
	end

	local fn, compileErr = loadstring(source)
	if not fn then
		error("loadstring: " .. tostring(compileErr))
	end

	local libOk, Library = pcall(fn)
	if not libOk then
		error("Выполнение Library.lua: " .. tostring(Library))
	end
	if type(Library) ~= "table" or not Library.RunDemo then
		error("Библиотека загружена некорректно")
	end

	Library:RunDemo()
end)

if not ok then
	notifyError(err)
end
