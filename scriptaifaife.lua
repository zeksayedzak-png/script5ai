-- Blox Fruits: Omni-Matrix v1.0
-- Complete Mobile Control System
-- Universal Fruit & Game Manipulation

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local MarketplaceService = game:GetService("MarketplaceService")

-- Omni Configuration
local LOCAL_PLAYER = Players.LocalPlayer
local IS_MOBILE = UserInputService.TouchEnabled
local OMNI_ID = "OMNI_" .. math.random(10000, 99999)

print("\n" .. string.rep("🌀", 50))
print("      OMN1-MATRIX v1.0")
print("   Complete Blox Fruits Control")
print(string.rep("🌀", 50))

-- ===========================================
-- UNIVERSAL FRUIT CONTROL
-- ===========================================

local FruitOmni = {
    FruitDatabase = {},
    SpawnLocations = {},
    TeleportPoints = {},
    ActiveManipulations = {}
}

function FruitOmni:Initialize()
    print("🍎 Initializing Universal Fruit Control...")
    
    -- Load complete fruit database
    self:LoadFruitDatabase()
    
    -- Map all spawn locations
    self:MapSpawnLocations()
    
    -- Create teleport network
    self:CreateTeleportNetwork()
    
    print("✅ Fruit Control: Universal")
end

function FruitOmni:LoadFruitDatabase()
    -- Complete Blox Fruits database
    self.FruitDatabase = {
        -- Mythical
        ["Leopard"] = {Rarity = "Mythical", Value = 5000000, Color = Color3.new(1, 0.5, 0), Ability = "Transformation"},
        ["Dragon"] = {Rarity = "Mythical", Value = 4500000, Color = Color3.new(1, 0, 0), Ability = "Flight"},
        ["Kitsune"] = {Rarity = "Mythical", Value = 4000000, Color = Color3.new(1, 1, 0), Ability = "Illusion"},
        ["T-Rex"] = {Rarity = "Mythical", Value = 3500000, Color = Color3.new(0.5, 0.5, 0), Ability = "Rage"},
        ["Mammoth"] = {Rarity = "Mythical", Value = 3000000, Color = Color3.new(0.8, 0.6, 0.2), Ability = "Strength"},
        
        -- Legendary
        ["Spirit"] = {Rarity = "Legendary", Value = 2500000, Color = Color3.new(0.5, 0, 1), Ability = "Possession"},
        ["Venom"] = {Rarity = "Legendary", Value = 2000000, Color = Color3.new(0, 1, 0), Ability = "Poison"},
        ["Control"] = {Rarity = "Legendary", Value = 1800000, Color = Color3.new(0, 0, 1), Ability = "Telekenesis"},
        ["Dough"] = {Rarity = "Legendary", Value = 1600000, Color = Color3.new(1, 0.8, 0.6), Ability = "Elasticity"},
        ["Shadow"] = {Rarity = "Legendary", Value = 1400000, Color = Color3.new(0.2, 0.2, 0.2), Ability = "Stealth"},
        
        -- Rare
        ["Gravity"] = {Rarity = "Rare", Value = 1000000, Color = Color3.new(0.5, 0, 0.5), Ability = "Gravity Control"},
        ["Phoenix"] = {Rarity = "Rare", Value = 800000, Color = Color3.new(1, 0.3, 0), Ability = "Rebirth"},
        ["Blizzard"] = {Rarity = "Rare", Value = 700000, Color = Color3.new(0, 0.8, 1), Ability = "Ice"},
        ["Sound"] = {Rarity = "Rare", Value = 600000, Color = Color3.new(0, 1, 1), Ability = "Sonic"},
        ["Pain"] = {Rarity = "Rare", Value = 500000, Color = Color3.new(1, 0, 0.5), Ability = "Aura"},
        
        -- Common
        ["Flame"] = {Rarity = "Common", Value = 300000, Color = Color3.new(1, 0, 0), Ability = "Fire"},
        ["Ice"] = {Rarity = "Common", Value = 250000, Color = Color3.new(0, 0.5, 1), Ability = "Freeze"},
        ["Sand"] = {Rarity = "Common", Value = 200000, Color = Color3.new(1, 0.8, 0), Ability = "Desert"},
        ["Dark"] = {Rarity = "Common", Value = 150000, Color = Color3.new(0.1, 0.1, 0.1), Ability = "Darkness"},
        ["Diamond"] = {Rarity = "Common", Value = 100000, Color = Color3.new(0.8, 0.8, 1), Ability = "Hardness"}
    }
