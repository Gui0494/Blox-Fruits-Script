--[[
    ╔══════════════════════════════════════════════════════════════════════════════╗
    ║            BLOX FRUITS ULTIMATE v9.0 - ALL IN ONE EDITION                    ║
    ║                   Complete Script + Loader Integrated                         ║
    ║                        No External URL Required                               ║
    ╚══════════════════════════════════════════════════════════════════════════════╝
]]

-- ════════════════════════════════════════════════════════════════════════════════
-- LOADING UI
-- ════════════════════════════════════════════════════════════════════════════════

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer

local function ShowLoadingUI()
    pcall(function()
        if CoreGui:FindFirstChild("BloxUltimateLoader") then
            CoreGui.BloxUltimateLoader:Destroy()
        end
    end)
    
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "BloxUltimateLoader"
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.ResetOnSpawn = false
    
    pcall(function() ScreenGui.Parent = CoreGui end)
    if not ScreenGui.Parent then
        ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    end
    
    local Background = Instance.new("Frame")
    Background.Size = UDim2.new(1, 0, 1, 0)
    Background.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    Background.BackgroundTransparency = 0.3
    Background.BorderSizePixel = 0
    Background.Parent = ScreenGui
    
    local Container = Instance.new("Frame")
    Container.Size = UDim2.new(0, 400, 0, 180)
    Container.Position = UDim2.new(0.5, -200, 0.5, -90)
    Container.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
    Container.BorderSizePixel = 0
    Container.Parent = Background
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 15)
    Corner.Parent = Container
    
    local Stroke = Instance.new("UIStroke")
    Stroke.Color = Color3.fromRGB(100, 100, 255)
    Stroke.Thickness = 2
    Stroke.Parent = Container
    
    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, 0, 0, 40)
    Title.Position = UDim2.new(0, 0, 0, 20)
    Title.BackgroundTransparency = 1
    Title.Text = "💎 BLOX FRUITS ULTIMATE"
    Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    Title.TextSize = 22
    Title.Font = Enum.Font.GothamBold
    Title.Parent = Container
    
    local Version = Instance.new("TextLabel")
    Version.Size = UDim2.new(1, 0, 0, 20)
    Version.Position = UDim2.new(0, 0, 0, 55)
    Version.BackgroundTransparency = 1
    Version.Text = "v9.0 Platinum Edition"
    Version.TextColor3 = Color3.fromRGB(150, 150, 255)
    Version.TextSize = 14
    Version.Font = Enum.Font.Gotham
    Version.Parent = Container
    
    local Status = Instance.new("TextLabel")
    Status.Name = "Status"
    Status.Size = UDim2.new(1, -40, 0, 25)
    Status.Position = UDim2.new(0, 20, 0, 85)
    Status.BackgroundTransparency = 1
    Status.Text = "✅ Loading..."
    Status.TextColor3 = Color3.fromRGB(100, 255, 100)
    Status.TextSize = 14
    Status.Font = Enum.Font.Gotham
    Status.TextXAlignment = Enum.TextXAlignment.Left
    Status.Parent = Container
    
    local ProgressBG = Instance.new("Frame")
    ProgressBG.Size = UDim2.new(1, -40, 0, 8)
    ProgressBG.Position = UDim2.new(0, 20, 0, 115)
    ProgressBG.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
    ProgressBG.BorderSizePixel = 0
    ProgressBG.Parent = Container
    
    local ProgressCorner = Instance.new("UICorner")
    ProgressCorner.CornerRadius = UDim.new(0, 4)
    ProgressCorner.Parent = ProgressBG
    
    local ProgressFill = Instance.new("Frame")
    ProgressFill.Name = "Fill"
    ProgressFill.Size = UDim2.new(1, 0, 1, 0)
    ProgressFill.BackgroundColor3 = Color3.fromRGB(100, 100, 255)
    ProgressFill.BorderSizePixel = 0
    ProgressFill.Parent = ProgressBG
    
    local FillCorner = Instance.new("UICorner")
    FillCorner.CornerRadius = UDim.new(0, 4)
    FillCorner.Parent = ProgressFill
    
    local Percentage = Instance.new("TextLabel")
    Percentage.Size = UDim2.new(1, -40, 0, 20)
    Percentage.Position = UDim2.new(0, 20, 0, 128)
    Percentage.BackgroundTransparency = 1
    Percentage.Text = "100%"
    Percentage.TextColor3 = Color3.fromRGB(150, 150, 150)
    Percentage.TextSize = 12
    Percentage.Font = Enum.Font.Gotham
    Percentage.TextXAlignment = Enum.TextXAlignment.Right
    Percentage.Parent = Container
    
    local Credits = Instance.new("TextLabel")
    Credits.Size = UDim2.new(1, 0, 0, 20)
    Credits.Position = UDim2.new(0, 0, 1, -22)
    Credits.BackgroundTransparency = 1
    Credits.Text = "Free Script • No Key Required"
    Credits.TextColor3 = Color3.fromRGB(100, 100, 100)
    Credits.TextSize = 11
    Credits.Font = Enum.Font.Gotham
    Credits.Parent = Container
    
    -- Auto destroy after 2 seconds
    task.spawn(function()
        task.wait(2)
        pcall(function()
            local fade = TweenService:Create(Background, TweenInfo.new(0.5), {BackgroundTransparency = 1})
            fade:Play()
            fade.Completed:Wait()
            ScreenGui:Destroy()
        end)
    end)
    
    return ScreenGui
end

-- Show loading UI
ShowLoadingUI()

-- ════════════════════════════════════════════════════════════════════════════════
-- MAIN SCRIPT STARTS HERE
-- ════════════════════════════════════════════════════════════════════════════════

-- Aguarda carregamento completo
if not game:IsLoaded() then 
    game.Loaded:Wait() 
end
task.wait(0.5)

-- Verifica se é Blox Fruits
local placeId = game.PlaceId
local isBloxFruits = (placeId == 2753915549 or placeId == 4442272183 or placeId == 7449423635)

if not isBloxFruits then
    pcall(function()
        local name = game:GetService("MarketplaceService"):GetProductInfo(placeId).Name or ""
        isBloxFruits = (name:lower():find("blox") and name:lower():find("fruit"))
    end)
end

if not isBloxFruits then
    warn("[Blox Ultimate] This script only works on Blox Fruits!")
    return
end

-- Limpa instâncias anteriores
if getgenv().BloxUltimate then
    pcall(function()
        getgenv().BloxUltimate:Destroy()
    end)
end

-- ════════════════════════════════════════════════════════════════════════════════
-- SERVICES
-- ════════════════════════════════════════════════════════════════════════════════

local Services = setmetatable({}, {
    __index = function(self, service)
        local s = game:GetService(service)
        rawset(self, service, s)
        return s
    end
})

local Players = Services.Players
local ReplicatedStorage = Services.ReplicatedStorage
local RunService = Services.RunService
local TweenService = Services.TweenService
local HttpService = Services.HttpService
local TeleportService = Services.TeleportService
local VirtualInputManager = Services.VirtualInputManager
local UserInputService = Services.UserInputService
local Lighting = Services.Lighting
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer

