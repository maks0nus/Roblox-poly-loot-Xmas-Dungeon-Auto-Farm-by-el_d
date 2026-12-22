-- === НАСТРОЙКИ KEY-SYSTEM ===
local KEY_SYSTEM_ENABLED = true
local GET_KEY_LINK = "https://direct-link.net/11400636/tyIf8u1I4Lsc"
local RAW_KEY_URL = "https://gist.githubusercontent.com/maks0nus/42573423b88ec357b9f6cf15d703ae90/raw/8ec5b2fa1faabf798f2391be44032eb2dd0a8b38/gistfile1.txt"
local FALLBACK_KEY = "autofarmnewyear26PolyLoot"
local SAVED_KEY_FILE = "xmas_dungeon_saved_key.txt" -- Имя файла сохранения (менять не нужно)

if KEY_SYSTEM_ENABLED then
    local Players = game:GetService("Players")
    local player = Players.LocalPlayer
    local playerGui = player:WaitForChild("PlayerGui")

    local function fetchActualKey()
        local ok, result = pcall(function()
            return game:HttpGet(RAW_KEY_URL)
        end)
        if ok and type(result) == "string" then
            local cleaned = result:match("^%s*(.-)%s*$")
            if #cleaned > 0 then
                return cleaned
            end
        end
        return FALLBACK_KEY
    end

    local validKey = fetchActualKey()
    local keyVerified = false

    if type(isfile) == "function" and type(readfile) == "function" then
        pcall(function()
            if isfile(SAVED_KEY_FILE) then
                local saved = readfile(SAVED_KEY_FILE):match("^%s*(.-)%s*$")
                if saved ~= "" and saved == validKey then
                    keyVerified = true
                end
            end
        end)
    end

    if not keyVerified then
        local oldKeyGui = playerGui:FindFirstChild("KeySystemGui")
        if oldKeyGui then oldKeyGui:Destroy() end

        local keyGui = Instance.new("ScreenGui")
        keyGui.Name = "KeySystemGui"
        keyGui.ResetOnSpawn = false
        keyGui.Parent = playerGui

        local kFrame = Instance.new("Frame")
        kFrame.Size = UDim2.new(0, 300, 0, 175)
        kFrame.Position = UDim2.new(0.5, -150, 0.5, -87)
        kFrame.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
        kFrame.BorderSizePixel = 0
        kFrame.Active = true
        kFrame.Draggable = true
        kFrame.Parent = keyGui

        local kCorner = Instance.new("UICorner")
        kCorner.CornerRadius = UDim.new(0, 8)
        kCorner.Parent = kFrame

        local title = Instance.new("TextLabel")
        title.Size = UDim2.new(1, -40, 0, 32)
        title.Position = UDim2.new(0, 12, 0, 6)
        title.BackgroundTransparency = 1
        title.TextColor3 = Color3.fromRGB(255, 255, 255)
        title.Font = Enum.Font.GothamBold
        title.TextSize = 14
        title.TextXAlignment = Enum.TextXAlignment.Left
        title.Text = "Key System | Проверка ключа"
        title.Parent = kFrame

        local closeKBtn = Instance.new("TextButton")
        closeKBtn.Size = UDim2.new(0, 28, 0, 28)
        closeKBtn.Position = UDim2.new(1, -34, 0, 8)
        closeKBtn.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
        closeKBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
        closeKBtn.Font = Enum.Font.GothamBold
        closeKBtn.TextSize = 14
        closeKBtn.Text = "X"
        closeKBtn.Parent = kFrame

        local closeKCorner = Instance.new("UICorner")
        closeKCorner.CornerRadius = UDim.new(0, 6)
        closeKCorner.Parent = closeKBtn

        local keyBox = Instance.new("TextBox")
        keyBox.Size = UDim2.new(1, -24, 0, 36)
        keyBox.Position = UDim2.new(0, 12, 0, 46)
        keyBox.BackgroundColor3 = Color3.fromRGB(42, 42, 50)
        keyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
        keyBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 165)
        keyBox.PlaceholderText = "Вставьте ключ / Paste key..."
        keyBox.Font = Enum.Font.GothamMedium
        keyBox.TextSize = 13
        keyBox.Text = ""
        keyBox.ClearTextOnFocus = false
        keyBox.Parent = kFrame

        local boxCorner = Instance.new("UICorner")
        boxCorner.CornerRadius = UDim.new(0, 6)
        boxCorner.Parent = keyBox

        local statusLbl = Instance.new("TextLabel")
        statusLbl.Size = UDim2.new(1, -24, 0, 20)
        statusLbl.Position = UDim2.new(0, 12, 0, 86)
        statusLbl.BackgroundTransparency = 1
        statusLbl.TextColor3 = Color3.fromRGB(180, 180, 195)
        statusLbl.Font = Enum.Font.Gotham
        statusLbl.TextSize = 11
        statusLbl.Text = "Нажмите 'Получить ключ' / Click 'Get Key'"
        statusLbl.Parent = kFrame

        local getKeyBtn = Instance.new("TextButton")
        getKeyBtn.Size = UDim2.new(0.48, -14, 0, 36)
        getKeyBtn.Position = UDim2.new(0, 12, 0, 118)
        getKeyBtn.BackgroundColor3 = Color3.fromRGB(60, 120, 200)
        getKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        getKeyBtn.Font = Enum.Font.GothamBold
        getKeyBtn.TextSize = 12
        getKeyBtn.Text = "Get Key / Ключ"
        getKeyBtn.Parent = kFrame

        local gkCorner = Instance.new("UICorner")
        gkCorner.CornerRadius = UDim.new(0, 6)
        gkCorner.Parent = getKeyBtn

        local checkKeyBtn = Instance.new("TextButton")
        checkKeyBtn.Size = UDim2.new(0.48, -14, 0, 36)
        checkKeyBtn.Position = UDim2.new(0.52, 2, 0, 118)
        checkKeyBtn.BackgroundColor3 = Color3.fromRGB(50, 165, 95)
        checkKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        checkKeyBtn.Font = Enum.Font.GothamBold
        checkKeyBtn.TextSize = 12
        checkKeyBtn.Text = "Check / Проверить"
        checkKeyBtn.Parent = kFrame

        local ckCorner = Instance.new("UICorner")
        ckCorner.CornerRadius = UDim.new(0, 6)
        ckCorner.Parent = checkKeyBtn

        local aborted = false

        closeKBtn.MouseButton1Click:Connect(function()
            aborted = true
            keyGui:Destroy()
        end)

        getKeyBtn.MouseButton1Click:Connect(function()
            if type(setclipboard) == "function" then
                setclipboard(GET_KEY_LINK)
                statusLbl.TextColor3 = Color3.fromRGB(120, 220, 255)
                statusLbl.Text = "Ссылка скопирована! / Link copied!"
            else
                statusLbl.TextColor3 = Color3.fromRGB(255, 200, 100)
                statusLbl.Text = GET_KEY_LINK
            end
        end)

        checkKeyBtn.MouseButton1Click:Connect(function()
            local entered = keyBox.Text:match("^%s*(.-)%s*$")
            validKey = fetchActualKey()
            if entered ~= "" and entered == validKey then
                statusLbl.TextColor3 = Color3.fromRGB(100, 255, 140)
                statusLbl.Text = "Успешно! Загрузка... / Success!"
                if type(writefile) == "function" then
                    pcall(function()
                        writefile(SAVED_KEY_FILE, entered)
                    end)
                end
                task.wait(0.4)
                keyVerified = true
                keyGui:Destroy()
            else
                statusLbl.TextColor3 = Color3.fromRGB(255, 95, 95)
                statusLbl.Text = "Неверный ключ! / Invalid key!"
            end
        end)

        while not keyVerified and not aborted do
            task.wait(0.2)
        end

        if aborted then
            return
        end
    end