end

function FruitOmni:SpawnFruit(fruitName, position)
    print("🍎 Spawning: " .. fruitName)
    
    local fruitData = self.FruitDatabase[fruitName]
    if not fruitData then
        print("❌ Fruit not in database")
        return nil
    end
    
    -- Create fruit model
    local fruit = Instance.new("Part")
    fruit.Name = fruitName .. "_Fruit"
    fruit.Size = Vector3.new(3, 3, 3)
    fruit.Position = position or Workspace.CurrentCamera.CFrame.Position + Vector3.new(0, 5, 0)
    fruit.BrickColor = BrickColor.new(fruitData.Color)
    fruit.Material = Enum.Material.Neon
    fruit.Anchored = true
    fruit.CanCollide = false
    
    -- Add special mesh
    local mesh = Instance.new("SpecialMesh")
    mesh.MeshType = Enum.MeshType.Sphere
    mesh.Scale = Vector3.new(1, 1, 1)
    mesh.Parent = fruit
    
    -- Add glow
    local glow = Instance.new("PointLight")
    glow.Brightness = 5
    glow.Range = 15
    glow.Color = fruitData.Color
    glow.Parent = fruit
    
    -- Add rarity indicator
    local billboard = Instance.new("BillboardGui")
    billboard.Size = UDim2.new(0, 100, 0, 40)
    billboard.AlwaysOnTop = true
    
    local label = Instance.new("TextLabel")
    label.Text = fruitName .. "\n" .. fruitData.Rarity
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.TextColor3 = fruitData.Color
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Parent = billboard
    
    billboard.Parent = fruit
    
    -- Add click functionality
    local clickDetector = Instance.new("ClickDetector")
    clickDetector.MaxActivationDistance = 20
    clickDetector.MouseClick:Connect(function(player)
        self:CollectFruit(fruit, player)
    end)
    clickDetector.Parent = fruit
    
    fruit.Parent = Workspace
    
    -- Store in active manipulations
    self.ActiveManipulations[fruit] = {
        Type = "SpawnedFruit",
        Data = fruitData,
        Time = os.time()
    }
    
    return fruit
end

function FruitOmni:CollectFruit(fruit, player)
    print("🎯 Collecting fruit for: " .. player.Name)
    
    -- Visual collection effect
    local effect = Instance.new("Part")
    effect.Size = Vector3.new(5, 5, 5)
    effect.Position = fruit.Position
    effect.BrickColor = fruit.BrickColor
    effect.Material = Enum.Material.Neon
    effect.Anchored = true
    effect.CanCollide = false
    effect.Transparency = 0.3
    effect.Parent = Workspace
    
    -- Explosion effect
    local explosion = Instance.new("Explosion")
    explosion.Position = fruit.Position
    explosion.BlastPressure = 0
    explosion.BlastRadius = 10
    explosion.Visible = false
    explosion.Parent = Workspace
    
    -- Remove fruit
    fruit:Destroy()
    
    -- Remove effect after 1 second
    spawn(function()
        wait(1)
        effect:Destroy()
    end)
    
    return true
end

-- ===========================================
-- UNIVERSAL TELEPORT SYSTEM
-- ===========================================

local TeleportOmni = {
    LocationDatabase = {},
    TeleportHistory = {},
    CurrentLocation = nil
}

function TeleportOmni:Initialize()
    print("📍 Initializing Universal Teleport...")
    
    -- Load all Blox Fruits locations
    self:LoadLocationDatabase()
    
    -- Create teleport markers
    self:CreateTeleportMarkers()
    
    print("✅ Teleport System: Complete")
end