-- ════════════════════════════════════════════════════════════════════════════════
-- UTILITIES
-- ════════════════════════════════════════════════════════════════════════════════

local Utils = {}

function Utils.GetCharacter()
    return LocalPlayer.Character
end

function Utils.GetHumanoid()
    local char = Utils.GetCharacter()
    return char and char:FindFirstChildOfClass("Humanoid")
end

function Utils.GetHRP()
    local char = Utils.GetCharacter()
    return char and char:FindFirstChild("HumanoidRootPart")
end

function Utils.IsAlive()
    local hum = Utils.GetHumanoid()
    return hum and hum.Health > 0
end

function Utils.GetPlayerData()
    return LocalPlayer:FindFirstChild("Data")
end

function Utils.GetLevel()
    local data = Utils.GetPlayerData()
    return data and data:FindFirstChild("Level") and data.Level.Value or 1
end

function Utils.Distance(pos1, pos2)
    if typeof(pos1) == "CFrame" then pos1 = pos1.Position end
    if typeof(pos2) == "CFrame" then pos2 = pos2.Position end
    return (pos1 - pos2).Magnitude
end

function Utils.Notify(title, text, duration)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = title or "Blox Ultimate",
            Text = text or "",
            Duration = duration or 3
        })
    end)
end

-- ════════════════════════════════════════════════════════════════════════════════
-- CONNECTION MANAGER
-- ════════════════════════════════════════════════════════════════════════════════

local ConnectionManager = {}
ConnectionManager.__index = ConnectionManager

function ConnectionManager.new()
    return setmetatable({Connections = {}, Instances = {}, Tweens = {}}, ConnectionManager)
end

function ConnectionManager:Connect(name, connection)
    if self.Connections[name] then pcall(function() self.Connections[name]:Disconnect() end) end
    self.Connections[name] = connection
    return connection
end

function ConnectionManager:Disconnect(name)
    if self.Connections[name] then
        pcall(function() self.Connections[name]:Disconnect() end)
        self.Connections[name] = nil
    end
end

function ConnectionManager:AddInstance(name, instance)
    if self.Instances[name] then pcall(function() self.Instances[name]:Destroy() end) end
    self.Instances[name] = instance
    return instance
end

function ConnectionManager:RemoveInstance(name)
    if self.Instances[name] then
        pcall(function() self.Instances[name]:Destroy() end)
        self.Instances[name] = nil
    end
end

function ConnectionManager:Destroy()
    for _, conn in pairs(self.Connections) do pcall(function() conn:Disconnect() end) end
    for _, inst in pairs(self.Instances) do pcall(function() inst:Destroy() end) end
    self.Connections, self.Instances, self.Tweens = {}, {}, {}
end

getgenv().BloxUltimate = ConnectionManager.new()
local Manager = getgenv().BloxUltimate

-- ════════════════════════════════════════════════════════════════════════════════
-- REMOTE HANDLER
-- ════════════════════════════════════════════════════════════════════════════════

local RemoteHandler = {}
local RemoteCache = {}

function RemoteHandler.GetRemote(name)
    if RemoteCache[name] then return RemoteCache[name] end
    local remote = ReplicatedStorage:FindFirstChild(name)
    if not remote then
        local remotes = ReplicatedStorage:FindFirstChild("Remotes")
        if remotes then remote = remotes:FindFirstChild(name) end
    end
    if remote then RemoteCache[name] = remote end
    return remote
end

function RemoteHandler.Fire(remoteName, ...)
    local remote = RemoteHandler.GetRemote(remoteName)
    if not remote then return nil end
    task.wait(0.05 + math.random() * 0.02)
    local success, result = pcall(function()
        if remote:IsA("RemoteFunction") then
            return remote:InvokeServer(...)
        elseif remote:IsA("RemoteEvent") then
            remote:FireServer(...)
            return true
        end
    end)
    return success and result or nil
end

function RemoteHandler.Invoke(...)
    return RemoteHandler.Fire("CommF_", ...)
end

-- ════════════════════════════════════════════════════════════════════════════════
-- QUEST DATABASE
-- ════════════════════════════════════════════════════════════════════════════════