end

-- === ОСНОВНОЙ СКРИПТ ===
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local GuiService = game:GetService("GuiService")
local player = Players.LocalPlayer

-- Основные настройки высот
local DEFAULT_HEIGHT_OFFSET = 1     -- Высота над обычными мобами (+1)
local MAMMOTH_HEIGHT_OFFSET = 3     -- Фиксированная высота на мамонте (+3)
local NUTCRACKER_HEIGHT_OFFSET = 5  -- Фиксированная высота на Щелкунчике (+5)

-- Тайминги и параметры боя
local HOLD_DURATION = 60            -- Максимальное время боя с одним мобом/боссом
-- Тайминги: быстрый режим (цикл 0.05 / лут 0.25 / пауза после рестарта 1.2)
-- Режим "Производительность" возвращает мягкие значения (0.15 / 0.5 / 2.2), RC.perf
local WAYPOINT_WAIT_TIME = 3.5      -- (не используется) раньше: ожидание на точке
local LAST_WAYPOINT_WAIT_TIME = 8   -- (не используется)
local RC = { fallback = 0, cache = {}, at = 0, adv = 0, perf = false, scale = 1, conns = {} }  -- fallback: 0 = ждать только надпись "Room cleared!". Если >0 — запасной таймер (сек), чтобы не зависнуть
local ABILITY_INTERVAL = 1.05       -- Интервал нажатия способности Q в бою (сек)
local SAVE_FILE_NAME = "xmas_dungeon_config_final.json"

-- Вшитые координаты маршрута
local STATIC_WAYPOINTS = {
    Vector3.new(-39848.7, 903.1, 42004.2),
    Vector3.new(-39705.4, 903.1, 41996.3),
    Vector3.new(-39572.4, 924.1, 42004.9),
    Vector3.new(-39388.6, 903.1, 42028.9),
    Vector3.new(-39258.9, 903.1, 41995.6),
    Vector3.new(-39131.7, 903.1, 41995.4),
}

-- Настройки ползунка скорости
local MIN_SPEED = 20
local MAX_SPEED = 200
local currentFlySpeed = 60

-- Состояния переключателей
local autoAbilityEnabled = true
local currentLang = "RU" -- "RU" или "EN"

-- Статистика сессии
local totalActiveSeconds = 0
local lastTimerTick = nil
local nutcrackerKills = 0

-- Таблица локализации
local LANG = {
    RU = {
        fly_on = "Полёт [F]: ВКЛ",
        fly_off = "Полёт [F]: ВЫКЛ",
        q_on = "Авто-Q [V]: ВКЛ",
        q_off = "Авто-Q [V]: ВЫКЛ",
        perf_on = "Производительность: ВКЛ",
        perf_off = "Производительность: ВЫКЛ",
        speed = "Скорость полёта: ",
        time = "Время: ",
        runs = "Данжей: ",
        avg = "Сред: %.1f мин",
        avg_empty = "Сред: -- мин",
        per_hr = "В час: ~%.1f",
        per_hr_empty = "В час: ~0",
        lang_btn = "RU"
    },
    EN = {
        fly_on = "Fly [F]: ON",
        fly_off = "Fly [F]: OFF",
        q_on = "Auto-Q [V]: ON",
        q_off = "Auto-Q [V]: OFF",
        perf_on = "Performance: ON",
        perf_off = "Performance: OFF",
        speed = "Fly Speed: ",
        time = "Time: ",
        runs = "Runs: ",
        avg = "Avg: %.1f min",
        avg_empty = "Avg: -- min",
        per_hr = "Per hr: ~%.1f",
        per_hr_empty = "Per hr: ~0",
        lang_btn = "EN"
    }
}

local function t(key)
    return (LANG[currentLang] and LANG[currentLang][key]) or LANG.RU[key]
end