function TeleportOmni:LoadLocationDatabase()
    -- All Blox Fruits locations
    self.LocationDatabase = {
        -- Islands
        ["Starter Island"] = Vector3.new(-900, 80, -1300),
        ["Jungle"] = Vector3.new(-1500, 100, 500),
        ["Pirate Village"] = Vector3.new(-1100, 100, 3800),
        ["Desert"] = Vector3.new(900, 100, 3700),
        ["Snow Mountain"] = Vector3.new(1300, 300, -1200),
        
        -- Boss Locations
        ["Boss Arena 1"] = Vector3.new(-800, 100, -800),
        ["Boss Arena 2"] = Vector3.new(1200, 100, 2800),
        ["Boss Arena 3"] = Vector3.new(-2000, 100, 1000),
        
        -- Sea Locations
        ["Floating Turtle"] = Vector3.new(-3800, 100, -300),
        ["Ghost Ship"] = Vector3.new(4500, 100, 2500),
        ["Ice Castle"] = Vector3.new(1200, 500, -800),
        
        -- Special Areas
        ["Sky Island"] = Vector3.new(0, 2000, 0),
        ["Underwater City"] = Vector3.new(2800, -500, -800),
        ["Volcano"] = Vector3.new(-2800, 300, 1800),
        ["Dark Realm"] = Vector3.new(4500, 100, -3500),
        
        -- Spawn Points
        ["Fruit Spawn 1"] = Vector3.new(-600, 100, -200),
        ["Fruit Spawn 2"] = Vector3.new(800, 100, 1200),
        ["Fruit Spawn 3"] = Vector3.new(-1200, 100, 2800),
        ["Fruit Spawn 4"] = Vector3.new(2800, 100, -1200),
        
        -- Safe Zones
        ["Safe Zone 1"] = Vector3.new(-500, 100, -500),
        ["Safe Zone 2"] = Vector3.new(500, 100, 500)
    }
end

function TeleportOmni:TeleportTo(locationName)
    local location = self.LocationDatabase[locationName]
    if not location then
        print("❌ Location not found: " .. locationName)
        return false
    end
    
    print("📍 Teleporting to: " .. locationName)
    
    local character = LOCAL_PLAYER.Character
    if not character or not character.PrimaryPart then
        print("❌ No character found")
        return false
    end
    
    -- Smooth teleport with effects
    self:CreateTeleportEffect(character.PrimaryPart.Position)
    
    -- Actual teleport
    character:SetPrimaryPartCFrame(CFrame.new(location + Vector3.new(0, 5, 0)))
    
    -- Arrival effect
    self:CreateArrivalEffect(location)
    
    -- Record in history
    table.insert(self.TeleportHistory, {
        Location = locationName,
        Time = os.time(),
        Position = location
    })
    
    self.CurrentLocation = locationName
    
    return true
end

function TeleportOmni:CreateTeleportEffect(position)
    -- Departure effect
    local ring = Instance.new("Part")
    ring.Name = "TeleportRing"
    ring.Size = Vector3.new(10, 1, 10)
    ring.Position = position
    ring.Anchored = true
    ring.CanCollide = false
    ring.Transparency = 0.3
    ring.Color = Color3.new(0, 1, 1)
    ring.Material = Enum.Material.Neon
    
    local mesh = Instance.new("CylinderMesh")
    mesh.Parent = ring
    
    ring.Parent = Workspace
    
    -- Animate departure
    spawn(function()
        for i = 1, 10 do
            ring.Transparency = ring.Transparency + 0.07
            ring.Size = ring.Size + Vector3.new(2, 0, 2)
            wait(0.05)
        end
        ring:Destroy()
    end)
end

-- ===========================================
-- PLAYER ENHANCEMENT SYSTEM
-- ===========================================

local PlayerOmni = {
    StatBoosts = {},
    ActiveEffects = {},
    EnhancementLevel = 0
}

function PlayerOmni:Initialize()
    print("💪 Initializing Player Enhancement...")
    
    -- Setup stat boosts
    self:SetupStatBoosts()
    
    -- Start enhancement monitoring
    self:MonitorEnhancements()
    
    print("✅ Player Enhancement: Active")
end

function PlayerOmni:SetupStatBoosts()
    self.StatBoosts = {
        ["Health"] = {Base = 100, Multiplier = 1.0, Max = 10000},
        ["Damage"] = {Base = 10, Multiplier = 1.0, Max = 1000},
        ["Speed"] = {Base = 16, Multiplier = 1.0, Max = 200},
        ["Jump"] = {Base = 50, Multiplier = 1.0, Max = 500},
        ["Defense"] = {Base = 0, Multiplier = 1.0, Max = 100}
    }
end