local QuestDatabase = {
    -- FIRST SEA
    {Min=1, Max=9, QuestId="BanditQuest1", MobName="Bandit", QuestLevel=1, QuestPos=CFrame.new(1060, 17, 1550), MobPos=CFrame.new(1044, 16, 1525)},
    {Min=10, Max=14, QuestId="JungleQuest", MobName="Monkey", QuestLevel=1, QuestPos=CFrame.new(-1604, 37, 152), MobPos=CFrame.new(-1538, 37, 203)},
    {Min=15, Max=29, QuestId="JungleQuest", MobName="Gorilla", QuestLevel=2, QuestPos=CFrame.new(-1604, 37, 152), MobPos=CFrame.new(-1230, 6, -485)},
    {Min=30, Max=39, QuestId="BuggyQuest1", MobName="Pirate", QuestLevel=1, QuestPos=CFrame.new(-1140, 5, 3828), MobPos=CFrame.new(-1190, 5, 3762)},
    {Min=40, Max=59, QuestId="BuggyQuest1", MobName="Brute", QuestLevel=2, QuestPos=CFrame.new(-1140, 5, 3828), MobPos=CFrame.new(-1414, 12, 4162)},
    {Min=60, Max=74, QuestId="DesertQuest", MobName="Desert Bandit", QuestLevel=1, QuestPos=CFrame.new(897, 7, 4388), MobPos=CFrame.new(960, 7, 4348)},
    {Min=75, Max=89, QuestId="DesertQuest", MobName="Desert Officer", QuestLevel=2, QuestPos=CFrame.new(897, 7, 4388), MobPos=CFrame.new(1537, 7, 4596)},
    {Min=90, Max=99, QuestId="SnowQuest", MobName="Snow Bandit", QuestLevel=1, QuestPos=CFrame.new(1386, 87, -1297), MobPos=CFrame.new(1366, 87, -1347)},
    {Min=100, Max=119, QuestId="SnowQuest", MobName="Snowman", QuestLevel=2, QuestPos=CFrame.new(1386, 87, -1297), MobPos=CFrame.new(1120, 115, -1411)},
    {Min=120, Max=149, QuestId="MarineQuest2", MobName="Chief Petty Officer", QuestLevel=1, QuestPos=CFrame.new(-4880, 21, 4273), MobPos=CFrame.new(-4953, 21, 4232)},
    {Min=150, Max=174, QuestId="MarineQuest2", MobName="Sky Bandit", QuestLevel=2, QuestPos=CFrame.new(-4880, 21, 4273), MobPos=CFrame.new(-4892, 312, 4211)},
    {Min=175, Max=189, QuestId="PrisonerQuest", MobName="Prisoner", QuestLevel=1, QuestPos=CFrame.new(5308, 2, 474), MobPos=CFrame.new(5379, 2, 413)},
    {Min=190, Max=209, QuestId="PrisonerQuest", MobName="Dangerous Prisoner", QuestLevel=2, QuestPos=CFrame.new(5308, 2, 474), MobPos=CFrame.new(5098, 2, 466)},
    {Min=210, Max=249, QuestId="ColosseumQuest", MobName="Toga Warrior", QuestLevel=1, QuestPos=CFrame.new(-1576, 8, -2985), MobPos=CFrame.new(-1475, 8, -2918)},
    {Min=250, Max=274, QuestId="ColosseumQuest", MobName="Gladiator", QuestLevel=2, QuestPos=CFrame.new(-1576, 8, -2985), MobPos=CFrame.new(-1415, 8, -3150)},
    {Min=275, Max=299, QuestId="MagmaQuest", MobName="Military Soldier", QuestLevel=1, QuestPos=CFrame.new(-5313, 12, 8515), MobPos=CFrame.new(-5451, 12, 8466)},
    {Min=300, Max=324, QuestId="MagmaQuest", MobName="Military Spy", QuestLevel=2, QuestPos=CFrame.new(-5313, 12, 8515), MobPos=CFrame.new(-5138, 12, 8519)},
    {Min=325, Max=374, QuestId="FishmanQuest", MobName="Fishman Warrior", QuestLevel=1, QuestPos=CFrame.new(61123, 19, 1569), MobPos=CFrame.new(61072, 19, 1519)},
    {Min=375, Max=399, QuestId="FishmanQuest", MobName="Fishman Commando", QuestLevel=2, QuestPos=CFrame.new(61123, 19, 1569), MobPos=CFrame.new(61497, 19, 1526)},
    {Min=400, Max=449, QuestId="SkyExp1Quest", MobName="God's Guard", QuestLevel=1, QuestPos=CFrame.new(-4721, 845, -1912), MobPos=CFrame.new(-4766, 845, -1978)},
    {Min=450, Max=474, QuestId="SkyExp1Quest", MobName="Shanda", QuestLevel=2, QuestPos=CFrame.new(-4721, 845, -1912), MobPos=CFrame.new(-7863, 5545, -380)},
    {Min=475, Max=524, QuestId="SkyExp2Quest", MobName="Royal Squad", QuestLevel=1, QuestPos=CFrame.new(-7906, 5634, -1411), MobPos=CFrame.new(-7903, 5634, -1467)},
    {Min=525, Max=549, QuestId="SkyExp2Quest", MobName="Royal Soldier", QuestLevel=2, QuestPos=CFrame.new(-7906, 5634, -1411), MobPos=CFrame.new(-7679, 5584, -1406)},
    {Min=550, Max=624, QuestId="FountainQuest", MobName="Galley Pirate", QuestLevel=1, QuestPos=CFrame.new(5255, 39, 4050), MobPos=CFrame.new(5267, 42, 3996)},
    {Min=625, Max=699, QuestId="FountainQuest", MobName="Galley Captain", QuestLevel=2, QuestPos=CFrame.new(5255, 39, 4050), MobPos=CFrame.new(5573, 39, 4107)},
    
    -- SECOND SEA
    {Min=700, Max=724, QuestId="Area1Quest", MobName="Raider", QuestLevel=1, QuestPos=CFrame.new(-428, 73, 1836), MobPos=CFrame.new(-472, 73, 1824)},
    {Min=725, Max=774, QuestId="Area1Quest", MobName="Mercenary", QuestLevel=2, QuestPos=CFrame.new(-428, 73, 1836), MobPos=CFrame.new(-413, 73, 1563)},
    {Min=775, Max=799, QuestId="Area2Quest", MobName="Swan Pirate", QuestLevel=1, QuestPos=CFrame.new(638, 73, 1478), MobPos=CFrame.new(638, 73, 1527)},
    {Min=800, Max=874, QuestId="Area2Quest", MobName="Factory Staff", QuestLevel=2, QuestPos=CFrame.new(638, 73, 1478), MobPos=CFrame.new(281, 73, 410)},
    {Min=875, Max=899, QuestId="MarineQuest3", MobName="Marine Lieutenant", QuestLevel=1, QuestPos=CFrame.new(-2440, 73, -3217), MobPos=CFrame.new(-2496, 73, -3280)},
    {Min=900, Max=949, QuestId="MarineQuest3", MobName="Marine Captain", QuestLevel=2, QuestPos=CFrame.new(-2440, 73, -3217), MobPos=CFrame.new(-2273, 73, -3125)},
    {Min=950, Max=974, QuestId="ZombieQuest", MobName="Zombie", QuestLevel=1, QuestPos=CFrame.new(-5497, 49, -795), MobPos=CFrame.new(-5454, 49, -729)},
    {Min=975, Max=999, QuestId="ZombieQuest", MobName="Vampire", QuestLevel=2, QuestPos=CFrame.new(-5497, 49, -795), MobPos=CFrame.new(-5635, 112, -780)},
    {Min=1000, Max=1049, QuestId="SnowMountainQuest", MobName="Snow Trooper", QuestLevel=1, QuestPos=CFrame.new(607, 401, -5371), MobPos=CFrame.new(600, 401, -5304)},
    {Min=1050, Max=1099, QuestId="SnowMountainQuest", MobName="Winter Warrior", QuestLevel=2, QuestPos=CFrame.new(607, 401, -5371), MobPos=CFrame.new(596, 440, -5806)},
    {Min=1100, Max=1174, QuestId="IceSideQuest", MobName="Horned Warrior", QuestLevel=2, QuestPos=CFrame.new(-6061, 16, -4905), MobPos=CFrame.new(-5988, 16, -5280)},
    {Min=1175, Max=1249, QuestId="FireSideQuest", MobName="Lava Pirate", QuestLevel=2, QuestPos=CFrame.new(-5431, 16, -5296), MobPos=CFrame.new(-5102, 16, -5427)},
    {Min=1250, Max=1299, QuestId="ShipQuest1", MobName="Ship Engineer", QuestLevel=2, QuestPos=CFrame.new(1037, 125, 32911), MobPos=CFrame.new(1235, 125, 32895)},
    {Min=1300, Max=1349, QuestId="ShipQuest2", MobName="Ship Officer", QuestLevel=2, QuestPos=CFrame.new(971, 125, 33245), MobPos=CFrame.new(920, 177, 33385)},
    {Min=1350, Max=1424, QuestId="FrostQuest", MobName="Snow Lurker", QuestLevel=2, QuestPos=CFrame.new(5669, 29, -6482), MobPos=CFrame.new(5874, 29, -6585)},
    {Min=1425, Max=1499, QuestId="ForgottenQuest", MobName="Water Fighter", QuestLevel=2, QuestPos=CFrame.new(-3054, 236, -10145), MobPos=CFrame.new(-2864, 236, -10186)},
    
    -- THIRD SEA
    {Min=1500, Max=1574, QuestId="PiratePortQuest", MobName="Pistol Billionaire", QuestLevel=2, QuestPos=CFrame.new(-290, 44, 5580), MobPos=CFrame.new(-444, 44, 5595)},
    {Min=1575, Max=1624, QuestId="AmazonQuest", MobName="Dragon Crew Archer", QuestLevel=2, QuestPos=CFrame.new(5832, 52, -1100), MobPos=CFrame.new(6076, 52, -1035)},
    {Min=1625, Max=1699, QuestId="AmazonQuest2", MobName="Giant Islander", QuestLevel=2, QuestPos=CFrame.new(5448, 602, 751), MobPos=CFrame.new(5691, 602, 785)},
    {Min=1700, Max=1774, QuestId="MarineTreeIsland", MobName="Marine Rear Admiral", QuestLevel=2, QuestPos=CFrame.new(2180, 29, -6737), MobPos=CFrame.new(2365, 29, -6663)},
    {Min=1775, Max=1849, QuestId="DeepForestIsland", MobName="Mythological Pirate", QuestLevel=1, QuestPos=CFrame.new(-13234, 332, -7625), MobPos=CFrame.new(-13303, 332, -7570)},
    {Min=1850, Max=1924, QuestId="HauntedQuest1", MobName="Living Zombie", QuestLevel=2, QuestPos=CFrame.new(-9479, 142, 5566), MobPos=CFrame.new(-9606, 142, 5584)},
    {Min=1925, Max=1999, QuestId="HauntedQuest2", MobName="Posessed Mummy", QuestLevel=2, QuestPos=CFrame.new(-9513, 172, 6078), MobPos=CFrame.new(-9613, 172, 6136)},
    {Min=2000, Max=2099, QuestId="IceCreamLandQuest", MobName="Peanut President", QuestLevel=2, QuestPos=CFrame.new(-716, 38, -12469), MobPos=CFrame.new(-865, 38, -12532)},
    {Min=2100, Max=2199, QuestId="CakeQuest1", MobName="Cake Guard", QuestLevel=2, QuestPos=CFrame.new(-2021, 38, -12028), MobPos=CFrame.new(-2132, 38, -12089)},
    {Min=2200, Max=2299, QuestId="ChocQuest1", MobName="Chocolate Bar Battler", QuestLevel=2, QuestPos=CFrame.new(231, 23, -12197), MobPos=CFrame.new(120, 23, -12258)},
    {Min=2300, Max=2399, QuestId="CandyQuest1", MobName="Snow Demon", QuestLevel=2, QuestPos=CFrame.new(-1149, 14, -14445), MobPos=CFrame.new(-1260, 14, -14508)},
    {Min=2400, Max=9999, QuestId="TikiQuest2", MobName="Isle Champion", QuestLevel=2, QuestPos=CFrame.new(-16539, 56, -173), MobPos=CFrame.new(-16650, 56, -236)},
}

