--[[
    ██╗  ██╗██╗  ██╗██╗    ███████╗ ██████╗██████╗ ██╗██████╗ ████████╗
    ██║ ██╔╝╚██╗██╔╝██║    ██╔════╝██╔════╝██╔══██╗██║██╔══██╗╚══██╔══╝
    █████╔╝  ╚███╔╝ ██║    ███████╗██║     ██████╔╝██║██████╔╝   ██║   
    ██╔═██╗  ██╔██╗ ██║    ╚════██║██║     ██╔══██╗██║██╔═══╝    ██║   
    ██║  ██╗██╔╝ ██╗██║    ███████║╚██████╗██║  ██║██║██║        ██║   
    ╚═╝  ╚═╝╚═╝  ╚═╝╚═╝    ╚══════╝ ╚═════╝╚═╝  ╚═╝╚═╝╚═╝        ╚═╝   
    
    KXI SCRIPT - Blox Fruits Hub
    • Minimalist Design
    • Fast Auto Collection
    • Easy Tracking
]]

repeat task.wait() until game:IsLoaded()
repeat task.wait() until game.Players.LocalPlayer
repeat task.wait() until game.Players.LocalPlayer.Character

-- SERVICES
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local VirtualUser = game:GetService("VirtualUser")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- SETTINGS
local Settings = {
    -- Farm
    AutoFarm = false,
    AutoAttack = false,
    AttackSpeed = 0.1,
    SelectedMob = nil,
    FarmHeight = 20,
    
    -- Bring
    BringMob = false,
    BringMobSelected = nil,
    BringMobRadius = 12,
    BringMobMethod = "Circle",
    BringMobCount = 0,
    
    -- Collection (FAST)
    AutoChest = false,
    AutoFruit = false,
    FruitSpeed = 1000, -- ULTRA FAST
    
    -- Combat
    AutoBuso = false,
    AutoKen = false,
    KillAura = false,
    KillAuraRange = 50,
    
    -- Player
    TweenSpeed = 300,
    WalkSpeed = 16,
    JumpPower = 50,
    NoClip = false,
    InfiniteEnergy = false,
    
    -- Stats
    AutoStats = false,
    SelectedStat = "Melee",
    
    -- Visual
    ESPEnemies = false,
    ESPFruits = false,
    ESPChests = false,
    FullBright = false,
    AntiAFK = true,
    
    -- Internal
    IsTweening = false,
    CurrentTween = nil,
    CollectingItem = false
}

-- MOB DATABASE
local MobDatabase = {
    ["First Sea"] = {
        {Name = "Bandit", Level = "1-10", Location = Vector3.new(1038, 15, 1540)},
        {Name = "Monkey", Level = "15-30", Location = Vector3.new(-1612, 37, 149)},
        {Name = "Gorilla", Level = "25-35", Location = Vector3.new(-1127, 4, -520)},
        {Name = "Pirate", Level = "35-45", Location = Vector3.new(-377, 7, 299)},
        {Name = "Brute", Level = "45-55", Location = Vector3.new(-1165, 5, 3830)},
        {Name = "Desert Bandit", Level = "60-70", Location = Vector3.new(944, 7, 4373)},
        {Name = "Desert Officer", Level = "70-80", Location = Vector3.new(1555, 7, 4350)},
        {Name = "Snow Bandit", Level = "90-100", Location = Vector3.new(1096, 9, -1420)},
        {Name = "Snowman", Level = "100-110", Location = Vector3.new(1389, 87, -1299)},
        {Name = "Chief Petty Officer", Level = "120-130", Location = Vector3.new(-2951, 24, -3251)},
        {Name = "Marine Captain", Level = "130-150", Location = Vector3.new(-5048, 28, -3228)},
        {Name = "Sky Bandit", Level = "150-175", Location = Vector3.new(-4814, 718, -2623)},
        {Name = "Dark Master", Level = "175-200", Location = Vector3.new(-4943, 335, -2810)},
        {Name = "Prisoner", Level = "190-210", Location = Vector3.new(4876, 5, 737)},
        {Name = "Dangerous Prisoner", Level = "210-230", Location = Vector3.new(5305, 1, 474)},
        {Name = "Toga Warrior", Level = "250-275", Location = Vector3.new(-1427, 7, 298)},
        {Name = "Gladiator", Level = "275-300", Location = Vector3.new(-1580, 7, -330)},
        {Name = "Military Soldier", Level = "300-330", Location = Vector3.new(-5232, 9, 8469)},
        {Name = "Military Spy", Level = "330-360", Location = Vector3.new(-5667, 49, 8821)},
        {Name = "Magma Ninja", Level = "360-390", Location = Vector3.new(-5100, 15, 8700)},
        {Name = "Fishman Warrior", Level = "375-400", Location = Vector3.new(61124, 11, 1819)},
        {Name = "Fishman Commando", Level = "400-425", Location = Vector3.new(61240, 52, 1557)},
        {Name = "Gods Guard", Level = "450-475", Location = Vector3.new(-7895, 5547, -379)},
        {Name = "Shanda", Level = "475-500", Location = Vector3.new(-7656, 5600, -1466)},
        {Name = "Galley Pirate", Level = "625-650", Location = Vector3.new(5254, 38, 4050)},
        {Name = "Galley Captain", Level = "650-700", Location = Vector3.new(5432, 85, 4768)},
    },
    ["Second Sea"] = {
        {Name = "Swan Pirate", Level = "700-750", Location = Vector3.new(-356, 12, -255)},
        {Name = "Factory Staff", Level = "775-825", Location = Vector3.new(-460, 73, -160)},
        {Name = "Marine Lieutenant", Level = "800-850", Location = Vector3.new(-2443, 73, -3218)},
        {Name = "Marine Rear Admiral", Level = "850-900", Location = Vector3.new(-2255, 73, -3045)},
        {Name = "Zombie", Level = "900-950", Location = Vector3.new(-5509, 48, -807)},
        {Name = "Vampire", Level = "950-1000", Location = Vector3.new(-5714, 90, -663)},
        {Name = "Snow Trooper", Level = "1000-1050", Location = Vector3.new(560, 403, -5372)},
        {Name = "Winter Warrior", Level = "1050-1100", Location = Vector3.new(1122, 450, -5254)},
        {Name = "Ice Elemental", Level = "1100-1125", Location = Vector3.new(-6514, 15, -131)},
        {Name = "Magma Elemental", Level = "1125-1150", Location = Vector3.new(-6014, 15, -131)},
        {Name = "Cursed Skeleton", Level = "1150-1200", Location = Vector3.new(923, 110, 32800)},
        {Name = "Ice Guard", Level = "1200-1250", Location = Vector3.new(6125, 310, -6800)},
        {Name = "Royal Squad", Level = "1250-1300", Location = Vector3.new(6200, 400, -6500)},
        {Name = "Revolutionary", Level = "1300-1350", Location = Vector3.new(-3050, 237, -10147)},
        {Name = "Revolutionary Captain", Level = "1350-1400", Location = Vector3.new(-3300, 300, -10500)},
    },
    ["Third Sea"] = {
        {Name = "Pirate Millionaire", Level = "1500-1525", Location = Vector3.new(-290, 5, 5582)},
        {Name = "Pistol Pirate", Level = "1525-1550", Location = Vector3.new(-350, 10, 5700)},
        {Name = "Dragon Crew Warrior", Level = "1550-1575", Location = Vector3.new(5753, 610, -282)},
        {Name = "Dragon Crew Archer", Level = "1575-1600", Location = Vector3.new(5900, 620, -400)},
        {Name = "Jungle Pirate", Level = "1600-1625", Location = Vector3.new(2300, 29, -6600)},
        {Name = "Musketeer Pirate", Level = "1625-1650", Location = Vector3.new(2500, 50, -6800)},
        {Name = "Mythological Pirate", Level = "1675-1700", Location = Vector3.new(-13274, 534, -7579)},
        {Name = "Possessed Mink", Level = "1700-1750", Location = Vector3.new(-13400, 550, -7700)},
        {Name = "Marine Commodore", Level = "1750-1800", Location = Vector3.new(-5074, 314, -2991)},
        {Name = "Ghoul", Level = "1850-1900", Location = Vector3.new(-9513, 142, 5535)},
        {Name = "Reborn Skeleton", Level = "1900-1950", Location = Vector3.new(-9700, 150, 5700)},
        {Name = "Cookie Crafter", Level = "1950-2000", Location = Vector3.new(-2079, 25, -12375)},
        {Name = "Cake Guard", Level = "2000-2050", Location = Vector3.new(-1926, 37, -11853)},
        {Name = "Baking Staff", Level = "2050-2100", Location = Vector3.new(-2300, 50, -12000)},
        {Name = "Chocolate Bar Battler", Level = "2100-2150", Location = Vector3.new(83, 25, -12497)},
        {Name = "Sweet Thief", Level = "2150-2200", Location = Vector3.new(200, 30, -12600)},
        {Name = "Tiki Warrior", Level = "2200-2250", Location = Vector3.new(-1000, 25, -15000)},
        {Name = "Butler", Level = "2300-2350", Location = Vector3.new(-5800, 100, -10200)},
        {Name = "Kitsune Guardian", Level = "2400-2450", Location = Vector3.new(-10000, 200, -8000)},
    }
}

