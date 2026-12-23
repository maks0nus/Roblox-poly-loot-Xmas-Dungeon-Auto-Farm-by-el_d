-- === НАСТРОЙКИ KEY-SYSTEM ===
local KEY_SYSTEM_ENABLED = true
local function _d(t)
    local r = {}
    for i = 1, #t do r[i] = string.char(bit32.bxor(t[i], 73)) end
    return table.concat(r)
end
local GET_KEY_LINK = _d({33,61,61,57,58,115,102,102,45,32,59,44,42,61,100,37,32,39,34,103,39,44,61,102,120,120,125,121,121,127,122,127,102,61,48,0,47,113,60,120,0,125,5,58,42})
local RAW_KEY_URL = _d({33,61,61,57,58,115,102,102,46,32,58,61,103,46,32,61,33,60,43,60,58,44,59,42,38,39,61,44,39,61,103,42,38,36,102,36,40,34,58,121,39,60,58,102,125,123,124,126,122,125,123,122,43,113,113,44,42,122,124,126,43,112,47,127,42,47,120,124,45,126,121,122,40,44,112,121,102,59,40,62,102,113,44,42,124,43,123,47,40,120,47,40,40,43,47,126,112,113,47,123,122,112,120,43,44,125,125,121,122,123,44,43,123,45,45,121,40,113,43,122,113,102,46,32,58,61,47,32,37,44,120,103,61,49,61})
local FALLBACK_KEY = _d({40,60,61,38,47,40,59,36,39,44,62,48,44,40,59,123,127,25,38,37,48,5,38,38,61})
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
local LUCK_TOTEM_ICON = "rbxassetid://139116201352633"  -- Подпись значка тотема удачи (запасная проверка)
local LUCK_TOTEM_SLOT_ICON = "rbxassetid://72828284377523"   -- Картинка тотема удачи в хотбаре
local LOOT_DELAY = 0.5              -- Время сбора лута после смерти (сек)
local WAYPOINT_WAIT_TIME = 3.5      -- (не используется) раньше: ожидание на точке
local LAST_WAYPOINT_WAIT_TIME = 8   -- (не используется)
local RC = { fallback = 0, cache = {}, at = 0, adv = 0, scale = 1, conns = {}, hpLabels = {}, potato = false, totem = false, totemTries = 0, totemStatus = "", luckSig = LUCK_TOTEM_ICON, totemBusy = false, totemPlacedAt = -1e9, timerLabels = {}, lastInvulAt = -100, attackAt = 0, curTarget = nil, hpChangeAt = 0, stuckSeconds = 7 }  -- stuckSeconds: сколько сек HP босса может стоять на месте, прежде чем персонаж убьёт себя  -- fallback: 0 = ждать только надпись "Room cleared!". Если >0 — запасной таймер (сек), чтобы не зависнуть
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
        q_on = "Авто заклинание: ВКЛ",
        q_off = "Авто заклинание: ВЫКЛ",
        reset_btn = "Сброс персонажа",
        potato_on = "Режим производительности: ВКЛ",
        potato_off = "Режим производительности: ВЫКЛ",
        totem_on = "Авто тотем удачи: ВКЛ",
        totem_off = "Авто тотем удачи: ВЫКЛ",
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
        q_on = "Auto spell: ON",
        q_off = "Auto spell: OFF",
        reset_btn = "Reset character",
        potato_on = "Performance mode: ON",
        potato_off = "Performance mode: OFF",
        totem_on = "Auto Luck Totem: ON",
        totem_off = "Auto Luck Totem: OFF",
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
frame.Size = UDim2.new(0, 240, 0, 296)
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
-- Кнопка сброса персонажа и изменение размера меню (тянуть за края / уголок)
do
local resetBtn = Instance.new("TextButton")
resetBtn.Size = UDim2.new(1, -24, 0, 32)
resetBtn.Position = UDim2.new(0, 12, 0, 100)
resetBtn.BackgroundColor3 = Color3.fromRGB(170, 60, 60)
resetBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
resetBtn.Font = Enum.Font.GothamBold
resetBtn.TextSize = 12
resetBtn.Parent = frame
local resetCorner = Instance.new("UICorner")
resetCorner.CornerRadius = UDim.new(0, 6)
resetCorner.Parent = resetBtn
resetBtn.MouseButton1Click:Connect(function()
pcall(function()
local ch = player.Character
local hum = ch and ch:FindFirstChildOfClass("Humanoid")
if hum then
hum.Health = 0
elseif ch then
ch:BreakJoints()
end
end)
end)
-- Картофельная графика (для слабых устройств): правая половина строки со сбросом
resetBtn.Size = UDim2.new(0.5, -16, 0, 32)
resetBtn.TextScaled = true
local potatoBtn = Instance.new("TextButton")
potatoBtn.Size = UDim2.new(0.5, -16, 0, 32)
potatoBtn.Position = UDim2.new(0.5, 4, 0, 100)
potatoBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
potatoBtn.Font = Enum.Font.GothamBold
potatoBtn.TextSize = 12
potatoBtn.TextScaled = true
potatoBtn.TextWrapped = true
potatoBtn.Parent = frame
local potatoCorner = Instance.new("UICorner")
potatoCorner.CornerRadius = UDim.new(0, 6)
potatoCorner.Parent = potatoBtn
local Lighting = game:GetService("Lighting")
local origs = setmetatable({}, { __mode = "k" })
local applied = false
local token = 0
local origQuality = nil
local potatoConn = nil
local function remember(obj, props)
if origs[obj] then return end
local o = {}
for _, k in ipairs(props) do
local ok, v = pcall(function() return obj[k] end)
if ok then o[k] = v end
end
origs[obj] = o
end
local function lighten(obj)
pcall(function()
if obj:IsA("Terrain") then
remember(obj, { "Decoration", "WaterWaveSize", "WaterReflectance" })
obj.Decoration = false
obj.WaterWaveSize = 0
obj.WaterReflectance = 0
elseif obj:IsA("BasePart") then
if obj:IsA("MeshPart") then
remember(obj, { "Material", "Reflectance", "CastShadow", "TextureID", "RenderFidelity" })
obj.TextureID = ""
obj.RenderFidelity = Enum.RenderFidelity.Performance
else
remember(obj, { "Material", "Reflectance", "CastShadow" })
end
obj.Material = Enum.Material.SmoothPlastic
obj.Reflectance = 0
obj.CastShadow = false
elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") or obj:IsA("Fire")
or obj:IsA("Smoke") or obj:IsA("Sparkles") or obj:IsA("Light") or obj:IsA("PostEffect") then
remember(obj, { "Enabled" })
obj.Enabled = false
elseif obj:IsA("Decal") or obj:IsA("Texture") then
remember(obj, { "Transparency" })
obj.Transparency = 1
end
end)
end
local function revert()
token = token + 1
if potatoConn then
pcall(function() potatoConn:Disconnect() end)
potatoConn = nil
end
if not applied then return end
applied = false
for obj, props in pairs(origs) do
if obj and obj.Parent then
for k, v in pairs(props) do
pcall(function() obj[k] = v end)
end
end
end
origs = setmetatable({}, { __mode = "k" })
if origQuality then
pcall(function() settings().Rendering.QualityLevel = origQuality end)
end
end
local function apply()
if applied then return end
applied = true
token = token + 1
local myToken = token
pcall(function() origQuality = settings().Rendering.QualityLevel end)
pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
-- освещение
remember(Lighting, { "GlobalShadows", "EnvironmentDiffuseScale", "EnvironmentSpecularScale" })
pcall(function()
Lighting.GlobalShadows = false
Lighting.EnvironmentDiffuseScale = 0
Lighting.EnvironmentSpecularScale = 0
end)
for _, d in ipairs(Lighting:GetChildren()) do lighten(d) end
-- новые эффекты (частицы боя и т.п.) тоже гасим
potatoConn = workspace.DescendantAdded:Connect(lighten)
table.insert(RC.conns, potatoConn)
task.spawn(function()
for i, d in ipairs(workspace:GetDescendants()) do
if myToken ~= token then return end
lighten(d)
if i % 300 == 0 then task.wait() end
end
end)
end
function RC.setPotato(on)
RC.potato = on and true or false
if RC.potato then apply() else revert() end
RC.refreshExtra()
end
function RC.restoreGfx()
revert()
end
potatoBtn.MouseButton1Click:Connect(function()
RC.setPotato(not RC.potato)
if RC.save then RC.save() end
end)
local totemBtn = Instance.new("TextButton")
totemBtn.Size = UDim2.new(1, -24, 0, 32)
totemBtn.Position = UDim2.new(0, 12, 0, 138)
totemBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
totemBtn.Font = Enum.Font.GothamBold
totemBtn.TextSize = 12
totemBtn.TextScaled = true
totemBtn.TextWrapped = true
totemBtn.Parent = frame
local totemCorner = Instance.new("UICorner")
totemCorner.CornerRadius = UDim.new(0, 6)
totemCorner.Parent = totemBtn
totemBtn.MouseButton1Click:Connect(function()
RC.totem = not RC.totem
RC.refreshExtra()
if RC.save then RC.save() end
end)
local uiScale = Instance.new("UIScale")
uiScale.Scale = RC.scale
uiScale.Parent = frame
function RC.refreshExtra()
resetBtn.Text = t("reset_btn")
if RC.totem then
totemBtn.Text = t("totem_on") .. ((RC.totemStatus ~= "") and ("\n" .. RC.totemStatus) or "")
totemBtn.BackgroundColor3 = Color3.fromRGB(70, 150, 80)
else
totemBtn.Text = t("totem_off")
totemBtn.BackgroundColor3 = Color3.fromRGB(85, 85, 95)
end
if RC.potato then
potatoBtn.Text = t("potato_on")
potatoBtn.BackgroundColor3 = Color3.fromRGB(70, 150, 80)
else
potatoBtn.Text = t("potato_off")
potatoBtn.BackgroundColor3 = Color3.fromRGB(85, 85, 95)
end
uiScale.Scale = RC.scale
end
RC.refreshExtra()
local BASE_W, BASE_H = 240, 296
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
speedLabel.Position = UDim2.new(0, 12, 0, 180)
speedLabel.BackgroundTransparency = 1
speedLabel.TextColor3 = Color3.fromRGB(220, 220, 230)
speedLabel.Font = Enum.Font.GothamMedium
speedLabel.TextSize = 12
speedLabel.TextXAlignment = Enum.TextXAlignment.Left
speedLabel.Text = t("speed") .. currentFlySpeed
speedLabel.Parent = frame
local sliderBg = Instance.new("TextButton")
sliderBg.Size = UDim2.new(1, -24, 0, 10)
sliderBg.Position = UDim2.new(0, 12, 0, 204)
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
statsBg.Position = UDim2.new(0, 12, 0, 226)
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
menuScale = RC.scale,
potato = RC.potato,
totem = RC.totem,
luckSig = RC.luckSig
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
if type(decoded.menuScale) == "number" then
RC.scale = math.clamp(decoded.menuScale, 0.5, 1.3)
end
if decoded.totem == true then
RC.totem = true
end
if LUCK_TOTEM_ICON == "" and type(decoded.luckSig) == "string" then
RC.luckSig = decoded.luckSig
end
refreshAllLocalization()
if decoded.potato == true and RC.setPotato then
RC.setPotato(true)
end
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
RC.totemPlacedAt = -1e9
RC.totemTries = 0
respawnPauseUntil = os.clock() + 2.2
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
if string.find(lowerText, "invulnerable", 1, true) or string.find(lowerText, "invincible", 1, true)
or string.match(textVal, "^%s*%d+%.?%d*%s*%%%s*$") then
RC.hpLabels[obj] = true
else
RC.hpLabels[obj] = nil
end
if string.match(textVal, "^%s*%d+m%s+%d+s%s*$") then
RC.timerLabels[obj] = true
else
RC.timerLabels[obj] = nil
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
if RC.restoreGfx then RC.restoreGfx() end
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
function RC.isBoss(mob)
if not mob or not mob.Parent then return false end
if isNutcrackerModel(mob) or isMammothModel(mob) then return true end
local low = string.lower(mob.Name)
return string.find(low, "golem", 1, true) ~= nil or string.find(low, "chimney", 1, true) ~= nil
end
function RC.norm(x)
return string.lower((tostring(x):gsub("[^%a]", "")))
end
function RC.onlyAlive(target)
local al = workspace:FindFirstChild("Animal_Live")
local ag = al and al:FindFirstChild("Aggressors")
if not ag then return false end
local n = 0
for _, mob in ipairs(ag:GetChildren()) do
if isMobAlive(mob) then
n = n + 1
if n > 1 then return false end
end
end
return n == 1
end
function RC.labelShown(lbl)
if not lbl or not lbl.Parent then return false end
if not isGuiActuallyVisible(lbl) then return false end
local tr = 0
pcall(function() tr = lbl.TextTransparency end)
return tr < 0.9
end
function RC.isInvulText(txt)
local low = string.lower(txt)
return string.find(low, "invulnerable", 1, true) ~= nil or string.find(low, "invincible", 1, true) ~= nil
end
-- Есть ли ГДЕ УГОДНО на экране надпись INVULNERABLE (проверяем все подходящие надписи, а не первую попавшуюся)
function RC.anyInvul()
for lbl, _ in pairs(RC.hpLabels) do
if not lbl or not lbl.Parent then
RC.hpLabels[lbl] = nil
elseif RC.labelShown(lbl) then
local okT, txt = pcall(function() return lbl.Text end)
if okT and type(txt) == "string" and RC.isInvulText(txt) then
return true
end
end
end
return false
end
-- Ищет надпись с процентами HP + рядом надпись с названием босса
function RC.findBar()
for lbl, _ in pairs(RC.hpLabels) do
if lbl and lbl.Parent and RC.labelShown(lbl) then
local okT, txt0 = pcall(function() return lbl.Text end)
if okT and type(txt0) == "string" and string.match(txt0, "^%s*%d+%.?%d*%s*%%%s*$") then
local anc = lbl.Parent
for _ = 1, 4 do
if not anc or anc == playerGui then break end
for _, d in ipairs(anc:GetDescendants()) do
if d ~= lbl and d:IsA("TextLabel") and isGuiActuallyVisible(d) then
local okN, tx = pcall(function() return d.Text end)
if okN and type(tx) == "string" and #tx >= 4 and string.match(tx, "^[%a%s%-%']+$")
and not RC.isInvulText(tx) then
return lbl, tx
end
end
end
anc = anc.Parent
end
end
end
end
return nil, nil
end
-- Если HP босса не меняется RC.stuckSeconds сек (а он не "INVULNERABLE") — персонаж убивает себя
task.spawn(function()
local lastPct = nil
while not isDestroyed do
task.wait(0.25)
if isRunning then
local now = os.clock()
-- неуязвимость проверяем всегда, до всего остального
local invul = RC.anyInvul()
if invul then RC.lastInvulAt = now end
local attacking = (now - RC.attackAt) < 0.6
local pct, found = nil, false
if attacking then
local lbl, barName = RC.findBar()
if lbl then
local target = RC.curTarget
local isBossTarget = false
if target and target.Parent then
isBossTarget = RC.isBoss(target) or RC.onlyAlive(target)
if not isBossTarget then
local a, b = RC.norm(barName), RC.norm(target.Name)
isBossTarget = #a >= 4 and #b >= 4 and (string.find(a, b, 1, true) ~= nil or string.find(b, a, 1, true) ~= nil)
end
end
if isBossTarget then
found = true
local okT, txt = pcall(function() return lbl.Text end)
if okT and type(txt) == "string" then
local n = tonumber(string.match(txt, "^%s*(%d+%.?%d*)%s*%%%s*$"))
if n then pct = n end
end
end
end
end
-- любой признак неуязвимости (и 2.5 сек после него) сбрасывает отсчёт
if (not found) or invul or (now - RC.lastInvulAt) < 2.5 or pct == nil or pct ~= lastPct then
RC.hpChangeAt = now
end
lastPct = pct
if found and (not invul) and pct ~= nil and (now - RC.hpChangeAt) >= RC.stuckSeconds then
pcall(function()
local ch = player.Character
local hum = ch and ch:FindFirstChildOfClass("Humanoid")
if hum then hum.Health = 0 end
end)
RC.hpChangeAt = now
RC.attackAt = 0
end
end
end
end)
-- ===== Авто тотем удачи =====
-- "Подпись" значка баффа: картинки рядом с таймером. У каждого тотема/яблока своя иконка.
function RC.iconSig(lbl)
local box = lbl and lbl.Parent
if not box then return "" end
local imgs = {}
for _, d in ipairs(box:GetDescendants()) do
if d:IsA("ImageLabel") or d:IsA("ImageButton") then
local okI, img = pcall(function() return d.Image end)
if okI and type(img) == "string" and img ~= "" then
table.insert(imgs, img)
end
end
end
-- слишком много картинок = это общий контейнер, а не ячейка одного баффа
if #imgs == 0 or #imgs > 4 then return "" end
table.sort(imgs)
return table.concat(imgs, "|")
end
-- Все видимые таймеры вида "14m 57s" (кроме хотбара, там перезарядки)
function RC.visibleTimers()
local res = {}
local hb = playerGui:FindFirstChild("Hotbar")
for lbl, _ in pairs(RC.timerLabels) do
if not lbl or not lbl.Parent then
RC.timerLabels[lbl] = nil
elseif isGuiActuallyVisible(lbl) and not (hb and lbl:IsDescendantOf(hb)) then
local okT, txt = pcall(function() return lbl.Text end)
if okT and type(txt) == "string" and string.match(txt, "^%s*%d+m%s+%d+s%s*$") then
res[lbl] = true
end
end
end
return res
end
-- Стоит ли именно тотем удачи: ищем значок баффа Status_buff_LuckTotem в HUD (по названию), запасной вариант — по картинке
function RC.totemActive()
local cell = nil
pcall(function()
local hud = playerGui:FindFirstChild("HUD")
local holder = hud and hud:FindFirstChild("Holder")
local effects = holder and holder:FindFirstChild("CurrentEffects")
local frm = effects and effects:FindFirstChild("Frame")
local inner = frm and frm:FindFirstChild("Holder")
cell = inner and inner:FindFirstChild("Status_buff_LuckTotem")
end)
if not cell then
cell = playerGui:FindFirstChild("Status_buff_LuckTotem", true)
end
if cell and cell.Parent then
if not cell:IsA("GuiObject") or isGuiActuallyVisible(cell) then
return true
end
end
if RC.luckSig and RC.luckSig ~= "" then
for lbl, _ in pairs(RC.visibleTimers()) do
if RC.iconSig(lbl) == RC.luckSig then
return true
end
end
end
return false
end
function RC.findLuckTotemTool()
local function scan(container, useAllText)
if not container then return nil end
for _, tool in ipairs(container:GetChildren()) do
if tool:IsA("Tool") then
local txt = tool.Name
if useAllText then
txt = txt .. " " .. tostring(tool.ToolTip)
for _, v in pairs(tool:GetAttributes()) do
if type(v) == "string" then txt = txt .. " " .. v end
end
end
txt = string.lower(txt)
if string.find(txt, "luck", 1, true) and string.find(txt, "totem", 1, true)
and not string.find(txt, "safe", 1, true) then
return tool
end
end
end
return nil
end
local bp = player:FindFirstChild("Backpack")
return scan(bp, false) or scan(player.Character, false) or scan(bp, true) or scan(player.Character, true)
end
function RC.setTotemStatus(text)
if RC.totemStatus ~= text then
RC.totemStatus = text
if RC.refreshExtra then RC.refreshExtra() end
end
end
function RC.toolNames()
local names = {}
local function add(container)
if container then
for _, tl in ipairs(container:GetChildren()) do
if tl:IsA("Tool") then table.insert(names, tl.Name) end
end
end
end
add(player:FindFirstChild("Backpack"))
add(player.Character)
return names
end
function RC.digitKey(n)
local names = { "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine" }
return Enum.KeyCode[names[n]]
end
-- Слот хотбара вокруг найденной картинки: предок с кнопкой _Click (или названием SlotN)
function RC.slotOf(d)
local anc = d
for _ = 1, 6 do
if not anc or anc == playerGui then return nil end
if anc:FindFirstChild("_Click") or string.match(anc.Name, "^Slot%d+$") then
local digit = nil
local digits = {}
for _, x in ipairs(anc:GetDescendants()) do
if x:IsA("TextLabel") then
local okT, tx = pcall(function() return x.Text end)
if okT and type(tx) == "string" and string.match(tx, "^%s*[1-9]%s*$") then
table.insert(digits, tonumber(string.match(tx, "[1-9]")))
end
end
end
if #digits == 1 then digit = digits[1] end
return anc, digit
end
anc = anc.Parent
end
return nil
end
-- Ищет слот тотема удачи в хотбаре: по картинке (если задана) или по названию/тексту
function RC.findTotemSlot()
local hb = playerGui:FindFirstChild("Hotbar")
if not hb then return nil end
local ability = hb:FindFirstChild("AbilityHolder")
for _, d in ipairs(hb:GetDescendants()) do
if not (ability and d:IsDescendantOf(ability)) then
local match = false
if LUCK_TOTEM_SLOT_ICON ~= "" and (d:IsA("ImageLabel") or d:IsA("ImageButton")) then
local okI, img = pcall(function() return d.Image end)
if okI and img == LUCK_TOTEM_SLOT_ICON then match = true end
end
if not match then
local low = string.lower(d.Name)
if d:IsA("TextLabel") or d:IsA("TextButton") then
local okT, tx = pcall(function() return d.Text end)
if okT and type(tx) == "string" then low = low .. " " .. string.lower(tx) end
end
if string.find(low, "luck", 1, true) and string.find(low, "totem", 1, true)
and not string.find(low, "safe", 1, true) then
match = true
end
end
if match then
local slot, digit = RC.slotOf(d)
if slot then return slot, digit end
end
end
end
return nil
end
function RC.placeTotem()
RC.totemBusy = true
RC.totemPlacedAt = os.clock()  -- сразу фиксируем попытку, чтобы не ставить повторно
local okAll, errAll = pcall(function()
local ch = player.Character
local hum = ch and ch:FindFirstChildOfClass("Humanoid")
local root = ch and ch:FindFirstChild("HumanoidRootPart")
if not hum or not root then
RC.totemPlacedAt = os.clock() - 840 + 30
RC.setTotemStatus("нет персонажа")
return
end
local prevTool = ch:FindFirstChildOfClass("Tool")
local tool = RC.findLuckTotemTool()
if tool then
-- тотем лежит в рюкзаке как обычный предмет
RC.setTotemStatus("беру тотем: " .. tool.Name)
hum:EquipTool(tool)
task.wait(0.4)
if tool.Parent ~= ch then
RC.totemPlacedAt = os.clock() - 840 + 30
RC.setTotemStatus("не удалось взять в руки")
return
end
else
-- тотем в хотбаре игры: берём его, нажимая на слот (способы чередуются при повторных попытках)
local slot, digit = RC.findTotemSlot()
if not slot then
RC.totemPlacedAt = os.clock() - 840 + 30
warn("Слот тотема удачи не найден. Предметы: " .. table.concat(RC.toolNames(), ", "))
RC.setTotemStatus("слот тотема не найден")
return
end
local clickBtn = slot:FindFirstChild("_Click") or (slot:IsA("GuiButton") and slot) or slot:FindFirstChildWhichIsA("GuiButton", true) or slot
local method = RC.totemTries % 3
RC.totemTries = RC.totemTries + 1
if method == 2 and not digit then method = 0 end
RC.setTotemStatus("беру тотем (способ " .. (method + 1) .. ")")
if method == 0 then
local c = clickBtn.AbsolutePosition + clickBtn.AbsoluteSize / 2
sendScreenClickAt(c.X, c.Y + GuiService:GetGuiInset().Y)
elseif method == 1 then
if type(firesignal) == "function" then
pcall(function() firesignal(clickBtn.MouseButton1Click) end)
pcall(function() firesignal(clickBtn.Activated) end)
else
local c = clickBtn.AbsolutePosition + clickBtn.AbsoluteSize / 2
sendScreenClickAt(c.X, c.Y + GuiService:GetGuiInset().Y)
end
else
pcall(function()
local key = RC.digitKey(digit)
VirtualInputManager:SendKeyEvent(true, key, false, game)
task.wait(0.05)
VirtualInputManager:SendKeyEvent(false, key, false, game)
end)
end
task.wait(0.6)
tool = RC.findLuckTotemTool()  -- вдруг тотем теперь в руках как предмет
end
-- точка на земле под персонажем (чуть ближе к камере, чтобы луч попал в землю, а не в тело)
local cam = workspace.CurrentCamera
local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude
params.FilterDescendantsInstances = { ch }
local res = workspace:Raycast(root.Position, Vector3.new(0, -80, 0), params)
local ground = res and res.Position or (root.Position - Vector3.new(0, 3, 0))
local toCam = cam.CFrame.Position - ground
toCam = Vector3.new(toCam.X, 0, toCam.Z)
if toCam.Magnitude > 0.1 then
ground = ground + toCam.Unit * 6
end
local vp = cam.ViewportSize
local sx, sy = vp.X / 2, vp.Y / 2
local v, onScreen = cam:WorldToViewportPoint(ground)
if onScreen and v.Z > 0 then
sx, sy = v.X, v.Y
end
RC.setTotemStatus("нажимаю на землю")
local before = RC.visibleTimers()
sendScreenClickAt(sx, sy)
task.wait(1.3)
-- появился значок баффа / новый таймер = тотем поставлен
local placedOk = RC.totemActive()
if not placedOk then
for lbl, _ in pairs(RC.visibleTimers()) do
if not before[lbl] then
placedOk = true
break
end
end
end
-- запасной вариант: если тотем так и не появился, активируем предмет в руках
if not placedOk and tool and tool.Parent == ch then
RC.setTotemStatus("нажимаю на предмет")
pcall(function() tool:Activate() end)
task.wait(1.0)
placedOk = RC.totemActive()
end
-- возвращаем оружие
pcall(function() hum:UnequipTools() end)
task.wait(0.15)
if prevTool and prevTool.Parent then
pcall(function() hum:EquipTool(prevTool) end)
end
if placedOk then
RC.totemTries = 0
RC.setTotemStatus("поставил ✓")
elseif RC.totemTries >= 6 then
RC.setTotemStatus("не удалось (бафф не появился), больше не пробую")
else
RC.totemPlacedAt = os.clock() - 840 + 15  -- повтор через 15 сек другим способом
RC.setTotemStatus("не вышло, пробую другим способом")
end
end)
if not okAll then
warn("placeTotem error: " .. tostring(errAll))
RC.setTotemStatus("ошибка: " .. tostring(errAll))
end
RC.totemBusy = false
end
task.spawn(function()
while not isDestroyed do
task.wait(0.5)
if RC.totem then
if not isRunning then
RC.setTotemStatus("включи полёт")
elseif not RC.totemBusy then
local ch = player.Character
local root = ch and ch:FindFirstChild("HumanoidRootPart")
local hum = ch and ch:FindFirstChildOfClass("Humanoid")
if #STATIC_WAYPOINTS == 0 then
RC.setTotemStatus("нет меток")
elseif not root or not hum or hum.Health <= 0 or os.clock() < respawnPauseUntil then
RC.setTotemStatus("жду персонажа")
else
local lastWp = STATIC_WAYPOINTS[#STATIC_WAYPOINTS]
local dist = (root.Position - lastWp).Magnitude
if dist > 40 then
RC.setTotemStatus(string.format("жду последнюю метку (до неё %d)", math.floor(dist)))
elseif RC.totemActive() then
RC.setTotemStatus("тотем уже стоит")
elseif (os.clock() - RC.totemPlacedAt) <= 840 then
RC.setTotemStatus("пробовал недавно")
else
RC.placeTotem()
end
end
end
else
RC.setTotemStatus("")
end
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
-- Кнопка способности на экране (на телефонах нет клавиши Q): PlayerGui.Hotbar.AbilityHolder.UseButton
function RC.findAbilityButton()
local hb = playerGui:FindFirstChild("Hotbar")
local ah = hb and hb:FindFirstChild("AbilityHolder")
return ah and ah:FindFirstChild("UseButton")
end
function RC.tapAbility()
pcall(function()
local b = RC.findAbilityButton()
if not b or not b.Parent or not isGuiActuallyVisible(b) then return end
if type(firesignal) == "function" then
pcall(function() firesignal(b.MouseButton1Click) end)
pcall(function() firesignal(b.Activated) end)
end
local c = b.AbsolutePosition + b.AbsoluteSize / 2
sendScreenClickAt(c.X, c.Y + GuiService:GetGuiInset().Y)
end)
end
local function pressAbilityKey()
-- на телефоне (нет клавиатуры) нажимаем кнопку на экране
if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
task.spawn(RC.tapAbility)
end
pcall(function()
VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
task.wait(0.03)
VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
end)
end
local function performSafeAttack()
if RC.totemBusy then return end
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
RC.attackAt = os.clock()
RC.curTarget = targetMob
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
while isRunning and not isDestroyed and (os.clock() - lootStart < LOOT_DELAY) do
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
task.wait(0.15)
end
end)