function PlayerOmni:ApplyBoost(statName, multiplier)
    local character = LOCAL_PLAYER.Character
    if not character then return false end
    
    local humanoid = character:FindFirstChild("Humanoid")
    if not humanoid then return false end
    
    local boost = self.StatBoosts[statName]
    if not boost then return false end
    
    -- Apply boost
    if statName == "Health" then
        humanoid.MaxHealth = math.min(boost.Max, humanoid.MaxHealth * multiplier)
        humanoid.Health = humanoid.MaxHealth
    elseif statName == "Speed" then
        humanoid.WalkSpeed = math.min(boost.Max, humanoid.WalkSpeed * multiplier)
    elseif statName == "Jump" then
        humanoid.JumpPower = math.min(boost.Max, humanoid.JumpPower * multiplier)
    end
    
    -- Record effect
    self.ActiveEffects[statName] = {
        Multiplier = multiplier,
        AppliedAt = os.time(),
        Duration = 300 -- 5 minutes
    }
    
    -- Visual feedback
    self:ShowBoostEffect(character, statName, multiplier)
    
    return true
end

function PlayerOmni:ShowBoostEffect(character, statName, multiplier)
    local effect = Instance.new("Part")
    effect.Name = "BoostEffect_" .. statName
    effect.Size = Vector3.new(5, 5, 5)
    effect.Position = character.PrimaryPart.Position
    effect.Anchored = true
    effect.CanCollide = false
    effect.Transparency = 0.5
    
    -- Color based on stat
    local colors = {
        ["Health"] = Color3.new(1, 0, 0),
        ["Damage"] = Color3.new(1, 0.5, 0),
        ["Speed"] = Color3.new(0, 1, 0),
        ["Jump"] = Color3.new(0, 0, 1),
        ["Defense"] = Color3.new(1, 1, 0)
    }
    
    effect.Color = colors[statName] or Color3.new(1, 1, 1)
    effect.Material = Enum.Material.Neon
    
    local mesh = Instance.new("SphereMesh")
    mesh.Parent = effect
    
    effect.Parent = Workspace
    
    -- Fade out
    spawn(function()
        for i = 1, 20 do
            effect.Transparency = effect.Transparency + 0.05
            effect.Size = effect.Size + Vector3.new(0.5, 0.5, 0.5)
            wait(0.1)
        end
        effect:Destroy()
    end)
end

-- ===========================================
-- COMBAT ASSIST SYSTEM
-- ===========================================

local CombatOmni = {
    AutoCombat = false,
    TargetPriority = {},
    CombatStyles = {},
    AttackPatterns = {}
}

function CombatOmni:Initialize()
    print("⚔️ Initializing Combat Assist...")
    
    -- Setup combat styles
    self:SetupCombatStyles()
    
    -- Setup attack patterns
    self:SetupAttackPatterns()
    
    print("✅ Combat Assist: Ready")
end

function CombatOmni:SetupCombatStyles()
    self.CombatStyles = {
        ["Aggressive"] = {
            AttackRange = 50,
            AttackCooldown = 0.5,
            DodgeChance = 0.3,
            Focus = "Damage"
        },
        ["Defensive"] = {
            AttackRange = 30,
            AttackCooldown = 1.0,
            DodgeChance = 0.7,
            Focus = "Survival"
        },
        ["Balanced"] = {
            AttackRange = 40,
            AttackCooldown = 0.75,
            DodgeChance = 0.5,
            Focus = "Both"
        },
        ["Sneaky"] = {
            AttackRange = 20,
            AttackCooldown = 0.3,
            DodgeChance = 0.8,
            Focus = "Critical"
        }
    }
end

function CombatOmni:ToggleAutoCombat()
    self.AutoCombat = not self.AutoCombat
    
    if self.AutoCombat then
        print("⚔️ Auto Combat: ACTIVE")
        self:StartAutoCombat()
    else
        print("⚔️ Auto Combat: INACTIVE")
    end
    
    return self.AutoCombat
end

function CombatOmni:StartAutoCombat()
    spawn(function()
        while self.AutoCombat do
            -- Find nearest enemy
            local target = self:FindNearestEnemy()
            
            if target then
                -- Attack target
                self:ExecuteAttack(target)
            end
            
            wait(0.5)
        end
    end)
end