-- ISLAND DATABASE
local IslandDatabase = {
    ["First Sea"] = {
        {Name = "Pirate Starter", Position = Vector3.new(1038, 15, 1540)},
        {Name = "Marine Starter", Position = Vector3.new(-2573, 7, -3047)},
        {Name = "Jungle", Position = Vector3.new(-1612, 37, 149)},
        {Name = "Pirate Village", Position = Vector3.new(-377, 7, 299)},
        {Name = "Desert", Position = Vector3.new(944, 7, 4373)},
        {Name = "Frozen Village", Position = Vector3.new(1096, 9, -1420)},
        {Name = "Marine Fortress", Position = Vector3.new(-2951, 24, -3251)},
        {Name = "Sky Island", Position = Vector3.new(-4814, 718, -2623)},
        {Name = "Prison", Position = Vector3.new(4876, 5, 737)},
        {Name = "Colosseum", Position = Vector3.new(-1427, 7, 298)},
        {Name = "Magma Village", Position = Vector3.new(-5232, 9, 8469)},
        {Name = "Underwater City", Position = Vector3.new(61124, 11, 1819)},
        {Name = "Upper Skylands", Position = Vector3.new(-7895, 5547, -379)},
        {Name = "Fountain City", Position = Vector3.new(5254, 38, 4050)},
    },
    ["Second Sea"] = {
        {Name = "Kingdom of Rose", Position = Vector3.new(-356, 12, -255)},
        {Name = "Green Zone", Position = Vector3.new(-2443, 73, -3218)},
        {Name = "Graveyard", Position = Vector3.new(-5509, 48, -807)},
        {Name = "Snow Mountain", Position = Vector3.new(560, 403, -5372)},
        {Name = "Hot and Cold", Position = Vector3.new(-6514, 15, -131)},
        {Name = "Cursed Ship", Position = Vector3.new(923, 110, 32800)},
        {Name = "Ice Castle", Position = Vector3.new(6125, 310, -6800)},
        {Name = "Forgotten Island", Position = Vector3.new(-3050, 237, -10147)},
    },
    ["Third Sea"] = {
        {Name = "Port Town", Position = Vector3.new(-290, 5, 5582)},
        {Name = "Hydra Island", Position = Vector3.new(5753, 610, -282)},
        {Name = "Great Tree", Position = Vector3.new(2300, 29, -6600)},
        {Name = "Floating Turtle", Position = Vector3.new(-13274, 534, -7579)},
        {Name = "Castle on Sea", Position = Vector3.new(-5074, 314, -2991)},
        {Name = "Haunted Castle", Position = Vector3.new(-9513, 142, 5535)},
        {Name = "Sea of Treats", Position = Vector3.new(-2079, 25, -12375)},
        {Name = "Chocolate Land", Position = Vector3.new(83, 25, -12497)},
        {Name = "Tiki Outpost", Position = Vector3.new(-1000, 25, -15000)},
        {Name = "Mansion", Position = Vector3.new(-5800, 100, -10200)},
        {Name = "Kitsune Island", Position = Vector3.new(-10000, 200, -8000)},
    }
}

-- SHOP DATABASE
local ShopDatabase = {
    ["Fighting Styles"] = {
        {Name = "Combat", NPC = "Combat Teacher", Location = Vector3.new(-2573, 20, -3047), Sea = "1st", Price = "Free"},
        {Name = "Black Leg", NPC = "Black Leg Teacher", Location = Vector3.new(225, 7, 2096), Sea = "1st", Price = "150K"},
        {Name = "Electro", NPC = "Electro Teacher", Location = Vector3.new(-13261, 532, -7529), Sea = "3rd", Price = "500K"},
        {Name = "Fishman Karate", NPC = "Fishman Teacher", Location = Vector3.new(61112, 20, 1875), Sea = "1st", Price = "750K"},
        {Name = "Dragon Claw", NPC = "Dragon Claw Teacher", Location = Vector3.new(-5042, 314, -2813), Sea = "3rd", Price = "1.5M"},
        {Name = "Superhuman", NPC = "Superhuman Teacher", Location = Vector3.new(-5042, 314, -2813), Sea = "2nd", Price = "3M"},
        {Name = "Death Step", NPC = "Death Step Teacher", Location = Vector3.new(-5042, 314, -2813), Sea = "2nd", Price = "5M"},
        {Name = "Sharkman Karate", NPC = "Sharkman Teacher", Location = Vector3.new(37583, 10, 688), Sea = "2nd", Price = "5M"},
        {Name = "Electric Claw", NPC = "Electric Claw Teacher", Location = Vector3.new(-10476, 330, -8850), Sea = "3rd", Price = "5M"},
        {Name = "Dragon Talon", NPC = "Dragon Talon Teacher", Location = Vector3.new(-9514, 151, 5518), Sea = "3rd", Price = "8M"},
        {Name = "Godhuman", NPC = "Godhuman Teacher", Location = Vector3.new(-10476, 330, -8850), Sea = "3rd", Price = "20M"},
        {Name = "Sanguine Art", NPC = "Sanguine Teacher", Location = Vector3.new(-5800, 100, -10200), Sea = "3rd", Price = "25M"},
    },
    ["Swords"] = {
        {Name = "Cutlass", NPC = "Sword Dealer", Location = Vector3.new(-122, 5, 208), Sea = "1st", Price = "1K"},
        {Name = "Katana", NPC = "Sword Dealer", Location = Vector3.new(-122, 5, 208), Sea = "1st", Price = "5K"},
        {Name = "Dual Katana", NPC = "Sword Dealer", Location = Vector3.new(924, 7, 4373), Sea = "1st", Price = "12K"},
        {Name = "Bisento", NPC = "Sword Dealer", Location = Vector3.new(-4814, 718, -2623), Sea = "1st", Price = "120K"},
        {Name = "Trident", NPC = "Sword Dealer", Location = Vector3.new(5254, 38, 4050), Sea = "1st", Price = "450K"},
        {Name = "Shark Saw", NPC = "Sword Dealer", Location = Vector3.new(-356, 12, -255), Sea = "2nd", Price = "500K"},
        {Name = "Wando", NPC = "Legendary Dealer", Location = Vector3.new(-356, 12, -255), Sea = "2nd", Price = "2M"},
        {Name = "Saddi", NPC = "Legendary Dealer", Location = Vector3.new(-356, 12, -255), Sea = "2nd", Price = "2M"},
        {Name = "Shisui", NPC = "Legendary Dealer", Location = Vector3.new(-356, 12, -255), Sea = "2nd", Price = "2M"},
        {Name = "Buddy Sword", NPC = "Sword Dealer", Location = Vector3.new(-290, 5, 5582), Sea = "3rd", Price = "15M"},
    },
    ["Special"] = {
        {Name = "Buso Haki", NPC = "Buso Trainer", Location = Vector3.new(-2951, 24, -3251), Sea = "1st", Price = "25K"},
        {Name = "Ken Haki", NPC = "Ken Trainer", Location = Vector3.new(-7656, 5600, -1466), Sea = "1st", Price = "750K"},
        {Name = "Fruit Dealer", NPC = "Blox Fruit Dealer", Location = Vector3.new(-28, 7, 252), Sea = "1st", Price = "Various"},
        {Name = "Awakening", NPC = "Awakening NPC", Location = Vector3.new(-356, 12, -255), Sea = "2nd", Price = "Frags"},
        {Name = "Race Reroll", NPC = "Race Changer", Location = Vector3.new(-5509, 48, -807), Sea = "2nd", Price = "Robux"},
        {Name = "Ghoul Race", NPC = "Ghoul Trainer", Location = Vector3.new(-9513, 142, 5535), Sea = "3rd", Price = "100 Ecto"},
    }
}

-- THEME COLORS (Minimalist Dark + Cyan)
local Theme = {
    Background = Color3.fromRGB(15, 15, 20),
    Surface = Color3.fromRGB(22, 22, 30),
    Card = Color3.fromRGB(28, 28, 38),
    Border = Color3.fromRGB(45, 45, 60),
    
    Accent = Color3.fromRGB(0, 200, 200),      -- Cyan
    AccentDark = Color3.fromRGB(0, 150, 150),
    
    Success = Color3.fromRGB(40, 200, 120),
    Warning = Color3.fromRGB(255, 180, 50),
    Error = Color3.fromRGB(255, 80, 80),
    
    Text = Color3.fromRGB(240, 240, 245),
    TextDim = Color3.fromRGB(140, 140, 160),
    TextDark = Color3.fromRGB(90, 90, 110),
}