function QuestDatabase.GetQuestForLevel(level)
    level = level or Utils.GetLevel()
    for _, quest in ipairs(QuestDatabase) do
        if level >= quest.Min and level <= quest.Max then
            return quest
        end
    end
    return QuestDatabase[#QuestDatabase]
end

-- ════════════════════════════════════════════════════════════════════════════════
-- BOSS DATABASE
-- ════════════════════════════════════════════════════════════════════════════════

local BossDatabase = {
    {Name = "Gorilla King", Level = 25, Pos = CFrame.new(-1221, 6, -427)},
    {Name = "Bobby", Level = 55, Pos = CFrame.new(-1259, 5, 4282)},
    {Name = "Yeti", Level = 110, Pos = CFrame.new(1187, 138, -1483)},
    {Name = "Vice Admiral", Level = 130, Pos = CFrame.new(-5072, 22, 4280)},
    {Name = "Warden", Level = 200, Pos = CFrame.new(5231, 2, 443)},
    {Name = "Saber Expert", Level = 200, Pos = CFrame.new(-1458, 29, -48)},
    {Name = "Magma Admiral", Level = 350, Pos = CFrame.new(-5364, 40, 8442)},
    {Name = "Fishman Lord", Level = 425, Pos = CFrame.new(61366, 18, 1476)},
    {Name = "Thunder God", Level = 575, Pos = CFrame.new(-7648, 5586, -1414)},
    {Name = "Cyborg", Level = 675, Pos = CFrame.new(5331, 54, 4038)},
    {Name = "Greybeard", Level = 750, Pos = CFrame.new(-5076, 25, 4270)},
    {Name = "Diamond", Level = 750, Pos = CFrame.new(-429, 73, 1218)},
    {Name = "Don Swan", Level = 1000, Pos = CFrame.new(-375, 124, 428)},
    {Name = "Smoke Admiral", Level = 1150, Pos = CFrame.new(-5099, 16, -5335)},
    {Name = "Awakened Ice Admiral", Level = 1400, Pos = CFrame.new(5669, 29, -6482)},
    {Name = "Tide Keeper", Level = 1475, Pos = CFrame.new(-2871, 236, -10179)},
    {Name = "Stone", Level = 1550, Pos = CFrame.new(-293, 44, 5472)},
    {Name = "Island Empress", Level = 1675, Pos = CFrame.new(5698, 602, 779)},
    {Name = "Kilo Admiral", Level = 1750, Pos = CFrame.new(2366, 28, -6708)},
    {Name = "Captain Elephant", Level = 1875, Pos = CFrame.new(-12757, 332, -7734)},
    {Name = "Beautiful Pirate", Level = 1950, Pos = CFrame.new(-9565, 142, 5570)},
    {Name = "Cake Queen", Level = 2175, Pos = CFrame.new(-2021, 38, -12028)},
    {Name = "Dough King", Level = 2200, Pos = CFrame.new(231, 23, -12197)},
}

function BossDatabase.GetBossForLevel(level)
    level = level or Utils.GetLevel()
    local best = nil
    for _, boss in ipairs(BossDatabase) do
        if level >= boss.Level then
            if not best or boss.Level > best.Level then
                best = boss
            end
        end
    end
    return best
end

function BossDatabase.FindBoss(name)
    for _, boss in ipairs(BossDatabase) do
        if boss.Name:lower():find(name:lower()) then
            return boss
        end
    end
    return nil
end

-- ════════════════════════════════════════════════════════════════════════════════
-- ISLAND DATABASE
-- ════════════════════════════════════════════════════════════════════════════════

local IslandDatabase = {
    ["Starter Island"] = CFrame.new(1044, 16, 1525),
    ["Jungle"] = CFrame.new(-1604, 37, 152),
    ["Buggy Island"] = CFrame.new(-1140, 5, 3828),
    ["Desert"] = CFrame.new(897, 7, 4388),
    ["Frozen Village"] = CFrame.new(1386, 87, -1297),
    ["Marine Ford"] = CFrame.new(-4880, 21, 4273),
    ["Prison"] = CFrame.new(5308, 2, 474),
    ["Colosseum"] = CFrame.new(-1576, 8, -2985),
    ["Magma Village"] = CFrame.new(-5313, 12, 8515),
    ["Fishman Island"] = CFrame.new(61123, 19, 1569),
    ["Fountain City"] = CFrame.new(5255, 39, 4050),
    ["Kingdom of Rose"] = CFrame.new(-428, 73, 1836),
    ["Green Zone"] = CFrame.new(-2440, 73, -3217),
    ["Graveyard Island"] = CFrame.new(-5497, 49, -795),
    ["Snow Mountain"] = CFrame.new(607, 401, -5371),
    ["Hot and Cold"] = CFrame.new(-6061, 16, -4905),
    ["Cursed Ship"] = CFrame.new(1037, 125, 32911),
    ["Ice Castle"] = CFrame.new(5669, 29, -6482),
    ["Forgotten Island"] = CFrame.new(-3054, 236, -10145),
    ["Port Town"] = CFrame.new(-290, 44, 5580),
    ["Hydra Island"] = CFrame.new(5832, 52, -1100),
    ["Amazon Lily"] = CFrame.new(5448, 602, 751),
    ["Marine Tree"] = CFrame.new(2180, 29, -6737),
    ["Floating Turtle"] = CFrame.new(-13234, 332, -7625),
    ["Haunted Castle"] = CFrame.new(-9479, 142, 5566),
    ["Ice Cream Land"] = CFrame.new(-716, 38, -12469),
    ["Cake Land"] = CFrame.new(-2021, 38, -12028),
    ["Chocolate Land"] = CFrame.new(231, 23, -12197),
    ["Candy Land"] = CFrame.new(-1149, 14, -14445),
    ["Tiki Outpost"] = CFrame.new(-16545, 56, 1051),
}

function IslandDatabase.GetIsland(name)
    for island, pos in pairs(IslandDatabase) do
        if island:lower():find(name:lower()) then
            return pos
        end
    end
    return nil
end

-- ════════════════════════════════════════════════════════════════════════════════
-- CONFIGURATION
-- ════════════════════════════════════════════════════════════════════════════════

getgenv().Config = getgenv().Config or {
    AutoFarm = false,
    AutoQuest = true,
    AutoFarmMastery = false,
    AutoFarmBoss = false,
    SelectedBoss = "Auto",
    AutoSkill = true,
    FastAttack = true,
    AutoBusoHaki = true,
    KillAura = false,
    AutoKen = false,
    SelectedWeapon = "Combat",
    MasteryWeapon = "Melee",
    MasteryHealth = 30,
    SkillCooldown = 0.5,
    FruitESP = false,
    ESPBoss = true,
    ESPPlayer = false,
    ESPChest = false,
    ESPFlower = false,
    ESPQuestMobs = true,
    WalkSpeed = 16,
    JumpPower = 50,
    Fly = false,
    FlySpeed = 100,
    NoClip = false,
    InfiniteEnergy = false,
    AntiAFK = true,
    FPSBooster = false,
    SafeMode = true,
    Distance = 35,
    BringDistance = 80,
    HitboxSize = 50,
    Notifications = true,
    SelectedIsland = "Auto",
}

-- ════════════════════════════════════════════════════════════════════════════════
-- MOVEMENT SYSTEM
-- ════════════════════════════════════════════════════════════════════════════════

local Movement = {}
Movement.IsTweening = false
Movement.CurrentTween = nil

function Movement.StopTween()
    if Movement.CurrentTween then
        pcall(function() Movement.CurrentTween:Cancel() end)
        Movement.CurrentTween = nil
    end
    Movement.IsTweening = false
    Manager:RemoveInstance("MovementVelocity")
end

function Movement.TweenTo(targetCFrame, speed)
    if Movement.IsTweening then Movement.StopTween() end
    
    local hrp = Utils.GetHRP()
    if not hrp then return false end
    
    local offset = Vector3.new(math.random(-5, 5), math.random(10, 25), math.random(-5, 5))
    local finalTarget = targetCFrame * CFrame.new(offset)
    
    local distance = Utils.Distance(hrp.Position, finalTarget.Position)
    if distance < 10 then return true end
    
    speed = speed or 280
    local duration = distance / speed
    
    local tween = TweenService:Create(hrp, TweenInfo.new(duration, Enum.EasingStyle.Linear), {CFrame = finalTarget})
    
    Movement.IsTweening = true
    Movement.CurrentTween = tween
    tween:Play()
    
    tween.Completed:Connect(function()
        Movement.IsTweening = false
    end)
    
    return true
end

function Movement.Teleport(targetCFrame)
    local hrp = Utils.GetHRP()
    if hrp then hrp.CFrame = targetCFrame end
end

function Movement.SetSpeed(speed)
    local hum = Utils.GetHumanoid()
    if hum then hum.WalkSpeed = speed end
end

function Movement.SetJumpPower(power)
    local hum = Utils.GetHumanoid()
    if hum then hum.JumpPower = power end
end

-- ════════════════════════════════════════════════════════════════════════════════
-- COMBAT SYSTEM
-- ════════════════════════════════════════════════════════════════════════════════

local Combat = {}
Combat.LastAttack = 0
Combat.LastSkill = {}

function Combat.EquipWeapon(weaponName)
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    local char = Utils.GetCharacter()
    if not backpack or not char then return false end
    
    local equipped = char:FindFirstChildOfClass("Tool")
    if equipped and (equipped.Name == weaponName or equipped.ToolTip == weaponName) then
        return true
    end
    
    for _, tool in pairs(backpack:GetChildren()) do
        if tool:IsA("Tool") and (tool.Name == weaponName or tool.ToolTip == weaponName) then
            char.Humanoid:EquipTool(tool)
            return true
        end
    end
    return false
end

function Combat.Attack(target)
    pcall(function()
        if not target or not Utils.IsAlive() then return end
        
        local now = tick()
        if now - Combat.LastAttack < 0.1 then return end
        Combat.LastAttack = now
        
        if getgenv().Config and getgenv().Config.AutoBusoHaki then
            local char = Utils.GetCharacter()
            if char and not char:FindFirstChild("HasBuso") then
                RemoteHandler.Invoke("Buso")
            end
        end
        
        local hrp = target:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        
        if getgenv().Config and getgenv().Config.FastAttack then
            RemoteHandler.Invoke("weaponL1", target, hrp)
        else
            VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 1)
            task.wait(0.02)
            VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 1)
        end
    end)