local function isNutcrackerModel(mobModel)
if not mobModel or not mobModel.Parent then return false end
if mobModel:FindFirstChild("NutcrackerKing") then return true end
return string.find(string.lower(mobModel.Name), "nutcracker", 1, true) ~= nil
end
local function isMammothModel(mobModel)
if not mobModel or not mobModel.Parent then return false end
local lowName = string.lower(mobModel.Name)
if string.find(lowName, "mammoth", 1, true) or string.find(lowName, "frostfore", 1, true) then
return true
end
for _, child in ipairs(mobModel:GetChildren()) do
local childLow = string.lower(child.Name)
if string.find(childLow, "mammoth", 1, true) or string.find(childLow, "frostfore", 1, true) then
return true
end
end
return false
end
local function getTargetHeightOffset(mobModel, isNutcracker)
if isNutcracker then
return NUTCRACKER_HEIGHT_OFFSET
end
if isMammothModel(mobModel) then
return MAMMOTH_HEIGHT_OFFSET
end
return DEFAULT_HEIGHT_OFFSET
end
local function isValidMobPos(pos)
if not pos then return false end
if pos.X ~= pos.X or pos.Y ~= pos.Y or pos.Z ~= pos.Z then return false end
if pos.Y < -200 or pos.Y > 1500 then return false end
return true
end
local function getMobRootPart(mobModel)
if not mobModel or not mobModel.Parent then return nil end
if mobModel:IsA("BasePart") then
return isValidMobPos(mobModel.Position) and mobModel or nil
end
local root = mobModel:FindFirstChild("RootPart")
or mobModel:FindFirstChild("HumanoidRootPart")
or mobModel:FindFirstChild("NutcrackerKing")
or mobModel.PrimaryPart
if root and root:IsA("BasePart") and isValidMobPos(root.Position) then
return root
end
return mobModel:FindFirstChildWhichIsA("BasePart")
end
local function getMobPosition(mobModel)
if not mobModel or not mobModel.Parent then return nil end
local mesh = mobModel:FindFirstChild("NutcrackerKing")
if mesh then
local rootBone = mesh:FindFirstChild("root")
if rootBone and rootBone:IsA("Bone") then
local ok, cf = pcall(function() return rootBone.TransformedWorldCFrame end)
if ok and cf and isValidMobPos(cf.Position) then
return cf.Position
end
end
end
local root = getMobRootPart(mobModel)
if root and isValidMobPos(root.Position) then
return root.Position
end
return nil
end
local function isMobAlive(mobModel)
if not mobModel or not mobModel.Parent then return false end
local hum = mobModel:FindFirstChildOfClass("Humanoid")
if hum and hum.Health <= 0 then
return false
end
local hpAttr = mobModel:GetAttribute("Health") or mobModel:GetAttribute("HP")
if type(hpAttr) == "number" and hpAttr <= 0 then
return false
end
return getMobPosition(mobModel) ~= nil
end
local waypointIndex = 1
local isRunning = false
local isDestroyed = false
local playerGui = player:WaitForChild("PlayerGui")
local oldGui = playerGui:FindFirstChild("TeleportMenu")
if oldGui then oldGui:Destroy() end
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "TeleportMenu"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 240, 0, 258)
frame.Position = UDim2.new(0.5, -120, 0.2, 0)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = screenGui
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 8)
corner.Parent = frame
-- Кнопка включения/выключения полёта
local toggleButton = Instance.new("TextButton")
toggleButton.Size = UDim2.new(0, 142, 0, 42)
toggleButton.Position = UDim2.new(0, 12, 0, 12)
toggleButton.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
toggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleButton.Font = Enum.Font.GothamBold
toggleButton.TextSize = 12
toggleButton.Text = t("fly_off")
toggleButton.Parent = frame
local btnCorner = Instance.new("UICorner")
btnCorner.CornerRadius = UDim.new(0, 6)
btnCorner.Parent = toggleButton
-- Кнопка смены языка (RU / EN)
local langButton = Instance.new("TextButton")
langButton.Size = UDim2.new(0, 34, 0, 42)
langButton.Position = UDim2.new(1, -84, 0, 12)
langButton.BackgroundColor3 = Color3.fromRGB(65, 95, 145)
langButton.TextColor3 = Color3.fromRGB(255, 255, 255)
langButton.Font = Enum.Font.GothamBold
langButton.TextSize = 12
langButton.Text = t("lang_btn")
langButton.Parent = frame
local langCorner = Instance.new("UICorner")
langCorner.CornerRadius = UDim.new(0, 6)
langCorner.Parent = langButton
-- Кнопка закрытия (X)
local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 34, 0, 42)
closeButton.Position = UDim2.new(1, -46, 0, 12)
closeButton.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
closeButton.TextColor3 = Color3.fromRGB(255, 100, 100)
closeButton.Font = Enum.Font.GothamBold
closeButton.TextSize = 16
closeButton.Text = "X"
closeButton.Parent = frame
local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 6)
closeCorner.Parent = closeButton
-- Кнопка авто-способности Q [V]
local abilityToggleBtn = Instance.new("TextButton")
abilityToggleBtn.Size = UDim2.new(1, -24, 0, 32)
abilityToggleBtn.Position = UDim2.new(0, 12, 0, 62)
abilityToggleBtn.BackgroundColor3 = Color3.fromRGB(50, 155, 95)
abilityToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
abilityToggleBtn.Font = Enum.Font.GothamBold
abilityToggleBtn.TextSize = 12
abilityToggleBtn.Text = t("q_on")
abilityToggleBtn.Parent = frame
local abilityBtnCorner = Instance.new("UICorner")
abilityBtnCorner.CornerRadius = UDim.new(0, 6)
abilityBtnCorner.Parent = abilityToggleBtn
-- Кнопка "Производительность" и изменение размера меню
do
local perfBtn = Instance.new("TextButton")
perfBtn.Size = UDim2.new(1, -24, 0, 32)
perfBtn.Position = UDim2.new(0, 12, 0, 100)
perfBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
perfBtn.Font = Enum.Font.GothamBold
perfBtn.TextSize = 12
perfBtn.Parent = frame
local perfCorner = Instance.new("UICorner")
perfCorner.CornerRadius = UDim.new(0, 6)
perfCorner.Parent = perfBtn
local uiScale = Instance.new("UIScale")
uiScale.Scale = RC.scale
uiScale.Parent = frame
function RC.refreshExtra()
if RC.perf then
perfBtn.Text = t("perf_on")
perfBtn.BackgroundColor3 = Color3.fromRGB(200, 140, 50)
else
perfBtn.Text = t("perf_off")
perfBtn.BackgroundColor3 = Color3.fromRGB(85, 85, 95)
end
uiScale.Scale = RC.scale
end
RC.refreshExtra()
perfBtn.MouseButton1Click:Connect(function()
RC.perf = not RC.perf
RC.refreshExtra()
if RC.save then RC.save() end
end)
local BASE_W, BASE_H = 240, 258
local resizeMode = nil
local startAbs = Vector2.new(0, 0)
local function makeHandle(size, pos, mode, text)
local h = Instance.new("TextButton")
h.Size = size
h.Position = pos
h.BackgroundColor3 = Color3.fromRGB(70, 170, 255)
h.BackgroundTransparency = text and 0.55 or 0.8
h.BorderSizePixel = 0
h.AutoButtonColor = false
h.Text = text or ""
h.TextColor3 = Color3.fromRGB(255, 255, 255)
h.TextSize = 12
h.Font = Enum.Font.GothamBold
h.ZIndex = 5
h.Parent = frame
local hc = Instance.new("UICorner")
hc.CornerRadius = UDim.new(0, 4)
hc.Parent = h
h.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
resizeMode = mode
startAbs = frame.AbsolutePosition
frame.Draggable = false
end
end)
end
makeHandle(UDim2.new(0, 12, 1, -22), UDim2.new(1, -12, 0, 0), "x")
makeHandle(UDim2.new(1, -22, 0, 10), UDim2.new(0, 0, 1, -10), "y")
makeHandle(UDim2.new(0, 22, 0, 22), UDim2.new(1, -22, 1, -22), "xy", "◢")
local c1 = UserInputService.InputChanged:Connect(function(input)
if resizeMode and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
local dx = (input.Position.X - startAbs.X) / BASE_W
local dy = (input.Position.Y - startAbs.Y) / BASE_H
local sc
if resizeMode == "x" then sc = dx elseif resizeMode == "y" then sc = dy else sc = math.max(dx, dy) end
RC.scale = math.clamp(sc, 0.5, 1.3)
uiScale.Scale = RC.scale
end
end)
local c2 = UserInputService.InputEnded:Connect(function(input)
if resizeMode and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
resizeMode = nil
frame.Draggable = true
if RC.save then RC.save() end
end
end)
table.insert(RC.conns, c1)
table.insert(RC.conns, c2)
end
-- Ползунок скорости
local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.new(1, -24, 0, 18)
speedLabel.Position = UDim2.new(0, 12, 0, 142)
speedLabel.BackgroundTransparency = 1
speedLabel.TextColor3 = Color3.fromRGB(220, 220, 230)
speedLabel.Font = Enum.Font.GothamMedium
speedLabel.TextSize = 12
speedLabel.TextXAlignment = Enum.TextXAlignment.Left
speedLabel.Text = t("speed") .. currentFlySpeed
speedLabel.Parent = frame
local sliderBg = Instance.new("TextButton")
sliderBg.Size = UDim2.new(1, -24, 0, 10)
sliderBg.Position = UDim2.new(0, 12, 0, 166)
sliderBg.BackgroundColor3 = Color3.fromRGB(55, 55, 65)
sliderBg.BorderSizePixel = 0
sliderBg.Text = ""
sliderBg.AutoButtonColor = false
sliderBg.Parent = frame
local sliderBgCorner = Instance.new("UICorner")
sliderBgCorner.CornerRadius = UDim.new(1, 0)
sliderBgCorner.Parent = sliderBg
local sliderFill = Instance.new("Frame")
sliderFill.BackgroundColor3 = Color3.fromRGB(70, 170, 255)
sliderFill.BorderSizePixel = 0
sliderFill.Parent = sliderBg
local sliderFillCorner = Instance.new("UICorner")
sliderFillCorner.CornerRadius = UDim.new(1, 0)
sliderFillCorner.Parent = sliderFill
local sliderKnob = Instance.new("Frame")
sliderKnob.Size = UDim2.new(0, 16, 0, 16)
sliderKnob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
sliderKnob.BorderSizePixel = 0
sliderKnob.Parent = sliderBg
local knobCorner = Instance.new("UICorner")
knobCorner.CornerRadius = UDim.new(1, 0)
knobCorner.Parent = sliderKnob
-- Панель статистики
local statsBg = Instance.new("Frame")
statsBg.Size = UDim2.new(1, -24, 0, 48)
statsBg.Position = UDim2.new(0, 12, 0, 188)
statsBg.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
statsBg.BorderSizePixel = 0
statsBg.Parent = frame
local statsCorner = Instance.new("UICorner")
statsCorner.CornerRadius = UDim.new(0, 6)
statsCorner.Parent = statsBg
local timerLabel = Instance.new("TextLabel")
timerLabel.Size = UDim2.new(0.56, -6, 0, 22)
timerLabel.Position = UDim2.new(0, 8, 0, 2)
timerLabel.BackgroundTransparency = 1
timerLabel.TextColor3 = Color3.fromRGB(160, 220, 255)
timerLabel.Font = Enum.Font.GothamMedium
timerLabel.TextSize = 11
timerLabel.TextXAlignment = Enum.TextXAlignment.Left
timerLabel.Text = t("time") .. "00:00:00"
timerLabel.Parent = statsBg
local killsLabel = Instance.new("TextLabel")
killsLabel.Size = UDim2.new(0.44, -6, 0, 22)
killsLabel.Position = UDim2.new(0.56, 0, 0, 2)
killsLabel.BackgroundTransparency = 1
killsLabel.TextColor3 = Color3.fromRGB(140, 255, 160)
killsLabel.Font = Enum.Font.GothamBold
killsLabel.TextSize = 11
killsLabel.TextXAlignment = Enum.TextXAlignment.Right
killsLabel.Text = t("runs") .. "0"
killsLabel.Parent = statsBg
local avgTimeLabel = Instance.new("TextLabel")
avgTimeLabel.Size = UDim2.new(0.54, -6, 0, 22)
avgTimeLabel.Position = UDim2.new(0, 8, 0, 24)
avgTimeLabel.BackgroundTransparency = 1
avgTimeLabel.TextColor3 = Color3.fromRGB(200, 200, 215)
avgTimeLabel.Font = Enum.Font.GothamMedium
avgTimeLabel.TextSize = 11
avgTimeLabel.TextXAlignment = Enum.TextXAlignment.Left
avgTimeLabel.Text = t("avg_empty")
avgTimeLabel.Parent = statsBg
local perHourLabel = Instance.new("TextLabel")
perHourLabel.Size = UDim2.new(0.46, -6, 0, 22)
perHourLabel.Position = UDim2.new(0.54, 0, 0, 24)
perHourLabel.BackgroundTransparency = 1
perHourLabel.TextColor3 = Color3.fromRGB(255, 220, 120)
perHourLabel.Font = Enum.Font.GothamBold
perHourLabel.TextSize = 11
perHourLabel.TextXAlignment = Enum.TextXAlignment.Right
perHourLabel.Text = t("per_hr_empty")
perHourLabel.Parent = statsBg
local function formatDuration(sec)
local s = math.floor(sec)
local hours = math.floor(s / 3600)
local mins = math.floor((s % 3600) / 60)
local secs = s % 60
return string.format("%02d:%02d:%02d", hours, mins, secs)
end
local function updateStatsDisplay()
local elapsed = totalActiveSeconds
if lastTimerTick then
elapsed = elapsed + (os.clock() - lastTimerTick)
end
timerLabel.Text = t("time") .. formatDuration(elapsed)
killsLabel.Text = t("runs") .. nutcrackerKills
if nutcrackerKills > 0 and elapsed > 0 then
local avgMinutes = (elapsed / nutcrackerKills) / 60
local runsPerHour = 60 / avgMinutes
avgTimeLabel.Text = string.format(t("avg"), avgMinutes)
perHourLabel.Text = string.format(t("per_hr"), runsPerHour)
else
avgTimeLabel.Text = t("avg_empty")
perHourLabel.Text = t("per_hr_empty")
end
end
local function applyAbilityVisuals()
if autoAbilityEnabled then
abilityToggleBtn.Text = t("q_on")
abilityToggleBtn.BackgroundColor3 = Color3.fromRGB(50, 155, 95)
else
abilityToggleBtn.Text = t("q_off")
abilityToggleBtn.BackgroundColor3 = Color3.fromRGB(85, 85, 95)
end
end
local function applySpeedVisuals()
local alpha = math.clamp((currentFlySpeed - MIN_SPEED) / (MAX_SPEED - MIN_SPEED), 0, 1)
speedLabel.Text = t("speed") .. currentFlySpeed
sliderFill.Size = UDim2.new(alpha, 0, 1, 0)
sliderKnob.Position = UDim2.new(alpha, -8, 0.5, -8)
end
local function refreshAllLocalization()
langButton.Text = t("lang_btn")
toggleButton.Text = isRunning and t("fly_on") or t("fly_off")
applyAbilityVisuals()
applySpeedVisuals()
updateStatsDisplay()
if RC.refreshExtra then RC.refreshExtra() end
end
refreshAllLocalization()
local function saveConfigToFile()
if type(writefile) ~= "function" then return end
pcall(function()
local dataToSave = {
flySpeed = currentFlySpeed,
autoAbility = autoAbilityEnabled,
lang = currentLang,
perfMode = RC.perf,
menuScale = RC.scale
}
writefile(SAVE_FILE_NAME, HttpService:JSONEncode(dataToSave))
end)
end
RC.save = saveConfigToFile
local function loadConfigFromFile()
if type(readfile) ~= "function" or type(isfile) ~= "function" then return end
pcall(function()
if isfile(SAVE_FILE_NAME) then
local content = readfile(SAVE_FILE_NAME)
local decoded = HttpService:JSONDecode(content)
if type(decoded) == "table" then
if type(decoded.flySpeed) == "number" then
currentFlySpeed = math.clamp(decoded.flySpeed, MIN_SPEED, MAX_SPEED)
end
if type(decoded.autoAbility) == "boolean" then
autoAbilityEnabled = decoded.autoAbility
end
if decoded.lang == "RU" or decoded.lang == "EN" then
currentLang = decoded.lang
end
if type(decoded.perfMode) == "boolean" then
RC.perf = decoded.perfMode
end
if type(decoded.menuScale) == "number" then
RC.scale = math.clamp(decoded.menuScale, 0.5, 1.3)
end
refreshAllLocalization()
end
end
end)
end
langButton.MouseButton1Click:Connect(function()
currentLang = (currentLang == "RU") and "EN" or "RU"
refreshAllLocalization()
saveConfigToFile()
end)
local activeSlider = nil
local function updateSpeedSlider(inputX)
local relX = math.clamp((inputX - sliderBg.AbsolutePosition.X) / sliderBg.AbsoluteSize.X, 0, 1)
currentFlySpeed = math.floor(MIN_SPEED + (MAX_SPEED - MIN_SPEED) * relX + 0.5)
applySpeedVisuals()
end
sliderBg.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
activeSlider = "speed"
frame.Draggable = false
updateSpeedSlider(input.Position.X)
end
end)
local inputChangedConn = UserInputService.InputChanged:Connect(function(input)
if activeSlider == "speed" and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
updateSpeedSlider(input.Position.X)
end
end)
local inputEndedConn = UserInputService.InputEnded:Connect(function(input)
if activeSlider and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
activeSlider = nil
frame.Draggable = true
saveConfigToFile()
end
end)
local function findNearestWaypointIndex()
if #STATIC_WAYPOINTS == 0 then return 1 end
local character = player.Character
local rootPart = character and character:FindFirstChild("HumanoidRootPart")
if not rootPart then return 1 end
local bestIndex = 1
local shortestDist = math.huge
for i, wpPos in ipairs(STATIC_WAYPOINTS) do
local dist = (rootPart.Position - wpPos).Magnitude
if dist < shortestDist then
shortestDist = dist
bestIndex = i
end
end
if shortestDist < 6 and #STATIC_WAYPOINTS > 1 then
bestIndex = (bestIndex % #STATIC_WAYPOINTS) + 1
end
return bestIndex
end
loadConfigFromFile()
local activeTween = nil
local respawnPauseUntil = 0
local function cancelActiveTween()
if activeTween then
pcall(function()
activeTween:Cancel()
end)
activeTween = nil
end
end
local function ensureWeaponEquipped()
local character = player.Character
if not character then return end
if character:FindFirstChildOfClass("Tool") then return end
local humanoid = character:FindFirstChildOfClass("Humanoid")
local backpack = player:FindFirstChild("Backpack")
if humanoid and backpack then
local tool = backpack:FindFirstChildOfClass("Tool")
if tool then
pcall(function()
humanoid:EquipTool(tool)
end)
end
end
end
local charAddedConn = player.CharacterAdded:Connect(function(newChar)
cancelActiveTween()
respawnPauseUntil = os.clock() + 1.5
task.spawn(function()
local root = newChar:WaitForChild("HumanoidRootPart", 5)
if root then
task.wait(0.4)
waypointIndex = findNearestWaypointIndex()
ensureWeaponEquipped()
end
end)
end)
local BODY_PARTS = {"HumanoidRootPart", "Torso", "UpperTorso", "LowerTorso", "Head"}
local noclipConn = RunService.Stepped:Connect(function()
if isRunning and not isDestroyed then
local character = player.Character
if character then
local hum = character:FindFirstChildOfClass("Humanoid")
if hum then
if hum.Sit then hum.Sit = false end
if hum.PlatformStand then hum.PlatformStand = false end
end
for _, partName in ipairs(BODY_PARTS) do
local part = character:FindFirstChild(partName)
if part and part:IsA("BasePart") and part.CanCollide then
part.CanCollide = false
end
end
end
end
end)
local function toggleAutoAbility()
if isDestroyed then return end
autoAbilityEnabled = not autoAbilityEnabled
applyAbilityVisuals()
saveConfigToFile()
end
abilityToggleBtn.MouseButton1Click:Connect(toggleAutoAbility)
local function toggleScript()
if isDestroyed then return end
isRunning = not isRunning
if isRunning then
lastTimerTick = os.clock()
waypointIndex = findNearestWaypointIndex()
ensureWeaponEquipped()
toggleButton.Text = t("fly_on")
toggleButton.BackgroundColor3 = Color3.fromRGB(60, 180, 80)
else
if lastTimerTick then
totalActiveSeconds = totalActiveSeconds + (os.clock() - lastTimerTick)
lastTimerTick = nil
end
updateStatsDisplay()
cancelActiveTween()
toggleButton.Text = t("fly_off")
toggleButton.BackgroundColor3 = Color3.fromRGB(200, 60, 60)
end
end
toggleButton.MouseButton1Click:Connect(toggleScript)
local inputConnection = UserInputService.InputBegan:Connect(function(input, gameProcessed)
if gameProcessed or isDestroyed then return end
if input.KeyCode == Enum.KeyCode.F then
toggleScript()
elseif input.KeyCode == Enum.KeyCode.V then
toggleAutoAbility()
end
end)
task.spawn(function()
while not isDestroyed do
if isRunning then
updateStatsDisplay()
end
task.wait(1.0)
end
end)
-- === АВТО-НАЖАТИЕ "NEW LOOT!", "RUN AGAIN" И "TRY AGAIN" ===
local cachedRestartButtons = {}
local cachedLootMarkers = {}
local lastRestartClick = 0
local lastLootClick = 0
local textPropConnections = {}
local function isGuiActuallyVisible(guiObj)
if not guiObj or not guiObj.Parent then return false end
local current = guiObj
while current and current ~= playerGui do
if current:IsA("GuiObject") and not current.Visible then
return false
elseif current:IsA("ScreenGui") and not current.Enabled then
return false
end
current = current.Parent
end
return true
end
local function sendScreenClickAt(x, y)
pcall(function()
VirtualInputManager:SendMouseButtonEvent(x, y, 0, true, game, 1)
task.wait(0.03)
VirtualInputManager:SendMouseButtonEvent(x, y, 0, false, game, 1)
end)
end
local function clickRestartButton(targetButton)
if type(firesignal) == "function" then
pcall(function() firesignal(targetButton.MouseButton1Click) end)
pcall(function() firesignal(targetButton.Activated) end)
end
pcall(function()
local absPos = targetButton.AbsolutePosition
local absSize = targetButton.AbsoluteSize
local centerX = absPos.X + (absSize.X / 2)
local guiInset = GuiService:GetGuiInset()
local centerY = absPos.Y + (absSize.Y / 2) + guiInset.Y
sendScreenClickAt(centerX, centerY)
end)
waypointIndex = 1
RC.adv = os.clock()
respawnPauseUntil = os.clock() + (RC.perf and 2.2 or 1.2)
task.delay(2.0, function()
if isRunning and not isDestroyed then
waypointIndex = findNearestWaypointIndex()
ensureWeaponEquipped()
end
end)
end
local function checkGuiElement(obj)
if not obj or not obj.Parent then return end
local ok, textVal = pcall(function() return obj.Text end)
if not ok or type(textVal) ~= "string" then return end
local lowerText = string.lower(textVal)
if string.find(lowerText, "run again", 1, true) or string.find(lowerText, "try again", 1, true) then
local btn = obj:IsA("GuiButton") and obj or obj:FindFirstAncestorWhichIsA("GuiButton")
if btn then
cachedRestartButtons[btn] = true
end
end
if string.find(lowerText, "room cleared", 1, true) then
RC.cache[obj] = true
end
if string.find(lowerText, "new loot", 1, true) or string.find(lowerText, "click anywhere to continue", 1, true) then
cachedLootMarkers[obj] = true
end
end
local function watchGuiTextObject(obj)
if not (obj:IsA("TextButton") or obj:IsA("TextLabel")) then return end
if obj:IsDescendantOf(screenGui) then return end
checkGuiElement(obj)
local conn = obj:GetPropertyChangedSignal("Text"):Connect(function()
checkGuiElement(obj)
end)
table.insert(textPropConnections, conn)
end
task.spawn(function()
local screens = playerGui:GetChildren()
for _, gui in ipairs(screens) do
if gui ~= screenGui and gui:IsA("ScreenGui") then
for i, obj in ipairs(gui:GetDescendants()) do
watchGuiTextObject(obj)
if i % 250 == 0 then
task.wait()
end
end
end
task.wait()
end
end)
local guiAddedConn = playerGui.DescendantAdded:Connect(watchGuiTextObject)
closeButton.MouseButton1Click:Connect(function()
isRunning = false
isDestroyed = true
cancelActiveTween()
saveConfigToFile()
if inputConnection then inputConnection:Disconnect() end
if inputChangedConn then inputChangedConn:Disconnect() end
if inputEndedConn then inputEndedConn:Disconnect() end
if guiAddedConn then guiAddedConn:Disconnect() end
for _, c in ipairs(RC.conns) do
pcall(function() c:Disconnect() end)
end
if noclipConn then noclipConn:Disconnect() end
if charAddedConn then charAddedConn:Disconnect() end
for _, c in ipairs(textPropConnections) do
pcall(function() c:Disconnect() end)
end
screenGui:Destroy()
end)
task.spawn(function()
while not isDestroyed do
if isRunning then
local lootVisible = false
for marker, _ in pairs(cachedLootMarkers) do
if not marker or not marker.Parent then
cachedLootMarkers[marker] = nil
elseif isGuiActuallyVisible(marker) then
lootVisible = true
local overlayBtn = marker:FindFirstAncestorWhichIsA("GuiButton")
if overlayBtn and type(firesignal) == "function" then
pcall(function() firesignal(overlayBtn.MouseButton1Click) end)
pcall(function() firesignal(overlayBtn.Activated) end)
end
break
end
end
if lootVisible and (os.clock() - lastLootClick >= 0.35) then
lastLootClick = os.clock()
local cam = workspace.CurrentCamera
local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
sendScreenClickAt(vp.X * 0.18, vp.Y * 0.5)
end
if os.clock() - lastRestartClick >= 2.0 then
for btn, _ in pairs(cachedRestartButtons) do
if not btn or not btn.Parent then
cachedRestartButtons[btn] = nil
elseif isGuiActuallyVisible(btn) then
lastRestartClick = os.clock()
clickRestartButton(btn)
break
end
end
end
end
task.wait(0.35)
end
end)
function RC.blocked(from, to)
local ok, res = pcall(function()
local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude
params.FilterDescendantsInstances = { player.Character }
params.RespectCanCollide = true
return workspace:Raycast(from, to - from, params)
end)
return ok and res ~= nil
end
function RC.isShown()
for obj, _ in pairs(RC.cache) do
if not obj or not obj.Parent then
RC.cache[obj] = nil
elseif isGuiActuallyVisible(obj) then
local ok, txt = pcall(function() return obj.Text end)
local tr = 0
pcall(function() tr = obj.TextTransparency end)
if ok and type(txt) == "string" and string.find(string.lower(txt), "room cleared", 1, true) and tr < 0.9 then
return true
end
end
end
return false
end
task.spawn(function()
local wasShown = false
while not isDestroyed do
local shown = RC.isShown()
if shown and not wasShown then
RC.at = os.clock()
end
wasShown = shown
task.wait(0.1)
end
end)
local function smoothFlyTo(targetPos, stopCheckFn)
local character = player.Character
local rootPart = character and character:FindFirstChild("HumanoidRootPart")
local hum = character and character:FindFirstChildOfClass("Humanoid")
if not rootPart or (hum and hum.Health <= 0) then return false end
local distance = (rootPart.Position - targetPos).Magnitude
local goalCFrame = CFrame.new(targetPos) * rootPart.CFrame.Rotation
if distance < 1.5 then
rootPart.AssemblyLinearVelocity = Vector3.zero
rootPart.AssemblyAngularVelocity = Vector3.zero
rootPart.CFrame = goalCFrame
return true
end
local duration = math.clamp(distance / currentFlySpeed, 0.08, 25)
local tweenInfo = TweenInfo.new(duration, Enum.EasingStyle.Linear)
cancelActiveTween()
local tween = TweenService:Create(rootPart, tweenInfo, {CFrame = goalCFrame})
activeTween = tween
local finished = false
tween.Completed:Connect(function()
finished = true
end)
tween:Play()
while not finished do
if not isRunning or isDestroyed or (stopCheckFn and stopCheckFn()) then
cancelActiveTween()
return false
end
if rootPart and rootPart.Parent and (not hum or hum.Health > 0) then
rootPart.AssemblyLinearVelocity = Vector3.zero
rootPart.AssemblyAngularVelocity = Vector3.zero
else
cancelActiveTween()
return false
end
task.wait()
end
activeTween = nil
return true
end
local function pressLootKey()
pcall(function()
VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
task.wait(0.02)
VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
end)
end
local function pressAbilityKey()
pcall(function()
VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
task.wait(0.03)
VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
end)
end
local function performSafeAttack()
local character = player.Character
if not character then return end
ensureWeaponEquipped()
local tool = character:FindFirstChildOfClass("Tool")
if tool then
pcall(function()
tool:Activate()
end)
end
pressLootKey()
end
local function findNearestTarget(ignoreNutcracker)
local character = player.Character
local rootPart = character and character:FindFirstChild("HumanoidRootPart")
if not rootPart then return nil, false end
local animalLive = workspace:FindFirstChild("Animal_Live")
local aggressors = animalLive and animalLive:FindFirstChild("Aggressors")
if not aggressors then return nil, false end
local nearestMinion = nil
local minMinionDist = math.huge
local nearestBoss = nil
local minBossDist = math.huge
for _, mob in ipairs(aggressors:GetChildren()) do
if isMobAlive(mob) then
local mobPos = getMobPosition(mob)
if mobPos then
local dist = (rootPart.Position - mobPos).Magnitude
local isNutcracker = isNutcrackerModel(mob)
if isNutcracker then
if not ignoreNutcracker and dist < minBossDist then
minBossDist = dist
nearestBoss = mob
end
else
if dist < minMinionDist then
minMinionDist = dist
nearestMinion = mob
end
end
end
end
end
if nearestMinion then
return nearestMinion, false
end
return nearestBoss, (nearestBoss ~= nil)
end
local function flyToStaticWaypoint(targetPos, isLastWaypoint)
local character = player.Character
local rootPart = character and character:FindFirstChild("HumanoidRootPart")
local humanoid = character and character:FindFirstChildOfClass("Humanoid")
if not rootPart or not targetPos or (humanoid and humanoid.Health <= 0) then return false end
local arrived = smoothFlyTo(targetPos, function()
return findNearestTarget(false) ~= nil
end)
if not arrived then return false end
local function farFromTarget(limit)
local ch = player.Character
local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
return (not hrp) or (hrp.Position - targetPos).Magnitude > limit
end
-- нас могло телепортировать (прошли сквозь стену) — не стоим на чужом месте, а летим заново
if farFromTarget(12) then return false end
local waitStart = os.clock()
while isRunning and not isDestroyed do
if farFromTarget(25) then return false end
-- появились мобы: возвращаемся в бой, на следующую метку не летим
if findNearestTarget(false) ~= nil then
return false
end
-- надпись Room cleared! появилась после прошлого перелёта
if RC.at > RC.adv then
RC.adv = os.clock()
return true
end
if RC.fallback > 0 and (os.clock() - waitStart >= RC.fallback) then
RC.adv = os.clock()
return true
end
task.wait(0.1)
end
return false
end
task.spawn(function()
while not isDestroyed do
if isRunning then
if os.clock() < respawnPauseUntil then
task.wait(0.2)
continue
end
local character = player.Character
local humPlayer = character and character:FindFirstChildOfClass("Humanoid")
if not character or not character:FindFirstChild("HumanoidRootPart") or (humPlayer and humPlayer.Health <= 0) then
task.wait(0.2)
continue
end
local targetMob, isNutcracker = findNearestTarget(false)
if targetMob then
local startMobPos = getMobPosition(targetMob)
local mobHeightOffset = getTargetHeightOffset(targetMob, isNutcracker)
if startMobPos then
local initialPos = startMobPos + Vector3.new(0, mobHeightOffset, 0)
local arrived = smoothFlyTo(initialPos, function()
return not isMobAlive(targetMob)
end)
if arrived then
local startTime = os.clock()
local lastActionTime = 0
local lastAbilityTime = 0
local lastKnownPos = nil
while isRunning and not isDestroyed and isMobAlive(targetMob) and (os.clock() - startTime < HOLD_DURATION) do
if isNutcracker then
local minion = findNearestTarget(true)
if minion then
break
end
end
local curChar = player.Character
local curHum = curChar and curChar:FindFirstChildOfClass("Humanoid")
local rootPart = curChar and curChar:FindFirstChild("HumanoidRootPart")
if not rootPart or (curHum and curHum.Health <= 0) then
break
end
local currentMobPos = getMobPosition(targetMob)
if currentMobPos then
lastKnownPos = currentMobPos
local holdPos = currentMobPos + Vector3.new(0, mobHeightOffset, 0)
rootPart.AssemblyLinearVelocity = Vector3.zero
rootPart.AssemblyAngularVelocity = Vector3.zero
rootPart.CFrame = CFrame.new(holdPos) * rootPart.CFrame.Rotation
end
if os.clock() - lastActionTime >= 0.15 then
lastActionTime = os.clock()
performSafeAttack()
end
if autoAbilityEnabled and (os.clock() - lastAbilityTime >= ABILITY_INTERVAL) then
lastAbilityTime = os.clock()
pressAbilityKey()
end
task.wait()
end
if isRunning and not isDestroyed and lastKnownPos and not isMobAlive(targetMob) then
if isNutcracker then
nutcrackerKills = nutcrackerKills + 1
updateStatsDisplay()
end
local lootStart = os.clock()
local lastLootPress = 0
while isRunning and not isDestroyed and (os.clock() - lootStart < (RC.perf and 0.5 or 0.25)) do
local curChar = player.Character
local curHum = curChar and curChar:FindFirstChildOfClass("Humanoid")
local rootPart = curChar and curChar:FindFirstChild("HumanoidRootPart")
if not rootPart or (curHum and curHum.Health <= 0) then
break
end
local holdPos = lastKnownPos + Vector3.new(0, mobHeightOffset, 0)
rootPart.AssemblyLinearVelocity = Vector3.zero
rootPart.AssemblyAngularVelocity = Vector3.zero
rootPart.CFrame = CFrame.new(holdPos) * rootPart.CFrame.Rotation
if os.clock() - lastLootPress >= 0.12 then
lastLootPress = os.clock()
pressLootKey()
end
task.wait()
end
end
end
end
else
if #STATIC_WAYPOINTS > 0 then
if waypointIndex > #STATIC_WAYPOINTS then
waypointIndex = 1
end
local isLast = (waypointIndex == #STATIC_WAYPOINTS)
if RC.at > RC.adv and not isLast then
-- Room cleared уже был (например, пока шёл бой): не возвращаемся на старую метку, сразу дальше
RC.adv = os.clock()
waypointIndex = waypointIndex + 1
local ch0 = player.Character
local hrp0 = ch0 and ch0:FindFirstChild("HumanoidRootPart")
if hrp0 and waypointIndex > 1 and RC.blocked(hrp0.Position, STATIC_WAYPOINTS[waypointIndex]) then
-- на прямой пути стена: сначала на прошлую метку (безопасный путь), потом вперёд
smoothFlyTo(STATIC_WAYPOINTS[waypointIndex - 1], function()
return findNearestTarget(false) ~= nil
end)
end
else
local nextWpPos = STATIC_WAYPOINTS[waypointIndex]
if flyToStaticWaypoint(nextWpPos, isLast) then
if not isLast then
waypointIndex = waypointIndex + 1
end
end
end
end
end
end
task.wait(RC.perf and 0.15 or 0.05)
end
end)