-- UTILITY FUNCTIONS
local function Tween(obj, props, duration, style)
    local tween = TweenService:Create(obj, TweenInfo.new(duration or 0.2, style or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props)
    tween:Play()
    return tween
end

local function CreateRound(parent, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius or 6)
    corner.Parent = parent
    return corner
end

local function CreateStroke(parent, color, thickness)
    local stroke = Instance.new("UIStroke")
    stroke.Color = color or Theme.Border
    stroke.Thickness = thickness or 1
    stroke.Parent = parent
    return stroke
end

-- RAYCAST
local RayParams = RaycastParams.new()
RayParams.FilterType = Enum.RaycastFilterType.Blacklist
RayParams.IgnoreWater = true

local function GetGroundPosition(position)
    local char = Player.Character
    if char then RayParams.FilterDescendantsInstances = {char} end
    
    local result = workspace:Raycast(Vector3.new(position.X, position.Y + 100, position.Z), Vector3.new(0, -500, 0), RayParams)
    return result and Vector3.new(position.X, result.Position.Y + 3, position.Z) or position
end

-- TWEEN FUNCTIONS
local function StopTween()
    if Settings.CurrentTween then
        pcall(function() Settings.CurrentTween:Cancel() end)
        Settings.CurrentTween = nil
    end
    Settings.IsTweening = false
end

local function TweenTo(targetPos, speed, callback)
    local char = Player.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then
        if callback then callback(false) end
        return
    end
    
    StopTween()
    Settings.IsTweening = true
    
    local hrp = char.HumanoidRootPart
    local distance = (targetPos - hrp.Position).Magnitude
    local tweenTime = math.max(distance / (speed or Settings.TweenSpeed), 0.05)
    
    local tweenInfo = TweenInfo.new(tweenTime, Enum.EasingStyle.Linear)
    Settings.CurrentTween = TweenService:Create(hrp, tweenInfo, {CFrame = CFrame.new(targetPos)})
    
    Settings.CurrentTween.Completed:Connect(function()
        Settings.IsTweening = false
        Settings.CurrentTween = nil
        if callback then callback(true) end
    end)
    
    Settings.CurrentTween:Play()
end

-- FAST TWEEN FOR FRUITS
local function FastTweenTo(targetPos, callback)
    TweenTo(targetPos, Settings.FruitSpeed, callback)
end

-- MOB FUNCTIONS
local function GetMobs(mobName)
    local mobs = {}
    local enemies = workspace:FindFirstChild("Enemies")
    if not enemies then return mobs end
    
    for _, enemy in pairs(enemies:GetChildren()) do
        if enemy.Name == mobName and enemy:FindFirstChild("HumanoidRootPart") and enemy:FindFirstChild("Humanoid") then
            if enemy.Humanoid.Health > 0 then
                table.insert(mobs, enemy)
            end
        end
    end
    return mobs
end

local function GetNearestMob(mobName)
    local mobs = GetMobs(mobName)
    local char = Player.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return nil, math.huge end
    
    local nearest, shortestDist = nil, math.huge
    for _, mob in pairs(mobs) do
        if mob:FindFirstChild("HumanoidRootPart") then
            local dist = (mob.HumanoidRootPart.Position - char.HumanoidRootPart.Position).Magnitude
            if dist < shortestDist then
                shortestDist = dist
                nearest = mob
            end
        end
    end
    return nearest, shortestDist
end

-- BRING MOBS
local function BringAllMobs()
    local char = Player.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return 0 end
    
    local hrp = char.HumanoidRootPart
    local mobName = Settings.BringMobSelected and Settings.BringMobSelected.Name
    if not mobName then return 0 end
    
    local mobs = GetMobs(mobName)
    local count = #mobs
    if count == 0 then return 0 end
    
    local radius = Settings.BringMobRadius
    local method = Settings.BringMobMethod
    local groundPos = GetGroundPosition(hrp.Position)
    
    for i, mob in pairs(mobs) do
        if mob and mob:FindFirstChild("HumanoidRootPart") and mob:FindFirstChild("Humanoid") and mob.Humanoid.Health > 0 then
            pcall(function()
                local mobHRP = mob.HumanoidRootPart
                local targetPos
                
                if method == "Circle" then
                    local angle = (i / count) * math.pi * 2
                    targetPos = Vector3.new(groundPos.X + math.cos(angle) * radius, groundPos.Y, groundPos.Z + math.sin(angle) * radius)
                elseif method == "Front" then
                    local look, right = hrp.CFrame.LookVector, hrp.CFrame.RightVector
                    local offset = (i - 1) * 3 - ((count - 1) * 1.5)
                    targetPos = groundPos + look * radius + right * offset
                elseif method == "Stack" then
                    targetPos = groundPos + hrp.CFrame.LookVector * radius
                else
                    targetPos = Vector3.new(groundPos.X + math.random(-radius, radius), groundPos.Y, groundPos.Z + math.random(-radius, radius))
                end
                
                targetPos = GetGroundPosition(targetPos)
                mobHRP.CFrame = CFrame.new(targetPos)
                mobHRP.Velocity = Vector3.zero
                mobHRP.CanCollide = false
                
                pcall(function()
                    if sethiddenproperty then
                        sethiddenproperty(Player, "SimulationRadius", math.huge)
                    end
                end)
            end)
        end
    end
    return count
end

-- FIND FUNCTIONS
local function FindNearestFruit()
    local char = Player.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return nil, math.huge end
    
    local hrp = char.HumanoidRootPart
    local nearest, shortestDist = nil, math.huge
    
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("Tool") and obj:FindFirstChild("Handle") then
            local dist = (obj.Handle.Position - hrp.Position).Magnitude
            if dist < shortestDist then
                shortestDist = dist
                nearest = obj
            end
        end
    end
    return nearest, shortestDist
end

local function FindNearestChest()
    local char = Player.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then return nil, math.huge end
    
    local hrp = char.HumanoidRootPart
    local nearest, shortestDist = nil, math.huge
    
    for _, obj in pairs(workspace:GetDescendants()) do
        if obj.Name:find("Chest") and (obj:IsA("Model") or obj:IsA("Part")) then
            local pos
            if obj:IsA("Model") and obj:FindFirstChild("Hitbox") then
                pos = obj.Hitbox.Position
            elseif obj:IsA("Model") and obj.PrimaryPart then
                pos = obj.PrimaryPart.Position
            elseif obj:IsA("Part") then
                pos = obj.Position
            end
            
            if pos then
                local dist = (pos - hrp.Position).Magnitude
                if dist < shortestDist then
                    shortestDist = dist
                    nearest = obj
                end
            end
        end
    end
    return nearest, shortestDist
end

-- ATTACK
local function PerformAttack()
    local char = Player.Character
    if not char then return end
    
    pcall(function()
        VirtualUser:CaptureController()
        VirtualUser:Button1Down(Vector2.new(1280, 672))
        task.wait(0.02)
        VirtualUser:Button1Up(Vector2.new(1280, 672))
    end)
    
    pcall(function()
        local tool = char:FindFirstChildOfClass("Tool")
        if tool then tool:Activate() end
    end)
end

-- REMOVE OLD GUI
if PlayerGui:FindFirstChild("KXI_SCRIPT") then
    PlayerGui:FindFirstChild("KXI_SCRIPT"):Destroy()
end

-- CREATE GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "KXI_SCRIPT"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

pcall(function()
    if syn and syn.protect_gui then
        syn.protect_gui(ScreenGui)
        ScreenGui.Parent = game:GetService("CoreGui")
    elseif gethui then
        ScreenGui.Parent = gethui()
    else
        ScreenGui.Parent = PlayerGui
    end
end)

if not ScreenGui.Parent then
    ScreenGui.Parent = PlayerGui
end

-- MAIN CONTAINER
local MainFrame = Instance.new("Frame")
MainFrame.Name = "Main"
MainFrame.Size = UDim2.new(0, 750, 0, 480)
MainFrame.Position = UDim2.new(0.5, -375, 0.5, -240)
MainFrame.BackgroundColor3 = Theme.Background
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui

CreateRound(MainFrame, 10)
CreateStroke(MainFrame, Theme.Accent, 2)

-- Variables for minimize
local isMinimized = false
local originalSize = UDim2.new(0, 750, 0, 480)
local minimizedSize = UDim2.new(0, 750, 0, 45)

-- TITLE BAR
local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, 0, 0, 45)
TitleBar.BackgroundColor3 = Theme.Surface
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

-- Make draggable
local dragging, dragStart, startPos

TitleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
    end
end)

TitleBar.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- Logo
local Logo = Instance.new("TextLabel")
Logo.Size = UDim2.new(0, 100, 1, 0)
Logo.Position = UDim2.new(0, 12, 0, 0)
Logo.BackgroundTransparency = 1
Logo.Text = "KXI"
Logo.TextColor3 = Theme.Accent
Logo.TextSize = 22
Logo.Font = Enum.Font.GothamBlack
Logo.TextXAlignment = Enum.TextXAlignment.Left
Logo.Parent = TitleBar

local SubLogo = Instance.new("TextLabel")
SubLogo.Size = UDim2.new(0, 60, 1, 0)
SubLogo.Position = UDim2.new(0, 62, 0, 0)
SubLogo.BackgroundTransparency = 1
SubLogo.Text = "SCRIPT"
SubLogo.TextColor3 = Theme.TextDim
SubLogo.TextSize = 12
SubLogo.Font = Enum.Font.GothamBold
SubLogo.TextXAlignment = Enum.TextXAlignment.Left
SubLogo.Parent = TitleBar

-- Status Indicator
local StatusDot = Instance.new("Frame")
StatusDot.Size = UDim2.new(0, 8, 0, 8)
StatusDot.Position = UDim2.new(0, 135, 0.5, -4)
StatusDot.BackgroundColor3 = Theme.Success
StatusDot.BorderSizePixel = 0
StatusDot.Parent = TitleBar
CreateRound(StatusDot, 4)

local StatusText = Instance.new("TextLabel")
StatusText.Name = "Status"
StatusText.Size = UDim2.new(0, 350, 1, 0)
StatusText.Position = UDim2.new(0, 150, 0, 0)
StatusText.BackgroundTransparency = 1
StatusText.Text = "Ready"
StatusText.TextColor3 = Theme.TextDim
StatusText.TextSize = 11
StatusText.Font = Enum.Font.Gotham
StatusText.TextXAlignment = Enum.TextXAlignment.Left
StatusText.TextTruncate = Enum.TextTruncate.AtEnd
StatusText.Parent = TitleBar

-- Hotkey indicator
local HotkeyLabel = Instance.new("TextLabel")
HotkeyLabel.Size = UDim2.new(0, 80, 0, 22)
HotkeyLabel.Position = UDim2.new(1, -200, 0.5, -11)
HotkeyLabel.BackgroundColor3 = Theme.Card
HotkeyLabel.Text = "K = Attack"
HotkeyLabel.TextColor3 = Theme.TextDim
HotkeyLabel.TextSize = 10
HotkeyLabel.Font = Enum.Font.GothamBold
HotkeyLabel.Parent = TitleBar
CreateRound(HotkeyLabel, 4)

-- Minimize Button
local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 35, 0, 28)
MinBtn.Position = UDim2.new(1, -85, 0.5, -14)
MinBtn.BackgroundColor3 = Theme.Card
MinBtn.Text = "—"
MinBtn.TextColor3 = Theme.Warning
MinBtn.TextSize = 16
MinBtn.Font = Enum.Font.GothamBold
MinBtn.AutoButtonColor = false
MinBtn.Parent = TitleBar
CreateRound(MinBtn, 6)

MinBtn.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    
    if isMinimized then
        Tween(MainFrame, {Size = minimizedSize}, 0.25, Enum.EasingStyle.Back)
        MinBtn.Text = "+"
    else
        Tween(MainFrame, {Size = originalSize}, 0.25, Enum.EasingStyle.Back)
        MinBtn.Text = "—"
    end
end)

MinBtn.MouseEnter:Connect(function()
    Tween(MinBtn, {BackgroundColor3 = Theme.Warning}, 0.15)
    Tween(MinBtn, {TextColor3 = Theme.Background}, 0.15)
end)