function CombatOmni:FindNearestEnemy()
    local character = LOCAL_PLAYER.Character
    if not character or not character.PrimaryPart then return nil end
    
    local nearest = nil
    local nearestDist = 1000
    
    for _, npc in pairs(Workspace:GetChildren()) do
        if npc:FindFirstChild("Humanoid") and npc.Humanoid.Health > 0 then
            local dist = (character.PrimaryPart.Position - npc.PrimaryPart.Position).Magnitude
            
            if dist < nearestDist then
                nearest = npc
                nearestDist = dist
            end
        end
    end
    
    return nearest
end

-- ===========================================
-- INVENTORY MANAGEMENT
-- ===========================================

local InventoryOmni = {
    Items = {},
    Weapons = {},
    Fruits = {},
    Storage = {}
}

function InventoryOmni:Initialize()
    print("🎒 Initializing Inventory System...")
    
    -- Scan player inventory
    self:ScanInventory()
    
    -- Setup storage system
    self:SetupStorage()
    
    print("✅ Inventory System: Loaded")
end

function InventoryOmni:ScanInventory()
    -- Scan backpack
    local backpack = LOCAL_PLAYER:FindFirstChild("Backpack")
    if backpack then
        for _, item in pairs(backpack:GetChildren()) do
            if item:IsA("Tool") then
                self.Weapons[item.Name] = {
                    Object = item,
                    Type = "Weapon",
                    Value = item:GetAttribute("Value") or 1000
                }
            end
        end
    end
    
    -- Scan player for fruits
    for _, obj in pairs(Workspace:GetChildren()) do
        if obj.Name:find("Fruit") then
            self.Fruits[obj.Name] = {
                Object = obj,
                Type = "Fruit",
                Position = obj.Position
            }
        end
    end
end

-- ===========================================
-- OMN1 INTERFACE (Mobile Optimized)
-- ===========================================

local OmniInterface = {
    ScreenGui = nil,
    MainOrb = nil,
    ControlPanels = {},
    ActivePanel = nil
}

function OmniInterface:Create()
    print("🖥️ Creating Omni Interface...")
    
    local playerGui = LOCAL_PLAYER:WaitForChild("PlayerGui")
    
    -- Remove old interface
    local oldUI = playerGui:FindFirstChild("OmniMatrixUI")
    if oldUI then oldUI:Destroy() end
    
    -- Create main interface
    self.ScreenGui = Instance.new("ScreenGui")
    self.ScreenGui.Name = "OmniMatrixUI"
    self.ScreenGui.DisplayOrder = 999
    self.ScreenGui.ResetOnSpawn = false
    
    -- Create main control orb
    self.MainOrb = self:CreateMainOrb()
    
    -- Create control panels
    self:CreateControlPanels()
    
    -- Create notification system
    self:CreateNotificationSystem()
    
    -- Assembly
    self.MainOrb.Parent = self.ScreenGui
    self.ScreenGui.Parent = playerGui
    
    print("✅ Omni Interface: Created")
    return self.ScreenGui
end

function OmniInterface:CreateMainOrb()
    -- Main control orb (central interface)
    local orb = Instance.new("Frame")
    orb.Name = "OmniOrb"
    orb.Size = IS_MOBILE and UDim2.new(0.15, 0, 0.15, 0) or UDim2.new(0.1, 0, 0.1, 0)
    orb.Position = UDim2.new(0.02, 0, 0.4, 0)
    orb.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
    orb.BackgroundTransparency = 0.2
    orb.BorderSizePixel = 2
    orb.BorderColor3 = Color3.new(0.5, 0, 1)
    
    -- Make circular
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = orb
    
    -- Orb glow
    local glow = Instance.new("Frame")
    glow.Name = "OrbGlow"
    glow.Size = UDim2.new(0.8, 0, 0.8, 0)
    glow.Position = UDim2.new(0.1, 0, 0.1, 0)
    glow.BackgroundColor3 = Color3.new(0.3, 0, 0.6)
    glow.BackgroundTransparency = 0.5
    
    local glowCorner = Instance.new("UICorner")
    glowCorner.CornerRadius = UDim.new(1, 0)
    glowCorner.Parent = glow
    
    -- Pulsing animation
    spawn(function()
        while orb and orb.Parent do
            TweenService:Create(glow, TweenInfo.new(1.5), {
                BackgroundTransparency = 0.3,
                Size = UDim2.new(0.9, 0, 0.9, 0)
            }):Play()
            wait(1.5)
            
            TweenService:Create(glow, TweenInfo.new(1.5), {
                BackgroundTransparency = 0.5,
                Size = UDim2.new(0.8, 0, 0.8, 0)
            }):Play()
            wait(1.5)
        end
    end)
    
    -- Orb label
    local label = Instance.new("TextLabel")
    label.Name = "OrbLabel"
    label.Text = "🌀"
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.new(1, 1, 1)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBlack
    
    -- Toggle panels on click
    label.MouseButton1Click:Connect(function()
        self:ToggleControlPanels()
    end)
    
    -- Assembly
    glow.Parent = orb
    label.Parent = orb
    
    -- Make draggable
    self:MakeOrbDraggable(orb)
    
    return orb