end

function Combat.UseSkill(skillKey)
    pcall(function()
        local now = tick()
        local lastUse = Combat.LastSkill[skillKey] or 0
        if now - lastUse < 0.5 then return end
        Combat.LastSkill[skillKey] = now
        
        VirtualInputManager:SendKeyEvent(true, skillKey, false, game)
        task.wait(0.02)
        VirtualInputManager:SendKeyEvent(false, skillKey, false, game)
    end)
end

function Combat.SpamSkills()
    pcall(function()
        if not getgenv().Config or not getgenv().Config.AutoSkill then return end
        for _, skill in ipairs({Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C, Enum.KeyCode.V, Enum.KeyCode.F}) do
            Combat.UseSkill(skill)
            task.wait(0.1)
        end
    end)
end

function Combat.BringMobs(mobName, radius)
    pcall(function()
        local hrp = Utils.GetHRP()
        if not hrp then return end
        
        radius = radius or 80
        local enemies = Workspace:FindFirstChild("Enemies")
        if not enemies then return end
        
        for _, enemy in pairs(enemies:GetChildren()) do
            if enemy.Name == mobName then
                local enemyHRP = enemy:FindFirstChild("HumanoidRootPart")
                local enemyHum = enemy:FindFirstChild("Humanoid")
                
                if enemyHRP and enemyHum and enemyHum.Health > 0 then
                    local dist = Utils.Distance(hrp.Position, enemyHRP.Position)
                    if dist < radius then
                        enemyHRP.CFrame = hrp.CFrame * CFrame.new(0, 0, -5)
                        enemyHRP.CanCollide = false
                        enemyHRP.Anchored = true
                        enemyHum.WalkSpeed = 0
                    end
                end
            end
        end
    end)