MinBtn.MouseLeave:Connect(function()
    Tween(MinBtn, {BackgroundColor3 = Theme.Card}, 0.15)
    Tween(MinBtn, {TextColor3 = Theme.Warning}, 0.15)
end)

-- Close Button
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 35, 0, 28)
CloseBtn.Position = UDim2.new(1, -45, 0.5, -14)
CloseBtn.BackgroundColor3 = Theme.Card
CloseBtn.Text = "×"
CloseBtn.TextColor3 = Theme.Error
CloseBtn.TextSize = 20
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.AutoButtonColor = false
CloseBtn.Parent = TitleBar
CreateRound(CloseBtn, 6)

CloseBtn.MouseButton1Click:Connect(function()
    Tween(MainFrame, {Size = UDim2.new(0, 0, 0, 0), Position = UDim2.new(0.5, 0, 0.5, 0)}, 0.2, Enum.EasingStyle.Back)
    task.wait(0.2)
    ScreenGui:Destroy()
end)

CloseBtn.MouseEnter:Connect(function()
    Tween(CloseBtn, {BackgroundColor3 = Theme.Error}, 0.15)
    Tween(CloseBtn, {TextColor3 = Theme.Text}, 0.15)
end)

CloseBtn.MouseLeave:Connect(function()
    Tween(CloseBtn, {BackgroundColor3 = Theme.Card}, 0.15)
    Tween(CloseBtn, {TextColor3 = Theme.Error}, 0.15)
end)

-- TAB BAR
local TabBar = Instance.new("Frame")
TabBar.Name = "TabBar"
TabBar.Size = UDim2.new(1, 0, 0, 38)
TabBar.Position = UDim2.new(0, 0, 0, 45)
TabBar.BackgroundColor3 = Theme.Surface
TabBar.BorderSizePixel = 0
TabBar.Parent = MainFrame

local TabList = Instance.new("UIListLayout")
TabList.FillDirection = Enum.FillDirection.Horizontal
TabList.HorizontalAlignment = Enum.HorizontalAlignment.Center
TabList.Padding = UDim.new(0, 8)
TabList.Parent = TabBar

local TabPadding = Instance.new("UIPadding")
TabPadding.PaddingTop = UDim.new(0, 6)
TabPadding.Parent = TabBar

-- CONTENT AREA
local ContentArea = Instance.new("Frame")
ContentArea.Name = "Content"
ContentArea.Size = UDim2.new(1, -20, 1, -93)
ContentArea.Position = UDim2.new(0, 10, 0, 88)
ContentArea.BackgroundTransparency = 1
ContentArea.Parent = MainFrame

-- TAB SYSTEM
local Tabs = {}
local ActiveTab = nil
local TabContents = {}
local Toggles = {}
local CollapsedSections = {}

local function CreateTab(name, icon)
    local TabBtn = Instance.new("TextButton")
    TabBtn.Size = UDim2.new(0, 90, 0, 28)
    TabBtn.BackgroundColor3 = Theme.Card
    TabBtn.Text = icon .. " " .. name
    TabBtn.TextColor3 = Theme.TextDim
    TabBtn.TextSize = 11
    TabBtn.Font = Enum.Font.GothamSemibold
    TabBtn.AutoButtonColor = false
    TabBtn.Parent = TabBar
    CreateRound(TabBtn, 6)
    
    local Content = Instance.new("ScrollingFrame")
    Content.Name = name
    Content.Size = UDim2.new(1, 0, 1, 0)
    Content.BackgroundTransparency = 1
    Content.BorderSizePixel = 0
    Content.ScrollBarThickness = 3
    Content.ScrollBarImageColor3 = Theme.Accent
    Content.CanvasSize = UDim2.new(0, 0, 0, 0)
    Content.Visible = false
    Content.Parent = ContentArea
    
    local ContentList = Instance.new("UIListLayout")
    ContentList.Padding = UDim.new(0, 8)
    ContentList.Parent = Content
    
    ContentList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        Content.CanvasSize = UDim2.new(0, 0, 0, ContentList.AbsoluteContentSize.Y + 10)
    end)
    
    TabBtn.MouseButton1Click:Connect(function()
        -- Deactivate all
        for tabName, data in pairs(Tabs) do
            Tween(data.Button, {BackgroundColor3 = Theme.Card, TextColor3 = Theme.TextDim}, 0.15)
            data.Content.Visible = false
        end
        
        -- Activate this
        Tween(TabBtn, {BackgroundColor3 = Theme.Accent, TextColor3 = Theme.Background}, 0.15)
        Content.Visible = true
        ActiveTab = name
    end)
    
    TabBtn.MouseEnter:Connect(function()
        if ActiveTab ~= name then
            Tween(TabBtn, {BackgroundColor3 = Theme.Border}, 0.1)
        end
    end)
    
    TabBtn.MouseLeave:Connect(function()
        if ActiveTab ~= name then
            Tween(TabBtn, {BackgroundColor3 = Theme.Card}, 0.1)
        end
    end)
    
    Tabs[name] = {Button = TabBtn, Content = Content}
    return Content
end

-- COLLAPSIBLE SECTION
local function CreateSection(parent, title, defaultOpen)
    local Section = Instance.new("Frame")
    Section.Size = UDim2.new(1, 0, 0, 30)
    Section.BackgroundColor3 = Theme.Surface
    Section.BorderSizePixel = 0
    Section.ClipsDescendants = true
    Section.Parent = parent
    CreateRound(Section, 8)
    
    local Header = Instance.new("TextButton")
    Header.Size = UDim2.new(1, 0, 0, 30)
    Header.BackgroundTransparency = 1
    Header.Text = ""
    Header.Parent = Section
    
    local Arrow = Instance.new("TextLabel")
    Arrow.Size = UDim2.new(0, 20, 0, 20)
    Arrow.Position = UDim2.new(0, 8, 0, 5)
    Arrow.BackgroundTransparency = 1
    Arrow.Text = "▼"
    Arrow.TextColor3 = Theme.Accent
    Arrow.TextSize = 10
    Arrow.Font = Enum.Font.GothamBold
    Arrow.Parent = Header
    
    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, -35, 0, 30)
    Title.Position = UDim2.new(0, 30, 0, 0)
    Title.BackgroundTransparency = 1
    Title.Text = title
    Title.TextColor3 = Theme.Text
    Title.TextSize = 12
    Title.Font = Enum.Font.GothamBold
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Parent = Header
    
    local ContentHolder = Instance.new("Frame")
    ContentHolder.Name = "Content"
    ContentHolder.Size = UDim2.new(1, -16, 0, 0)
    ContentHolder.Position = UDim2.new(0, 8, 0, 35)
    ContentHolder.BackgroundTransparency = 1
    ContentHolder.Parent = Section
    
    local ContentList = Instance.new("UIListLayout")
    ContentList.Padding = UDim.new(0, 6)
    ContentList.Parent = ContentHolder
    
    local isOpen = defaultOpen ~= false
    CollapsedSections[Section] = isOpen
    
    local function UpdateSize()
        local contentHeight = ContentList.AbsoluteContentSize.Y
        if isOpen then
            Tween(Section, {Size = UDim2.new(1, 0, 0, 40 + contentHeight)}, 0.2)
            Tween(Arrow, {Rotation = 0}, 0.2)
        else
            Tween(Section, {Size = UDim2.new(1, 0, 0, 30)}, 0.2)
            Tween(Arrow, {Rotation = -90}, 0.2)
        end
    end
    
    ContentList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        if isOpen then
            Section.Size = UDim2.new(1, 0, 0, 40 + ContentList.AbsoluteContentSize.Y)
        end
    end)
    
    Header.MouseButton1Click:Connect(function()
        isOpen = not isOpen
        CollapsedSections[Section] = isOpen
        UpdateSize()
    end)
    
    -- Initial state
    if not isOpen then
        Arrow.Rotation = -90
    else
        task.defer(function()
            Section.Size = UDim2.new(1, 0, 0, 40 + ContentList.AbsoluteContentSize.Y)
        end)
    end
    
    return ContentHolder
end

-- TOGGLE
local function CreateToggle(parent, name, settingKey, callback)
    local Toggle = Instance.new("Frame")
    Toggle.Size = UDim2.new(1, 0, 0, 32)
    Toggle.BackgroundColor3 = Theme.Card
    Toggle.BorderSizePixel = 0
    Toggle.Parent = parent
    CreateRound(Toggle, 6)
    
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -55, 1, 0)
    Label.Position = UDim2.new(0, 10, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = name
    Label.TextColor3 = Theme.Text
    Label.TextSize = 11
    Label.Font = Enum.Font.Gotham
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Toggle
    
    local Switch = Instance.new("Frame")
    Switch.Size = UDim2.new(0, 40, 0, 20)
    Switch.Position = UDim2.new(1, -48, 0.5, -10)
    Switch.BackgroundColor3 = Settings[settingKey] and Theme.Accent or Theme.Border
    Switch.BorderSizePixel = 0
    Switch.Parent = Toggle
    CreateRound(Switch, 10)
    
    local Dot = Instance.new("Frame")
    Dot.Size = UDim2.new(0, 16, 0, 16)
    Dot.Position = Settings[settingKey] and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
    Dot.BackgroundColor3 = Theme.Text
    Dot.BorderSizePixel = 0
    Dot.Parent = Switch
    CreateRound(Dot, 8)
    
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, 0, 1, 0)
    Button.BackgroundTransparency = 1
    Button.Text = ""
    Button.Parent = Toggle
    
    local function Update(state)
        Settings[settingKey] = state
        Tween(Switch, {BackgroundColor3 = state and Theme.Accent or Theme.Border}, 0.15)
        Tween(Dot, {Position = state and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)}, 0.15)
        if callback then callback(state) end
    end
    
    Button.MouseButton1Click:Connect(function()
        Update(not Settings[settingKey])
    end)
    
    Toggles[settingKey] = Update
    return Toggle
end