end

function OmniInterface:CreateControlPanels()
    -- Create circular control panels around orb
    local panels = {
        {Name = "FruitPanel", Symbol = "🍎", Color = Color3.fromRGB(255, 100, 100), Angle = 0},
        {Name = "TeleportPanel", Symbol = "📍", Color = Color3.fromRGB(100, 200, 255), Angle = 60},
        {Name = "PlayerPanel", Symbol = "💪", Color = Color3.fromRGB(100, 255, 100), Angle = 120},
        {Name = "CombatPanel", Symbol = "⚔️", Color = Color3.fromRGB(255, 200, 100), Angle = 180},
        {Name = "InventoryPanel", Symbol = "🎒", Color = Color3.fromRGB(200, 100, 255), Angle = 240},
        {Name = "SystemPanel", Symbol = "⚙️", Color = Color3.fromRGB(150, 150, 150), Angle = 300}
    }
    
    local radius = IS_MOBILE and 100 or 80
    
    for _, panelData in pairs(panels) do
        local panel = Instance.new("TextButton")
        panel.Name = panelData.Name
        panel.Text = panelData.Symbol
        panel.Size = IS_MOBILE and UDim2.new(0.12, 0, 0.12, 0) or UDim2.new(0.08, 0, 0.08, 0)
        
        -- Calculate circular position
        local angle = math.rad(panelData.Angle)
        local x = radius * math.cos(angle)
        local y = radius * math.sin(angle)
        
        panel.Position = UDim2.new(0, x + 40, 0, y + 40)
        panel.BackgroundColor3 = panelData.Color
        panel.TextColor3 = Color3.new(1, 1, 1)
        panel.TextScaled = true
        panel.Font = Enum.Font.GothamBold
        panel.Visible = false -- Hidden by default
        
        -- Make circular
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(1, 0)
        corner.Parent = panel
        
        -- Panel functionality
        panel.MouseButton1Click:Connect(function()
            self:OpenPanel(panelData.Name)
        end)
        
        panel.Parent = self.ScreenGui
        self.ControlPanels[panelData.Name] = panel
    end
end

function OmniInterface:ToggleControlPanels()
    local visible = not self.ControlPanels["FruitPanel"].Visible
    
    for _, panel in pairs(self.ControlPanels) do
        panel.Visible = visible
        
        -- Animate appearance
        if visible then
            panel.Size = UDim2.new(0, 0, 0, 0)
            TweenService:Create(panel, TweenInfo.new(0.3), {
                Size = IS_MOBILE and UDim2.new(0.12, 0, 0.12, 0) or UDim2.new(0.08, 0, 0.08, 0)
            }):Play()
        end
    end
    
    self:ShowNotification(visible and "Control Panels: SHOWN" or "Control Panels: HIDDEN")
end

function OmniInterface:OpenPanel(panelName)
    self:ShowNotification("Opening: " .. panelName)
    
    -- Close current panel if any
    if self.ActivePanel then
        self.ControlPanels[self.ActivePanel].BackgroundColor3 = 
            self.ControlPanels[self.ActivePanel].BackgroundColor3 * 0.7
    end
    
    -- Highlight selected panel
    self.ControlPanels[panelName].BackgroundColor3 = Color3.new(1, 1, 1)
    self.ActivePanel = panelName
    
    -- Execute panel function
    if panelName == "FruitPanel" then
        self:OpenFruitPanel()
    elseif panelName == "TeleportPanel" then
        self:OpenTeleportPanel()
    elseif panelName == "PlayerPanel" then
        self:OpenPlayerPanel()
    end
end