end

function Combat.ExpandHitbox(mobName, size)
    pcall(function()
        size = size or 50
        local enemies = Workspace:FindFirstChild("Enemies")
        if not enemies then return end
        
        for _, enemy in pairs(enemies:GetChildren()) do
            if enemy.Name == mobName then
                local enemyHRP = enemy:FindFirstChild("HumanoidRootPart")
                if enemyHRP and enemyHRP.Size.X < size then
                    enemyHRP.Size = Vector3.new(size, size, size)
                    enemyHRP.Transparency = 0.7
                end
            end
        end
    end)
end

-- ════════════════════════════════════════════════════════════════════════════════
-- AUTO FARM SYSTEM
-- ════════════════════════════════════════════════════════════════════════════════

local AutoFarm = {}
AutoFarm.Running = false
AutoFarm.NoMobCounter = 0

function AutoFarm.HasQuest()
    local questGui = LocalPlayer:FindFirstChild("PlayerGui")
    if questGui then
        local main = questGui:FindFirstChild("Main")
        if main then
            local quest = main:FindFirstChild("Quest")
            return quest and quest.Visible
        end
    end
    return false
end

function AutoFarm.AcceptQuest(questData)
    if AutoFarm.HasQuest() then return true end
    
    local hrp = Utils.GetHRP()
    if not hrp then return false end
    
    local distance = Utils.Distance(hrp.Position, questData.QuestPos.Position)
    
    if distance > 100 then
        Movement.TweenTo(questData.QuestPos)
        return false
    else
        RemoteHandler.Invoke("StartQuest", questData.QuestId, questData.QuestLevel)
        task.wait(0.3)
        return AutoFarm.HasQuest()
    end
end

function AutoFarm.GetTarget(mobName)
    local enemies = Workspace:FindFirstChild("Enemies")
    if not enemies then return nil end
    
    local hrp = Utils.GetHRP()
    if not hrp then return nil end
    
    local closest, closestDist = nil, 4000
    
    for _, enemy in pairs(enemies:GetChildren()) do
        if enemy.Name == mobName then
            local enemyHRP = enemy:FindFirstChild("HumanoidRootPart")
            local enemyHum = enemy:FindFirstChild("Humanoid")
            
            if enemyHRP and enemyHum and enemyHum.Health > 0 then
                local dist = Utils.Distance(hrp.Position, enemyHRP.Position)
                if dist < closestDist then
                    closest = enemy
                    closestDist = dist
                end
            end
        end
    end
    
    return closest, closestDist
end

function AutoFarm.FarmMob(target, questData)
    if not target then return end
    
    local hrp = Utils.GetHRP()
    local targetHRP = target:FindFirstChild("HumanoidRootPart")
    if not hrp or not targetHRP then return end
    
    local distance = Utils.Distance(hrp.Position, targetHRP.Position)
    
    if distance > 200 then
        Movement.TweenTo(targetHRP.CFrame * CFrame.new(0, 20, 0))
    else
        Movement.StopTween()
        hrp.CFrame = targetHRP.CFrame * CFrame.new(0, 20, 0)
        
        Combat.BringMobs(questData.MobName)
        Combat.ExpandHitbox(questData.MobName)
        Combat.Attack(target)
        
        if getgenv().Config.AutoSkill then
            Combat.SpamSkills()
        end
    end
end

function AutoFarm.Start()
    if AutoFarm.Running then return end
    AutoFarm.Running = true
    AutoFarm.NoMobCounter = 0
    
    local farmLoop = RunService.Heartbeat:Connect(function()
        pcall(function()
            if not getgenv().Config or not getgenv().Config.AutoFarm then
                AutoFarm.Running = false
                return
            end
            
            if not Utils.IsAlive() then return end
            
            -- Safe Mode
            if getgenv().Config.SafeMode then
                local hum = Utils.GetHumanoid()
                if hum and hum.Health < (hum.MaxHealth * 0.3) then
                    local hrp = Utils.GetHRP()
                    if hrp then hrp.CFrame = hrp.CFrame * CFrame.new(0, 200, 0) end
                    return
                end
            end
            
            local questData = QuestDatabase.GetQuestForLevel()
            if not questData then return end
            
            if getgenv().Config.AutoQuest and not AutoFarm.HasQuest() then
                AutoFarm.AcceptQuest(questData)
                return
            end
            
            local target = AutoFarm.GetTarget(questData.MobName)
            
            if target then
                AutoFarm.NoMobCounter = 0
                Combat.EquipWeapon(getgenv().Config.SelectedWeapon)
                AutoFarm.FarmMob(target, questData)
            else
                AutoFarm.NoMobCounter = AutoFarm.NoMobCounter + 1
                if questData.MobPos then
                    Movement.TweenTo(questData.MobPos)
                end
            end
        end)
    end)
    
    Manager:Connect("AutoFarmLoop", farmLoop)
end

function AutoFarm.Stop()
    AutoFarm.Running = false
    Movement.StopTween()
    Manager:Disconnect("AutoFarmLoop")
end

-- ════════════════════════════════════════════════════════════════════════════════
-- BOSS FARM
-- ════════════════════════════════════════════════════════════════════════════════

local BossFarm = {}
BossFarm.Running = false

function BossFarm.GetBoss(bossName)
    local enemies = Workspace:FindFirstChild("Enemies")
    if not enemies then return nil end
    
    for _, enemy in pairs(enemies:GetChildren()) do
        if bossName == "Auto" then
            for _, boss in ipairs(BossDatabase) do
                if enemy.Name == boss.Name then
                    local hum = enemy:FindFirstChild("Humanoid")
                    if hum and hum.Health > 0 then
                        return enemy
                    end
                end
            end
        else
            if enemy.Name == bossName then
                local hum = enemy:FindFirstChild("Humanoid")
                if hum and hum.Health > 0 then
                    return enemy
                end
            end
        end
    end
    return nil