-- SLIDER
local function CreateSlider(parent, name, min, max, settingKey, callback)
    local Slider = Instance.new("Frame")
    Slider.Size = UDim2.new(1, 0, 0, 45)
    Slider.BackgroundColor3 = Theme.Card
    Slider.BorderSizePixel = 0
    Slider.Parent = parent
    CreateRound(Slider, 6)
    
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -60, 0, 18)
    Label.Position = UDim2.new(0, 10, 0, 4)
    Label.BackgroundTransparency = 1
    Label.Text = name
    Label.TextColor3 = Theme.Text
    Label.TextSize = 10
    Label.Font = Enum.Font.Gotham
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Slider
    
    local Value = Instance.new("TextLabel")
    Value.Size = UDim2.new(0, 50, 0, 18)
    Value.Position = UDim2.new(1, -55, 0, 4)
    Value.BackgroundTransparency = 1
    Value.Text = tostring(Settings[settingKey] or min)
    Value.TextColor3 = Theme.Accent
    Value.TextSize = 11
    Value.Font = Enum.Font.GothamBold
    Value.TextXAlignment = Enum.TextXAlignment.Right
    Value.Parent = Slider
    
    local Track = Instance.new("Frame")
    Track.Size = UDim2.new(1, -20, 0, 6)
    Track.Position = UDim2.new(0, 10, 0, 30)
    Track.BackgroundColor3 = Theme.Border
    Track.BorderSizePixel = 0
    Track.Parent = Slider
    CreateRound(Track, 3)
    
    local Fill = Instance.new("Frame")
    Fill.Size = UDim2.new((Settings[settingKey] - min) / (max - min), 0, 1, 0)
    Fill.BackgroundColor3 = Theme.Accent
    Fill.BorderSizePixel = 0
    Fill.Parent = Track
    CreateRound(Fill, 3)
    
    local dragging = false
    
    Track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
        end
    end)
    
    Track.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local percent = math.clamp((input.Position.X - Track.AbsolutePosition.X) / Track.AbsoluteSize.X, 0, 1)
            local value = math.floor(min + (max - min) * percent)
            Fill.Size = UDim2.new(percent, 0, 1, 0)
            Value.Text = tostring(value)
            Settings[settingKey] = value
            if callback then callback(value) end
        end
    end)
    
    return Slider
end