function OmniInterface:OpenFruitPanel()
    -- Create fruit selection menu
    local fruitWindow = Instance.new("Frame")
    fruitWindow.Name = "FruitWindow"
    fruitWindow.Size = UDim2.new(0.4, 0, 0.6, 0)
    fruitWindow.Position = UDim2.new(0.3, 0, 0.2, 0)
    fruitWindow.BackgroundColor3 = Color3.fromRGB(40, 20, 40)
    fruitWindow.BorderSizePixel = 2
    fruitWindow.BorderColor3 = Color3.new(1, 0.5, 0)
    
    -- Title
    local title = Instance.new("TextLabel")
    title.Text = "🍎 FRUIT CONTROL"
    title.Size = UDim2.new(1, 0, 0.1, 0)
    title.BackgroundColor3 = Color3.fromRGB(100, 50, 100)
    title.TextColor3 = Color3.new(1, 1, 1)
    title.TextScaled = true
    title.Font = Enum.Font.GothamBold
    title.Parent = fruitWindow
    
    -- Fruit list
    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(0.9, 0, 0.8, 0)
    scroll.Position = UDim2.new(0.05, 0, 0.12, 0)
    scroll.BackgroundTransparency = 1
    scroll.ScrollBarThickness = 5
    
    local fruits = {"Leopard", "Dragon", "Kitsune", "T-Rex", "Mammoth", 
                   "Spirit", "Venom", "Control", "Dough", "Shadow"}
    
    for i, fruit in ipairs(fruits) do
        local button = Instance.new("TextButton")
        button.Text = "🍎 " .. fruit
        button.Size = UDim2.new(0.9, 0, 0, 40)
        button.Position = UDim2.new(0.05, 0, 0, (i-1) * 45)
        button.BackgroundColor3 = Color3.fromRGB(60, 30, 60)
        button.TextColor3 = Color3.new(1, 1, 1)
        button.TextScaled = true
        
        button.MouseButton1Click:Connect(function()
            FruitOmni:SpawnFruit(fruit, LOCAL_PLAYER.Character.PrimaryPart.Position + Vector3.new(0, 10, 0))
            self:ShowNotification("Spawned: " .. fruit)
            fruitWindow:Destroy()
        end)
        
        button.Parent = scroll
    end
    
    scroll.CanvasSize = UDim2.new(0, 0, 0, #fruits * 45)
    scroll.Parent = fruitWindow
    
    -- Close button
    local closeBtn = Instance.new("TextButton")
    closeBtn.Text = "CLOSE"
    closeBtn.Size = UDim2.new(0.3, 0, 0.08, 0)
    closeBtn.Position = UDim2.new(0.35, 0, 0.93, 0)
    closeBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    closeBtn.TextColor3 = Color3.new(1, 1, 1)
    closeBtn.TextScaled = true
    
    closeBtn.MouseButton1Click:Connect(function()
        fruitWindow:Destroy()
    end)
    
    closeBtn.Parent = fruitWindow
    fruitWindow.Parent = self.ScreenGui
end

function OmniInterface:MakeOrbDraggable(orb)
    local dragging = false
    local dragStart, startPos
    
    orb.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or 
           (IS_MOBILE and input.UserInputType == Enum.UserInputType.Touch) then
            dragging = true
            dragStart = input.Position
            startPos = orb.Position
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or 
                        (IS_MOBILE and input.UserInputType == Enum.UserInputType.Touch)) then
            local delta = input.Position - dragStart
            orb.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or 
           (IS_MOBILE and input.UserInputType == Enum.UserInputType.Touch) then
            dragging = false
        end
    end)
end

function OmniInterface:CreateNotificationSystem()
    -- Notification frame
    local notifyFrame = Instance.new("Frame")
    notifyFrame.Name = "Notifications"
    notifyFrame.Size = UDim2.new(0.35, 0, 0.3, 0)
    notifyFrame.Position = UDim2.new(0.63, 0, 0.02, 0)
    notifyFrame.BackgroundTransparency = 0.9
    notifyFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 30)
    notifyFrame.BorderSizePixel = 1
    notifyFrame.BorderColor3 = Color3.fromRGB(50, 50, 100)
    notifyFrame.Parent = self.ScreenGui
end