end

function BossFarm.Start()
    if BossFarm.Running then return end
    BossFarm.Running = true
    
    local bossLoop = RunService.Heartbeat:Connect(function()
        pcall(function()
            if not getgenv().Config or not getgenv().Config.AutoFarmBoss then
                BossFarm.Running = false
                return
            end
            
            if not Utils.IsAlive() then return end
            
            local bossName = getgenv().Config.SelectedBoss or "Auto"
            local boss = BossFarm.GetBoss(bossName)
            
            if boss then
                local bossHRP = boss:FindFirstChild("HumanoidRootPart")
                local hrp = Utils.GetHRP()
                
                if bossHRP and hrp then
                    local distance = Utils.Distance(hrp.Position, bossHRP.Position)
                    
                    if distance > 100 then
                        Movement.TweenTo(bossHRP.CFrame * CFrame.new(0, 30, 0))
                    else
                        Movement.StopTween()
                        hrp.CFrame = bossHRP.CFrame * CFrame.new(0, 25, 0)
                        Combat.EquipWeapon(getgenv().Config.SelectedWeapon)
                        Combat.Attack(boss)
                        Combat.SpamSkills()
                    end
                end
            else
                local bossData = bossName ~= "Auto" and BossDatabase.FindBoss(bossName) or BossDatabase.GetBossForLevel()
                if bossData and bossData.Pos then
                    Movement.TweenTo(bossData.Pos)
                end
            end
        end)
    end)
    
    Manager:Connect("BossFarmLoop", bossLoop)
end

function BossFarm.Stop()
    BossFarm.Running = false
    Movement.StopTween()
    Manager:Disconnect("BossFarmLoop")
end

-- ════════════════════════════════════════════════════════════════════════════════
-- ESP SYSTEM
-- ════════════════════════════════════════════════════════════════════════════════

local ESP = {}
ESP.Objects = {}

function ESP.CreateESP(object, color, text)
    if ESP.Objects[object] then return end
    
    pcall(function()
        local billboard = Instance.new("BillboardGui")
        billboard.Name = "ESP"
        billboard.AlwaysOnTop = true
        billboard.Size = UDim2.new(0, 200, 0, 50)
        billboard.StudsOffset = Vector3.new(0, 3, 0)
        
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(1, 0, 1, 0)
        label.BackgroundTransparency = 1
        label.TextColor3 = color
        label.TextStrokeTransparency = 0
        label.Font = Enum.Font.GothamBold
        label.TextSize = 14
        label.Text = text
        label.Parent = billboard
        
        local adornee = object:IsA("BasePart") and object or 
                        (object:FindFirstChild("HumanoidRootPart") or object:FindFirstChild("Handle"))
        
        if adornee then
            billboard.Adornee = adornee
            billboard.Parent = game:GetService("CoreGui")
            
            local conn = RunService.RenderStepped:Connect(function()
                if not object or not object.Parent then
                    billboard:Destroy()
                    ESP.Objects[object] = nil
                    return
                end
                
                local hrp = Utils.GetHRP()
                if hrp and adornee then
                    local dist = math.floor(Utils.Distance(hrp.Position, adornee.Position))
                    label.Text = text .. " [" .. dist .. "m]"
                end
            end)
            
            ESP.Objects[object] = {Billboard = billboard, Connection = conn}
        end
    end)
end

function ESP.ClearAll()
    for object, data in pairs(ESP.Objects) do
        pcall(function()
            data.Billboard:Destroy()
            data.Connection:Disconnect()
        end)
    end
    ESP.Objects = {}
end

function ESP.StartLoop()
    local espLoop = RunService.RenderStepped:Connect(function()
        pcall(function()
            if not getgenv().Config then return end
            
            -- Boss ESP
            if getgenv().Config.ESPBoss then
                local enemies = Workspace:FindFirstChild("Enemies")
                if enemies then
                    for _, enemy in pairs(enemies:GetChildren()) do
                        for _, boss in ipairs(BossDatabase) do
                            if enemy.Name == boss.Name and not ESP.Objects[enemy] then
                                ESP.CreateESP(enemy, Color3.fromRGB(255, 0, 0), "👹 " .. boss.Name)
                            end
                        end
                    end
                end
            end
            
            -- Quest Mob ESP
            if getgenv().Config.ESPQuestMobs then
                local questData = QuestDatabase.GetQuestForLevel()
                if questData then
                    local enemies = Workspace:FindFirstChild("Enemies")
                    if enemies then
                        for _, enemy in pairs(enemies:GetChildren()) do
                            if enemy.Name == questData.MobName and not ESP.Objects[enemy] then
                                ESP.CreateESP(enemy, Color3.fromRGB(255, 100, 255), "⚔️ " .. enemy.Name)
                            end
                        end
                    end
                end
            end
        end)
    end)
    
    Manager:Connect("ESPLoop", espLoop)
end

-- ════════════════════════════════════════════════════════════════════════════════
-- UTILITY FEATURES
-- ════════════════════════════════════════════════════════════════════════════════

local UtilityFeatures = {}

function UtilityFeatures.AntiAFK()
    pcall(function()
        local vu = game:GetService("VirtualUser")
        LocalPlayer.Idled:Connect(function()
            vu:CaptureController()
            vu:ClickButton2(Vector2.new())
        end)
    end)
end

function UtilityFeatures.StartAll()
    if getgenv().Config.AntiAFK then UtilityFeatures.AntiAFK() end
    
    local utilLoop = RunService.Heartbeat:Connect(function()
        pcall(function()
            if not getgenv().Config then return end
            if getgenv().Config.WalkSpeed > 16 then Movement.SetSpeed(getgenv().Config.WalkSpeed) end
            if getgenv().Config.JumpPower > 50 then Movement.SetJumpPower(getgenv().Config.JumpPower) end
        end)
    end)
    Manager:Connect("UtilityLoop", utilLoop)
end

-- ════════════════════════════════════════════════════════════════════════════════
-- TELEPORT SYSTEM
-- ════════════════════════════════════════════════════════════════════════════════

local TeleportSystem = {}

function TeleportSystem.ToIsland(islandName)
    local pos = IslandDatabase.GetIsland(islandName)
    if pos then
        Movement.Teleport(pos)
        Utils.Notify("Teleport", "Teleported to " .. islandName, 2)
    end
end

function TeleportSystem.ToBoss(bossName)
    local boss = BossDatabase.FindBoss(bossName)
    if boss then
        Movement.Teleport(boss.Pos)
        Utils.Notify("Teleport", "Teleported to " .. boss.Name, 2)
    end
end

-- ════════════════════════════════════════════════════════════════════════════════
-- UI SYSTEM
-- ════════════════════════════════════════════════════════════════════════════════