-- DROPDOWN
local function CreateDropdown(parent, name, options, settingKey, callback)
    local Dropdown = Instance.new("Frame")
    Dropdown.Size = UDim2.new(1, 0, 0, 32)
    Dropdown.BackgroundColor3 = Theme.Card
    Dropdown.BorderSizePixel = 0
    Dropdown.ClipsDescendants = true
    Dropdown.Parent = parent
    CreateRound(Dropdown, 6)
    
    local Header = Instance.new("TextButton")
    Header.Size = UDim2.new(1, 0, 0, 32)
    Header.BackgroundTransparency = 1
    Header.Text = ""
    Header.Parent = Dropdown
    
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(0, 100, 1, 0)
    Label.Position = UDim2.new(0, 10, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = name
    Label.TextColor3 = Theme.TextDim
    Label.TextSize = 10
    Label.Font = Enum.Font.Gotham
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Header
    
    local Selected = Instance.new("TextLabel")
    Selected.Size = UDim2.new(1, -130, 1, 0)
    Selected.Position = UDim2.new(0, 110, 0, 0)
    Selected.BackgroundTransparency = 1
    Selected.Text = Settings[settingKey] or options[1]
    Selected.TextColor3 = Theme.Accent
    Selected.TextSize = 11
    Selected.Font = Enum.Font.GothamBold
    Selected.TextXAlignment = Enum.TextXAlignment.Right
    Selected.TextTruncate = Enum.TextTruncate.AtEnd
    Selected.Parent = Header
    
    local Arrow = Instance.new("TextLabel")
    Arrow.Size = UDim2.new(0, 20, 1, 0)
    Arrow.Position = UDim2.new(1, -25, 0, 0)
    Arrow.BackgroundTransparency = 1
    Arrow.Text = "▼"
    Arrow.TextColor3 = Theme.TextDim
    Arrow.TextSize = 8
    Arrow.Font = Enum.Font.GothamBold
    Arrow.Parent = Header
    
    local OptionsFrame = Instance.new("Frame")
    OptionsFrame.Size = UDim2.new(1, -8, 0, #options * 26)
    OptionsFrame.Position = UDim2.new(0, 4, 0, 34)
    OptionsFrame.BackgroundTransparency = 1
    OptionsFrame.Parent = Dropdown
    
    local OptionList = Instance.new("UIListLayout")
    OptionList.Padding = UDim.new(0, 2)
    OptionList.Parent = OptionsFrame
    
    local expanded = false
    
    for _, opt in ipairs(options) do
        local OptBtn = Instance.new("TextButton")
        OptBtn.Size = UDim2.new(1, 0, 0, 24)
        OptBtn.BackgroundColor3 = Theme.Surface
        OptBtn.Text = opt
        OptBtn.TextColor3 = Theme.Text
        OptBtn.TextSize = 10
        OptBtn.Font = Enum.Font.Gotham
        OptBtn.AutoButtonColor = false
        OptBtn.Parent = OptionsFrame
        CreateRound(OptBtn, 4)
        
        OptBtn.MouseButton1Click:Connect(function()
            Selected.Text = opt
            Settings[settingKey] = opt
            expanded = false
            Tween(Dropdown, {Size = UDim2.new(1, 0, 0, 32)}, 0.15)
            Tween(Arrow, {Rotation = 0}, 0.15)
            if callback then callback(opt) end
        end)
        
        OptBtn.MouseEnter:Connect(function()
            Tween(OptBtn, {BackgroundColor3 = Theme.Accent, TextColor3 = Theme.Background}, 0.1)
        end)
        
        OptBtn.MouseLeave:Connect(function()
            Tween(OptBtn, {BackgroundColor3 = Theme.Surface, TextColor3 = Theme.Text}, 0.1)
        end)
    end
    
    Header.MouseButton1Click:Connect(function()
        expanded = not expanded
        if expanded then
            Tween(Dropdown, {Size = UDim2.new(1, 0, 0, 36 + #options * 26)}, 0.15)
            Tween(Arrow, {Rotation = 180}, 0.15)
        else
            Tween(Dropdown, {Size = UDim2.new(1, 0, 0, 32)}, 0.15)
            Tween(Arrow, {Rotation = 0}, 0.15)
        end
    end)
    
    return Dropdown
end

-- BUTTON
local function CreateButton(parent, name, color, callback)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, 0, 0, 32)
    Btn.BackgroundColor3 = color or Theme.Accent
    Btn.Text = name
    Btn.TextColor3 = Theme.Background
    Btn.TextSize = 11
    Btn.Font = Enum.Font.GothamBold
    Btn.AutoButtonColor = false
    Btn.Parent = parent
    CreateRound(Btn, 6)
    
    Btn.MouseButton1Click:Connect(function()
        Tween(Btn, {Size = UDim2.new(1, 0, 0, 30)}, 0.1)
        task.wait(0.1)
        Tween(Btn, {Size = UDim2.new(1, 0, 0, 32)}, 0.1)
        if callback then callback() end
    end)
    
    Btn.MouseEnter:Connect(function()
        Tween(Btn, {BackgroundColor3 = Color3.new(
            math.min(color.R * 1.2, 1),
            math.min(color.G * 1.2, 1),
            math.min(color.B * 1.2, 1)
        )}, 0.15)
    end)
    
    Btn.MouseLeave:Connect(function()
        Tween(Btn, {BackgroundColor3 = color}, 0.15)
    end)
    
    return Btn
end

-- MOB LIST
local MobButtons = {}
local FarmingMobs = {}

local function CreateMobList(parent, sea)
    local mobs = MobDatabase[sea]
    if not mobs then return end
    
    local List = Instance.new("Frame")
    List.Size = UDim2.new(1, 0, 0, math.min(#mobs * 36 + 8, 220))
    List.BackgroundColor3 = Theme.Surface
    List.BorderSizePixel = 0
    List.Parent = parent
    CreateRound(List, 6)
    
    local Scroll = Instance.new("ScrollingFrame")
    Scroll.Size = UDim2.new(1, -6, 1, -6)
    Scroll.Position = UDim2.new(0, 3, 0, 3)
    Scroll.BackgroundTransparency = 1
    Scroll.ScrollBarThickness = 2
    Scroll.ScrollBarImageColor3 = Theme.Accent
    Scroll.CanvasSize = UDim2.new(0, 0, 0, #mobs * 36)
    Scroll.Parent = List
    
    local ScrollList = Instance.new("UIListLayout")
    ScrollList.Padding = UDim.new(0, 3)
    ScrollList.Parent = Scroll
    
    for _, mob in ipairs(mobs) do
        local Item = Instance.new("Frame")
        Item.Size = UDim2.new(1, 0, 0, 33)
        Item.BackgroundColor3 = Theme.Card
        Item.BorderSizePixel = 0
        Item.Parent = Scroll
        CreateRound(Item, 5)
        
        table.insert(FarmingMobs, {Frame = Item, Mob = mob})
        
        local MobName = Instance.new("TextLabel")
        MobName.Size = UDim2.new(1, -155, 1, 0)
        MobName.Position = UDim2.new(0, 8, 0, 0)
        MobName.BackgroundTransparency = 1
        MobName.Text = mob.Name
        MobName.TextColor3 = Theme.Text
        MobName.TextSize = 10
        MobName.Font = Enum.Font.GothamSemibold
        MobName.TextXAlignment = Enum.TextXAlignment.Left
        MobName.TextTruncate = Enum.TextTruncate.AtEnd
        MobName.Parent = Item
        
        local Level = Instance.new("TextLabel")
        Level.Size = UDim2.new(0, 50, 1, 0)
        Level.Position = UDim2.new(1, -200, 0, 0)
        Level.BackgroundTransparency = 1
        Level.Text = "Lv." .. mob.Level
        Level.TextColor3 = Theme.TextDim
        Level.TextSize = 9
        Level.Font = Enum.Font.Gotham
        Level.Parent = Item
        
        -- Buttons
        local buttons = {
            {Name = "Go", Color = Theme.Accent, X = -145, W = 32},
            {Name = "Farm", Color = Theme.Success, X = -110, W = 40},
            {Name = "Bring", Color = Theme.Warning, X = -67, W = 40},
            {Name = "×", Color = Theme.Error, X = -24, W = 22}
        }
        
        for _, btnData in ipairs(buttons) do
            local Btn = Instance.new("TextButton")
            Btn.Size = UDim2.new(0, btnData.W, 0, 22)
            Btn.Position = UDim2.new(1, btnData.X, 0.5, -11)
            Btn.BackgroundColor3 = btnData.Color
            Btn.Text = btnData.Name
            Btn.TextColor3 = Theme.Background
            Btn.TextSize = 9
            Btn.Font = Enum.Font.GothamBold
            Btn.AutoButtonColor = false
            Btn.Parent = Item
            CreateRound(Btn, 4)
            
            if btnData.Name == "Bring" then
                table.insert(MobButtons, {Button = Btn, Mob = mob, Frame = Item})
            end
            
            Btn.MouseButton1Click:Connect(function()
                if btnData.Name == "Go" then
                    StatusText.Text = "Going to " .. mob.Name
                    StatusDot.BackgroundColor3 = Theme.Accent
                    TweenTo(mob.Location + Vector3.new(0, Settings.FarmHeight, 0), Settings.TweenSpeed, function()
                        StatusText.Text = "Arrived at " .. mob.Name
                        StatusDot.BackgroundColor3 = Theme.Success
                    end)
                    
                elseif btnData.Name == "Farm" then
                    if Settings.SelectedMob and Settings.SelectedMob.Name == mob.Name and Settings.AutoFarm then
                        Settings.AutoFarm = false
                        Settings.SelectedMob = nil
                        Tween(Item, {BackgroundColor3 = Theme.Card}, 0.2)
                        StatusText.Text = "Farm stopped"
                        StatusDot.BackgroundColor3 = Theme.Success
                    else
                        -- Clear others
                        for _, data in pairs(FarmingMobs) do
                            Tween(data.Frame, {BackgroundColor3 = Theme.Card}, 0.2)
                        end
                        Settings.SelectedMob = mob
                        Settings.AutoFarm = true
                        Tween(Item, {BackgroundColor3 = Theme.Success}, 0.2)
                        StatusText.Text = "Farming: " .. mob.Name
                        StatusDot.BackgroundColor3 = Theme.Success
                    end
                    
                elseif btnData.Name == "Bring" then
                    if Settings.BringMobSelected and Settings.BringMobSelected.Name == mob.Name and Settings.BringMob then
                        Settings.BringMob = false
                        Settings.BringMobSelected = nil
                        Tween(Btn, {BackgroundColor3 = Theme.Warning}, 0.2)
                        StatusText.Text = "Bring stopped"
                        StatusDot.BackgroundColor3 = Theme.Success
                    else
                        -- Clear others
                        for _, data in pairs(MobButtons) do
                            Tween(data.Button, {BackgroundColor3 = Theme.Warning}, 0.2)
                        end
                        Settings.BringMobSelected = mob
                        Settings.BringMob = true
                        Tween(Btn, {BackgroundColor3 = Theme.AccentDark}, 0.2)
                        StatusText.Text = "Bringing: " .. mob.Name
                        StatusDot.BackgroundColor3 = Theme.Warning
                    end
                    
                elseif btnData.Name == "×" then
                    if Settings.SelectedMob and Settings.SelectedMob.Name == mob.Name then
                        Settings.AutoFarm = false
                        Settings.SelectedMob = nil
                    end
                    if Settings.BringMobSelected and Settings.BringMobSelected.Name == mob.Name then
                        Settings.BringMob = false
                        Settings.BringMobSelected = nil
                    end
                    Tween(Item, {BackgroundColor3 = Theme.Card}, 0.2)
                    for _, data in pairs(MobButtons) do
                        if data.Mob.Name == mob.Name then
                            Tween(data.Button, {BackgroundColor3 = Theme.Warning}, 0.2)
                        end
                    end
                    StopTween()
                    StatusText.Text = "Stopped"
                    StatusDot.BackgroundColor3 = Theme.Success
                end
            end)
        end
    end
end

-- ISLAND LIST
local function CreateIslandList(parent, sea)
    local islands = IslandDatabase[sea]
    if not islands then return end
    
    local List = Instance.new("Frame")
    List.Size = UDim2.new(1, 0, 0, math.min(#islands * 30 + 8, 180))
    List.BackgroundColor3 = Theme.Surface
    List.BorderSizePixel = 0
    List.Parent = parent
    CreateRound(List, 6)
    
    local Scroll = Instance.new("ScrollingFrame")
    Scroll.Size = UDim2.new(1, -6, 1, -6)
    Scroll.Position = UDim2.new(0, 3, 0, 3)
    Scroll.BackgroundTransparency = 1
    Scroll.ScrollBarThickness = 2
    Scroll.ScrollBarImageColor3 = Theme.Accent
    Scroll.CanvasSize = UDim2.new(0, 0, 0, #islands * 30)
    Scroll.Parent = List
    
    local ScrollList = Instance.new("UIListLayout")
    ScrollList.Padding = UDim.new(0, 2)
    ScrollList.Parent = Scroll
    
    for _, island in ipairs(islands) do
        local Btn = Instance.new("TextButton")
        Btn.Size = UDim2.new(1, 0, 0, 28)
        Btn.BackgroundColor3 = Theme.Card
        Btn.Text = "  📍 " .. island.Name
        Btn.TextColor3 = Theme.Text
        Btn.TextSize = 10
        Btn.Font = Enum.Font.Gotham
        Btn.TextXAlignment = Enum.TextXAlignment.Left
        Btn.AutoButtonColor = false
        Btn.Parent = Scroll
        CreateRound(Btn, 4)
        
        Btn.MouseButton1Click:Connect(function()
            StatusText.Text = "Teleporting to " .. island.Name
            StatusDot.BackgroundColor3 = Theme.Accent
            Tween(Btn, {BackgroundColor3 = Theme.Accent}, 0.1)
            task.wait(0.1)
            Tween(Btn, {BackgroundColor3 = Theme.Card}, 0.1)
            
            TweenTo(island.Position + Vector3.new(0, 50, 0), Settings.TweenSpeed, function()
                StatusText.Text = "At " .. island.Name
                StatusDot.BackgroundColor3 = Theme.Success
            end)
        end)
        
        Btn.MouseEnter:Connect(function()
            Tween(Btn, {BackgroundColor3 = Theme.Border}, 0.1)
        end)
        
        Btn.MouseLeave:Connect(function()
            Tween(Btn, {BackgroundColor3 = Theme.Card}, 0.1)
        end)
    end
end

-- SHOP LIST
local function CreateShopList(parent, category)
    local items = ShopDatabase[category]
    if not items then return end
    
    local List = Instance.new("Frame")
    List.Size = UDim2.new(1, 0, 0, math.min(#items * 45 + 8, 200))
    List.BackgroundColor3 = Theme.Surface
    List.BorderSizePixel = 0
    List.Parent = parent
    CreateRound(List, 6)
    
    local Scroll = Instance.new("ScrollingFrame")
    Scroll.Size = UDim2.new(1, -6, 1, -6)
    Scroll.Position = UDim2.new(0, 3, 0, 3)
    Scroll.BackgroundTransparency = 1
    Scroll.ScrollBarThickness = 2
    Scroll.ScrollBarImageColor3 = Theme.Accent
    Scroll.CanvasSize = UDim2.new(0, 0, 0, #items * 45)
    Scroll.Parent = List
    
    local ScrollList = Instance.new("UIListLayout")
    ScrollList.Padding = UDim.new(0, 3)
    ScrollList.Parent = Scroll
    
    for _, item in ipairs(items) do
        local Card = Instance.new("Frame")
        Card.Size = UDim2.new(1, 0, 0, 42)
        Card.BackgroundColor3 = Theme.Card
        Card.BorderSizePixel = 0
        Card.Parent = Scroll
        CreateRound(Card, 5)
        
        local Name = Instance.new("TextLabel")
        Name.Size = UDim2.new(1, -70, 0, 16)
        Name.Position = UDim2.new(0, 8, 0, 4)
        Name.BackgroundTransparency = 1
        Name.Text = item.Name
        Name.TextColor3 = Theme.Text
        Name.TextSize = 11
        Name.Font = Enum.Font.GothamBold
        Name.TextXAlignment = Enum.TextXAlignment.Left
        Name.Parent = Card
        
        local Info = Instance.new("TextLabel")
        Info.Size = UDim2.new(1, -70, 0, 14)
        Info.Position = UDim2.new(0, 8, 0, 20)
        Info.BackgroundTransparency = 1
        Info.Text = item.Price .. " • " .. item.Sea .. " Sea"
        Info.TextColor3 = Theme.TextDim
        Info.TextSize = 9
        Info.Font = Enum.Font.Gotham
        Info.TextXAlignment = Enum.TextXAlignment.Left
        Info.Parent = Card
        
        local GoBtn = Instance.new("TextButton")
        GoBtn.Size = UDim2.new(0, 40, 0, 26)
        GoBtn.Position = UDim2.new(1, -50, 0.5, -13)
        GoBtn.BackgroundColor3 = Theme.Accent
        GoBtn.Text = "Go"
        GoBtn.TextColor3 = Theme.Background
        GoBtn.TextSize = 10
        GoBtn.Font = Enum.Font.GothamBold
        GoBtn.AutoButtonColor = false
        GoBtn.Parent = Card
        CreateRound(GoBtn, 5)
        
        GoBtn.MouseButton1Click:Connect(function()
            StatusText.Text = "Going to " .. item.Name
            StatusDot.BackgroundColor3 = Theme.Accent
            TweenTo(item.Location + Vector3.new(0, 5, 0), Settings.TweenSpeed, function()
                StatusText.Text = "At " .. item.Name
                StatusDot.BackgroundColor3 = Theme.Success
            end)
        end)
    end
end

-- CREATE TABS
local FarmTab = CreateTab("Farm", "🌾")
local TeleportTab = CreateTab("Teleport", "📍")
local PlayerTab = CreateTab("Player", "👤")
local MiscTab = CreateTab("Misc", "⚙️")

-- FARM TAB CONTENT
local FarmSection = CreateSection(FarmTab, "Auto Farm", true)
CreateToggle(FarmSection, "Auto Farm", "AutoFarm")
CreateToggle(FarmSection, "Auto Attack [K]", "AutoAttack")
CreateSlider(FarmSection, "Attack Speed", 0.05, 0.5, "AttackSpeed")
CreateSlider(FarmSection, "Farm Height", 10, 50, "FarmHeight")

local BringSection = CreateSection(FarmTab, "Bring Mobs", true)
CreateDropdown(BringSection, "Method", {"Circle", "Front", "Stack", "Random"}, "BringMobMethod")
CreateSlider(BringSection, "Radius", 5, 30, "BringMobRadius")

local CollectSection = CreateSection(FarmTab, "Auto Collect", true)
CreateToggle(CollectSection, "Auto Fruit (FAST)", "AutoFruit")
CreateToggle(CollectSection, "Auto Chest", "AutoChest")
CreateSlider(CollectSection, "Fruit Speed", 500, 1500, "FruitSpeed")

CreateButton(FarmSection, "⛔ STOP ALL", Theme.Error, function()
    Settings.AutoFarm = false
    Settings.BringMob = false
    Settings.AutoAttack = false
    Settings.SelectedMob = nil
    Settings.BringMobSelected = nil
    StopTween()
    
    for _, data in pairs(FarmingMobs) do
        Tween(data.Frame, {BackgroundColor3 = Theme.Card}, 0.2)
    end
    for _, data in pairs(MobButtons) do
        Tween(data.Button, {BackgroundColor3 = Theme.Warning}, 0.2)
    end
    
    StatusText.Text = "All stopped"
    StatusDot.BackgroundColor3 = Theme.Success
end)

local Mob1Section = CreateSection(FarmTab, "First Sea Mobs", false)
CreateMobList(Mob1Section, "First Sea")

local Mob2Section = CreateSection(FarmTab, "Second Sea Mobs", false)
CreateMobList(Mob2Section, "Second Sea")

local Mob3Section = CreateSection(FarmTab, "Third Sea Mobs", false)
CreateMobList(Mob3Section, "Third Sea")

-- TELEPORT TAB
local Island1Section = CreateSection(TeleportTab, "First Sea", true)
CreateIslandList(Island1Section, "First Sea")

local Island2Section = CreateSection(TeleportTab, "Second Sea", false)
CreateIslandList(Island2Section, "Second Sea")

local Island3Section = CreateSection(TeleportTab, "Third Sea", false)
CreateIslandList(Island3Section, "Third Sea")

local Shop1Section = CreateSection(TeleportTab, "Fighting Styles", false)
CreateShopList(Shop1Section, "Fighting Styles")

local Shop2Section = CreateSection(TeleportTab, "Swords", false)
CreateShopList(Shop2Section, "Swords")

local Shop3Section = CreateSection(TeleportTab, "Special NPCs", false)
CreateShopList(Shop3Section, "Special")

-- PLAYER TAB
local MoveSection = CreateSection(PlayerTab, "Movement", true)
CreateSlider(MoveSection, "Walk Speed", 16, 500, "WalkSpeed", function(v)
    pcall(function()
        if Player.Character and Player.Character:FindFirstChild("Humanoid") then
            Player.Character.Humanoid.WalkSpeed = v
        end
    end)
end)
CreateSlider(MoveSection, "Jump Power", 50, 500, "JumpPower", function(v)
    pcall(function()
        if Player.Character and Player.Character:FindFirstChild("Humanoid") then
            Player.Character.Humanoid.JumpPower = v
        end
    end)
end)
CreateToggle(MoveSection, "No Clip", "NoClip")
CreateToggle(MoveSection, "Infinite Energy", "InfiniteEnergy")

local CombatSection = CreateSection(PlayerTab, "Combat", true)
CreateToggle(CombatSection, "Auto Buso Haki", "AutoBuso")
CreateToggle(CombatSection, "Auto Ken Haki", "AutoKen")
CreateToggle(CombatSection, "Kill Aura", "KillAura")
CreateSlider(CombatSection, "Aura Range", 10, 100, "KillAuraRange")

local StatsSection = CreateSection(PlayerTab, "Auto Stats", true)
CreateDropdown(StatsSection, "Stat", {"Melee", "Defense", "Sword", "Gun", "Blox Fruit"}, "SelectedStat")
CreateToggle(StatsSection, "Auto Stats", "AutoStats")

local ESPSection = CreateSection(PlayerTab, "ESP & Visual", true)
CreateToggle(ESPSection, "ESP Enemies", "ESPEnemies")
CreateToggle(ESPSection, "ESP Fruits", "ESPFruits")
CreateToggle(ESPSection, "ESP Chests", "ESPChests")
CreateToggle(ESPSection, "Full Bright", "FullBright")

CreateButton(CombatSection, "Reset Character", Theme.Error, function()
    pcall(function()
        if Player.Character and Player.Character:FindFirstChild("Humanoid") then
            Player.Character.Humanoid.Health = 0
        end
    end)
end)

-- MISC TAB
local ServerSection = CreateSection(MiscTab, "Server", true)
CreateToggle(ServerSection, "Anti AFK", "AntiAFK")
CreateSlider(ServerSection, "Tween Speed", 100, 500, "TweenSpeed")

CreateButton(ServerSection, "🎁 Redeem All Codes", Theme.Success, function()
    StatusText.Text = "Redeeming codes..."
    StatusDot.BackgroundColor3 = Theme.Warning
    
    local codes = {"NEWTROLL", "Sub2CaptainMaui", "kittgaming", "Sub2Fer999", "Enyu_is_Pro", "Magicbus", "JCWK", "Starcodeheo", "Bluxxy", "Sub2OfficialNoobie", "TheGreatAce", "SUB2GAMERROBOT_EXP1", "StrawHatMaine", "Sub2NoobMaster123", "fudd10_v2", "Sub2Daigrock"}
    
    for i, code in ipairs(codes) do
        pcall(function()
            local remotes = ReplicatedStorage:FindFirstChild("Remotes")
            if remotes and remotes:FindFirstChild("Redeem") then
                remotes.Redeem:InvokeServer(code)
            end
        end)
        task.wait(0.15)
    end
    
    StatusText.Text = "All codes redeemed!"
    StatusDot.BackgroundColor3 = Theme.Success
end)

CreateButton(ServerSection, "🔄 Rejoin Server", Theme.Warning, function()
    TeleportService:Teleport(game.PlaceId, Player)
end)

CreateButton(ServerSection, "🌐 Server Hop", Theme.Accent, function()
    StatusText.Text = "Finding server..."
    pcall(function()
        local servers = HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?sortOrder=Asc&limit=100"))
        for _, server in pairs(servers.data) do
            if server.playing < server.maxPlayers and server.id ~= game.JobId then
                TeleportService:TeleportToPlaceInstance(game.PlaceId, server.id, Player)
                break
            end
        end
    end)
end)

-- ACTIVATE FIRST TAB
Tween(Tabs["Farm"].Button, {BackgroundColor3 = Theme.Accent, TextColor3 = Theme.Background}, 0)
Tabs["Farm"].Content.Visible = true
ActiveTab = "Farm"

-- K KEY TOGGLE
UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.K then
        Settings.AutoAttack = not Settings.AutoAttack
        if Toggles["AutoAttack"] then
            Toggles["AutoAttack"](Settings.AutoAttack)
        end
        StatusText.Text = "Auto Attack: " .. (Settings.AutoAttack and "ON" or "OFF")
        StatusDot.BackgroundColor3 = Settings.AutoAttack and Theme.Success or Theme.TextDim
    end
end)

-- CHARACTER HANDLER
Player.CharacterAdded:Connect(function(char)
    repeat task.wait(0.1) until char:FindFirstChild("HumanoidRootPart")
    repeat task.wait(0.1) until char:FindFirstChild("Humanoid")
    
    if Settings.WalkSpeed > 16 then
        pcall(function() char.Humanoid.WalkSpeed = Settings.WalkSpeed end)
    end
    if Settings.JumpPower > 50 then
        pcall(function() char.Humanoid.JumpPower = Settings.JumpPower end)
    end
end)

-- MAIN LOOPS

-- No Clip & Energy
spawn(function()
    while task.wait(0.1) do
        pcall(function()
            local char = Player.Character
            if not char then return end
            
            if Settings.NoClip then
                for _, part in pairs(char:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
            
            if Settings.InfiniteEnergy then
                local energy = char:FindFirstChild("Energy")
                if energy then energy.Value = 5000 end
            end
            
            if Settings.FullBright then
                Lighting.Brightness = 2
                Lighting.ClockTime = 14
                Lighting.FogEnd = 100000
                Lighting.GlobalShadows = false
            end
        end)
    end
end)

-- Auto Attack
spawn(function()
    while true do
        if Settings.AutoAttack then
            PerformAttack()
        end
        task.wait(Settings.AttackSpeed)
    end
end)

-- Bring Mob
spawn(function()
    while task.wait(0.1) do
        pcall(function()
            if Settings.BringMob and Settings.BringMobSelected then
                Settings.BringMobCount = BringAllMobs()
            end
        end)
    end
end)

-- Haki
spawn(function()
    while task.wait(0.4) do
        pcall(function()
            local remotes = ReplicatedStorage:FindFirstChild("Remotes")
            if not remotes or not remotes:FindFirstChild("CommF_") then return end
            
            if Settings.AutoBuso then
                remotes.CommF_:InvokeServer("Buso")
            end
            if Settings.AutoKen then
                remotes.CommF_:InvokeServer("Ken")
            end
        end)
    end
end)

-- Auto Stats
spawn(function()
    while task.wait(0.12) do
        pcall(function()
            if Settings.AutoStats then
                local remotes = ReplicatedStorage:FindFirstChild("Remotes")
                if remotes and remotes:FindFirstChild("CommF_") then
                    remotes.CommF_:InvokeServer("AddPoint", Settings.SelectedStat, 1)
                end
            end
        end)
    end
end)

-- AUTO FRUIT (ULTRA FAST)
spawn(function()
    while task.wait(0.5) do
        pcall(function()
            if Settings.AutoFruit and not Settings.CollectingItem and not Settings.IsTweening then
                local fruit, dist = FindNearestFruit()
                if fruit and dist < 8000 then
                    Settings.CollectingItem = true
                    StatusText.Text = "🍎 Fruit found! " .. math.floor(dist) .. "m - RUSHING"
                    StatusDot.BackgroundColor3 = Theme.Warning
                    
                    -- ULTRA FAST TWEEN
                    FastTweenTo(fruit.Handle.Position + Vector3.new(0, 2, 0), function()
                        task.wait(0.1)
                        pcall(function()
                            local char = Player.Character
                            if char and char:FindFirstChild("Humanoid") then
                                char.Humanoid:EquipTool(fruit)
                            end
                        end)
                        StatusText.Text = "🍎 Fruit collected!"
                        StatusDot.BackgroundColor3 = Theme.Success
                        task.wait(0.3)
                        Settings.CollectingItem = false
                    end)
                end
            end
        end)
    end
end)

-- Auto Chest
spawn(function()
    while task.wait(2) do
        pcall(function()
            if Settings.AutoChest and not Settings.CollectingItem and not Settings.IsTweening then
                local chest, dist = FindNearestChest()
                if chest and dist < 5000 then
                    Settings.CollectingItem = true
                    StatusText.Text = "📦 Chest found! " .. math.floor(dist) .. "m"
                    StatusDot.BackgroundColor3 = Theme.Warning
                    
                    local pos
                    if chest:IsA("Model") and chest:FindFirstChild("Hitbox") then
                        pos = chest.Hitbox.Position
                    elseif chest:IsA("Model") and chest.PrimaryPart then
                        pos = chest.PrimaryPart.Position
                    else
                        pos = chest.Position
                    end
                    
                    if pos then
                        TweenTo(pos + Vector3.new(0, 3, 0), Settings.TweenSpeed, function()
                            StatusText.Text = "📦 Chest collected!"
                            StatusDot.BackgroundColor3 = Theme.Success
                            task.wait(0.3)
                            Settings.CollectingItem = false
                        end)
                    else
                        Settings.CollectingItem = false
                    end
                end
            end
        end)
    end
end)

-- Auto Farm
spawn(function()
    while task.wait(0.15) do
        pcall(function()
            if Settings.AutoFarm and Settings.SelectedMob and not Settings.CollectingItem then
                local char = Player.Character
                if not char or not char:FindFirstChild("HumanoidRootPart") then return end
                
                local mob = Settings.SelectedMob
                local nearest, dist = GetNearestMob(mob.Name)
                
                if nearest and nearest:FindFirstChild("HumanoidRootPart") then
                    local targetPos = nearest.HumanoidRootPart.Position + Vector3.new(0, Settings.FarmHeight, 0)
                    
                    if dist > 50 and not Settings.IsTweening then
                        TweenTo(targetPos, Settings.TweenSpeed)
                    elseif dist <= 50 then
                        char.HumanoidRootPart.CFrame = CFrame.new(targetPos)
                    end
                    
                    StatusText.Text = "Farming: " .. mob.Name .. " | " .. math.floor(dist) .. "m"
                else
                    if not Settings.IsTweening then
                        TweenTo(mob.Location + Vector3.new(0, Settings.FarmHeight, 0), Settings.TweenSpeed)
                    end
                    StatusText.Text = "Going to: " .. mob.Name
                end
            end
        end)
    end
end)

-- Kill Aura
spawn(function()
    while task.wait(0.1) do
        pcall(function()
            if Settings.KillAura then
                local char = Player.Character
                if not char or not char:FindFirstChild("HumanoidRootPart") then return end
                
                local hrp = char.HumanoidRootPart
                local enemies = workspace:FindFirstChild("Enemies")
                if not enemies then return end
                
                for _, enemy in pairs(enemies:GetChildren()) do
                    if enemy:FindFirstChild("HumanoidRootPart") and enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 then
                        local dist = (enemy.HumanoidRootPart.Position - hrp.Position).Magnitude
                        if dist <= Settings.KillAuraRange then
                            PerformAttack()
                            break
                        end
                    end
                end
            end
        end)
    end
end)

-- ESP
spawn(function()
    while task.wait(1.5) do
        pcall(function()
            for _, obj in pairs(workspace:GetDescendants()) do
                if obj.Name == "KXI_ESP" then obj:Destroy() end
            end
            
            local char = Player.Character
            if not char or not char:FindFirstChild("HumanoidRootPart") then return end
            local hrp = char.HumanoidRootPart
            
            if Settings.ESPEnemies then
                local enemies = workspace:FindFirstChild("Enemies")
                if enemies then
                    for _, enemy in pairs(enemies:GetChildren()) do
                        if enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 and enemy:FindFirstChild("HumanoidRootPart") then
                            local dist = math.floor((enemy.HumanoidRootPart.Position - hrp.Position).Magnitude)
                            
                            local bg = Instance.new("BillboardGui")
                            bg.Name = "KXI_ESP"
                            bg.Size = UDim2.new(0, 70, 0, 28)
                            bg.AlwaysOnTop = true
                            bg.MaxDistance = 2000
                            bg.Adornee = enemy.HumanoidRootPart
                            bg.Parent = enemy
                            
                            local lbl = Instance.new("TextLabel")
                            lbl.Size = UDim2.new(1, 0, 1, 0)
                            lbl.BackgroundColor3 = Theme.Error
                            lbl.BackgroundTransparency = 0.3
                            lbl.TextColor3 = Theme.Text
                            lbl.TextScaled = true
                            lbl.Font = Enum.Font.GothamBold
                            lbl.Text = enemy.Name .. "\n" .. dist .. "m"
                            lbl.Parent = bg
                            CreateRound(lbl, 4)
                        end
                    end
                end
            end
            
            if Settings.ESPFruits then
                for _, obj in pairs(workspace:GetDescendants()) do
                    if obj:IsA("Tool") and obj:FindFirstChild("Handle") then
                        local dist = math.floor((obj.Handle.Position - hrp.Position).Magnitude)
                        
                        local bg = Instance.new("BillboardGui")
                        bg.Name = "KXI_ESP"
                        bg.Size = UDim2.new(0, 70, 0, 28)
                        bg.AlwaysOnTop = true
                        bg.MaxDistance = 5000
                        bg.Adornee = obj.Handle
                        bg.Parent = obj.Handle
                        
                        local lbl = Instance.new("TextLabel")
                        lbl.Size = UDim2.new(1, 0, 1, 0)
                        lbl.BackgroundColor3 = Color3.fromRGB(200, 80, 255)
                        lbl.BackgroundTransparency = 0.3
                        lbl.TextColor3 = Theme.Text
                        lbl.TextScaled = true
                        lbl.Font = Enum.Font.GothamBold
                        lbl.Text = "🍎 " .. obj.Name .. "\n" .. dist .. "m"
                        lbl.Parent = bg
                        CreateRound(lbl, 4)
                    end
                end
            end
            
            if Settings.ESPChests then
                for _, obj in pairs(workspace:GetDescendants()) do
                    if obj.Name:find("Chest") and (obj:IsA("Model") or obj:IsA("Part")) then
                        local part
                        if obj:IsA("Model") and obj:FindFirstChild("Hitbox") then
                            part = obj.Hitbox
                        elseif obj:IsA("Model") and obj.PrimaryPart then
                            part = obj.PrimaryPart
                        elseif obj:IsA("Part") then
                            part = obj
                        end
                        
                        if part then
                            local dist = math.floor((part.Position - hrp.Position).Magnitude)
                            
                            local bg = Instance.new("BillboardGui")
                            bg.Name = "KXI_ESP"
                            bg.Size = UDim2.new(0, 60, 0, 22)
                            bg.AlwaysOnTop = true
                            bg.MaxDistance = 3000
                            bg.Adornee = part
                            bg.Parent = part
                            
                            local lbl = Instance.new("TextLabel")
                            lbl.Size = UDim2.new(1, 0, 1, 0)
                            lbl.BackgroundColor3 = Theme.Warning
                            lbl.BackgroundTransparency = 0.3
                            lbl.TextColor3 = Theme.Background
                            lbl.TextScaled = true
                            lbl.Font = Enum.Font.GothamBold
                            lbl.Text = "📦 " .. dist .. "m"
                            lbl.Parent = bg
                            CreateRound(lbl, 4)
                        end
                    end
                end
            end
        end)
    end
end)

-- Anti AFK
Player.Idled:Connect(function()
    if Settings.AntiAFK then
        VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
        task.wait(1)
        VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
    end
end)

-- OPENING ANIMATION
MainFrame.Size = UDim2.new(0, 0, 0, 0)
MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
MainFrame.BackgroundTransparency = 1

task.wait(0.1)
Tween(MainFrame, {
    Size = originalSize,
    Position = UDim2.new(0.5, -375, 0.5, -240),
    BackgroundTransparency = 0
}, 0.4, Enum.EasingStyle.Back)

print("═══════════════════════════════════════")
print("   KXI SCRIPT - Loaded Successfully")
print("   Press K to toggle Auto Attack")
print("═══════════════════════════════════════")

StatusText.Text = "KXI SCRIPT Ready • Press K for Attack"
StatusDot.BackgroundColor3 = Theme.Success