function OmniInterface:ShowNotification(message)
    local notifyFrame = self.ScreenGui:FindFirstChild("Notifications")
    if not notifyFrame then return end
    
    local notification = Instance.new("TextLabel")
    notification.Name = "Notify_" .. math.random(1000, 9999)
    notification.Text = "🔔 " .. message
    notification.Size = UDim2.new(0.9, 0, 0.2, 0)
    
    -- Stack notifications
    local existing = notifyFrame:GetChildren()
    notification.Position = UDim2.new(0.05, 0, 0, #existing * 25)
    
    notification.BackgroundTransparency = 0.7
    notification.BackgroundColor3 = Color3.fromRGB(30, 30, 60)
    notification.TextColor3 = Color3.new(0.9, 0.9, 1)
    notification.TextScaled = true
    notification.Font = Enum.Font.Code
    
    -- Fade in
    notification.TextTransparency = 1
    notification.Parent = notifyFrame
    TweenService:Create(notification, TweenInfo.new(0.5), {TextTransparency = 0}):Play()
    
    -- Auto-remove after 3 seconds
    spawn(function()
        wait(3)
        TweenService:Create(notification, TweenInfo.new(1), {TextTransparency = 1}):Play()
        wait(1)
        notification:Destroy()
    end)
end

-- ===========================================
-- OMN1 INITIALIZATION
-- ===========================================

local function InitializeOmniMatrix()
    -- Wait for system stability
    if not game:IsLoaded() then
        game.Loaded:Wait()
    end
    
    LOCAL_PLAYER:WaitForChild("PlayerGui")
    wait(2) -- System initialization
    
    -- Initialize all systems
    FruitOmni:Initialize()
    TeleportOmni:Initialize()
    PlayerOmni:Initialize()
    CombatOmni:Initialize()
    InventoryOmni:Initialize()
    OmniInterface:Create()
    
    -- Welcome notifications
    OmniInterface:ShowNotification("Omni-Matrix: ONLINE")
    OmniInterface:ShowNotification("Fruit Control: ACTIVE")
    OmniInterface:ShowNotification("Teleport Network: READY")
    OmniInterface:ShowNotification("Tap the orb for controls")
    
    -- System status
    print("\n✅ OMN1-MATRIX SYSTEMS:")
    print("   Fruit Control: 🍎 Complete")
    print("   Teleport System: 📍 Networked")
    print("   Player Enhancement: 💪 Active")
    print("   Combat Assist: ⚔️ Ready")
    print("   Inventory: 🎒 Scanned")
    print("   Interface: 🖥️ Mobile Optimized")
    print("\n🌀 Tap the Omni-Orb to begin!")
end

-- ===========================================
-- SYSTEM RECOVERY
-- ===========================================

local function OmniSafeInitialize()
    local success, omniError = pcall(InitializeOmniMatrix)
    
    if not success then
        warn("🌀 Omni-Matrix Error:")
        warn("   " .. tostring(omniError))
        
        -- Attempt system recovery
        wait(3)
        if OmniInterface and OmniInterface.ShowNotification then
            OmniInterface:ShowNotification("System Recovery: In Progress")
        end
        OmniSafeInitialize()
    end
end

-- ===========================================
-- PUBLIC OMN1 API
-- ===========================================

OmniSafeInitialize()

return {
    -- Quick Functions
    SpawnFruit = function(fruitName)
        return FruitOmni:SpawnFruit(fruitName)
    end,
    
    Teleport = function(locationName)
        return TeleportOmni:TeleportTo(locationName)
    end,
    
    BoostPlayer = function(stat, multiplier)
        return PlayerOmni:ApplyBoost(stat, multiplier or 2.0)
    end,
    
    ToggleAutoCombat = function()
        return CombatOmni:ToggleAutoCombat()
    end,
    
    -- Information
    GetSystemStatus = function()
        return {
            Fruits = #FruitOmni.ActiveManipulations,
            Locations = #TeleportOmni.LocationDatabase,
            PlayerBoosts = #PlayerOmni.ActiveEffects,
            AutoCombat = CombatOmni.AutoCombat,
            InventorySize = #InventoryOmni.Weapons + #InventoryOmni.Fruits
        }
    end,
    
    -- Interface
    ShowPanel = function(panelName)
        if OmniInterface then
            OmniInterface:OpenPanel(panelName)
            return true
        end
        return false
    end,
    
    -- System
    Version = "1.0",
    OmniID = OMNI_ID,
    Philosophy = "Complete control through intelligent design - everything at your fingertips."
}