local function CreateUI()
    local OrionLib = nil
    
    for _, source in ipairs({
        'https://raw.githubusercontent.com/shlexware/Orion/main/source',
        'https://raw.githubusercontent.com/jensonhirst/Orion/main/source'
    }) do
        local success, result = pcall(function()
            return loadstring(game:HttpGet(source))()
        end)
        if success and result then
            OrionLib = result
            break
        end
    end
    
    if not OrionLib then
        warn("[Blox Ultimate] Failed to load UI")
        return
    end
    
    local Window = OrionLib:MakeWindow({
        Name = "💎 Blox Fruits Ultimate v9.0",
        HidePremium = false,
        SaveConfig = true,
        ConfigFolder = "BloxUltimateV9"
    })
    
    -- AUTO FARM TAB
    local FarmTab = Window:MakeTab({Name = "⚔️ Auto Farm", Icon = "rbxassetid://4483345998"})
    
    FarmTab:AddToggle({
        Name = "🔥 Auto Farm Level",
        Default = false,
        Callback = function(Value)
            getgenv().Config.AutoFarm = Value
            getgenv().Config.AutoQuest = Value
            if Value then AutoFarm.Start() else AutoFarm.Stop() end
        end
    })
    
    FarmTab:AddToggle({
        Name = "👹 Auto Farm Boss",
        Default = false,
        Callback = function(Value)
            getgenv().Config.AutoFarmBoss = Value
            if Value then BossFarm.Start() else BossFarm.Stop() end
        end
    })
    
    FarmTab:AddDropdown({
        Name = "⚔️ Select Weapon",
        Default = "Combat",
        Options = {"Combat", "Melee", "Sword", "Blox Fruit", "Gun"},
        Callback = function(Value)
            getgenv().Config.SelectedWeapon = Value
        end
    })
    
    -- COMBAT TAB
    local CombatTab = Window:MakeTab({Name = "⚡ Combat", Icon = "rbxassetid://4483345998"})
    
    CombatTab:AddToggle({
        Name = "🎮 Auto Skill",
        Default = true,
        Callback = function(Value)
            getgenv().Config.AutoSkill = Value
        end
    })
    
    CombatTab:AddToggle({
        Name = "⚡ Fast Attack",
        Default = true,
        Callback = function(Value)
            getgenv().Config.FastAttack = Value
        end
    })
    
    CombatTab:AddToggle({
        Name = "💪 Auto Buso Haki",
        Default = true,
        Callback = function(Value)
            getgenv().Config.AutoBusoHaki = Value
        end
    })
    
    -- ESP TAB
    local ESPTab = Window:MakeTab({Name = "👁️ ESP", Icon = "rbxassetid://4483345998"})
    
    ESPTab:AddToggle({
        Name = "👹 Boss ESP",
        Default = true,
        Callback = function(Value)
            getgenv().Config.ESPBoss = Value
            if not Value then ESP.ClearAll() end
        end
    })
    
    ESPTab:AddToggle({
        Name = "⚔️ Quest Mob ESP",
        Default = true,
        Callback = function(Value)
            getgenv().Config.ESPQuestMobs = Value
        end
    })
    
    ESPTab:AddButton({
        Name = "🗑️ Clear ESP",
        Callback = function()
            ESP.ClearAll()
        end
    })
    
    -- TELEPORT TAB
    local TeleportTab = Window:MakeTab({Name = "🗺️ Teleport", Icon = "rbxassetid://4483345998"})
    
    local islandList = {}
    for name, _ in pairs(IslandDatabase) do
        table.insert(islandList, name)
    end
    table.sort(islandList)
    
    TeleportTab:AddDropdown({
        Name = "🏝️ Select Island",
        Default = "Starter Island",
        Options = islandList,
        Callback = function(Value)
            getgenv().Config.SelectedIsland = Value
        end
    })
    
    TeleportTab:AddButton({
        Name = "📍 Teleport to Island",
        Callback = function()
            TeleportSystem.ToIsland(getgenv().Config.SelectedIsland)
        end
    })
    
    local bossList = {}
    for _, boss in ipairs(BossDatabase) do
        table.insert(bossList, boss.Name)
    end
    
    TeleportTab:AddDropdown({
        Name = "👹 Select Boss",
        Default = "Gorilla King",
        Options = bossList,
        Callback = function(Value)
            getgenv().Config.SelectedBoss = Value
        end
    })
    
    TeleportTab:AddButton({
        Name = "📍 Teleport to Boss",
        Callback = function()
            TeleportSystem.ToBoss(getgenv().Config.SelectedBoss)
        end
    })
    
    -- UTILITY TAB
    local UtilityTab = Window:MakeTab({Name = "⚙️ Utility", Icon = "rbxassetid://4483345998"})
    
    UtilityTab:AddSlider({
        Name = "🏃 Walk Speed",
        Min = 16,
        Max = 500,
        Default = 16,
        Increment = 10,
        Callback = function(Value)
            getgenv().Config.WalkSpeed = Value
        end
    })
    
    UtilityTab:AddSlider({
        Name = "🦘 Jump Power",
        Min = 50,
        Max = 500,
        Default = 50,
        Increment = 10,
        Callback = function(Value)
            getgenv().Config.JumpPower = Value
        end
    })
    
    UtilityTab:AddToggle({
        Name = "🛡️ Safe Mode",
        Default = true,
        Callback = function(Value)
            getgenv().Config.SafeMode = Value
        end
    })
    
    UtilityTab:AddButton({
        Name = "🛑 Stop All",
        Callback = function()
            getgenv().Config.AutoFarm = false
            getgenv().Config.AutoFarmBoss = false
            AutoFarm.Stop()
            BossFarm.Stop()
            Movement.StopTween()
            ESP.ClearAll()
            OrionLib:MakeNotification({Name = "System", Content = "All stopped!", Time = 3})
        end
    })
    
    -- SETTINGS TAB
    local SettingsTab = Window:MakeTab({Name = "💾 Settings", Icon = "rbxassetid://4483345998"})
    SettingsTab:AddLabel("Script by Blox Ultimate Team")
    SettingsTab:AddLabel("Version 9.0 - Platinum Edition")
    SettingsTab:AddLabel("No Key Required ✓")
    
    OrionLib:Init()
    return OrionLib
end

-- ════════════════════════════════════════════════════════════════════════════════
-- INITIALIZATION
-- ════════════════════════════════════════════════════════════════════════════════

local function Initialize()
    print("╔════════════════════════════════════════════════════════════════╗")
    print("║     BLOX FRUITS ULTIMATE v9.0 - PLATINUM EDITION              ║")
    print("║     Status: ✅ Loaded Successfully                             ║")
    print("╚════════════════════════════════════════════════════════════════╝")
    
    pcall(ESP.StartLoop)
    pcall(UtilityFeatures.StartAll)
    pcall(CreateUI)
    
    Utils.Notify("Blox Ultimate", "Script loaded successfully! v9.0", 5)
    
    print("[Blox Ultimate] ✅ All systems initialized!")
end

pcall(Initialize)

-- ════════════════════════════════════════════════════════════════════════════════
-- END OF SCRIPT
-- ════════════════════════════════════════════════════════════════════════════════
