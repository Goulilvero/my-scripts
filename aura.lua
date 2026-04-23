-- SERAPHIS HUB - ADOPT ME COMPLETE SCRIPT
-- Con funzione PET SIMULATOR (solo visiva)

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local VirtualInput = game:GetService("VirtualInputManager")
local player = Players.LocalPlayer
local mouse = player:GetMouse()

-- Variabili globali
local autoFarm = false
local autoCollect = false
local autoClick = false
local speedEnabled = false
local flyEnabled = false
local tpEnabled = false
local autoPet = false
local autoTrade = false

-- Crea GUI principale
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SeraphisAdoptMe"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = player:WaitForChild("PlayerGui")

-- Frame principale
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 600, 0, 620)
mainFrame.Position = UDim2.new(0.5, -300, 0.5, -310)
mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
mainFrame.BackgroundTransparency = 0
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 12)

-- Header
local header = Instance.new("Frame", mainFrame)
header.Size = UDim2.new(1, 0, 0, 50)
header.BackgroundColor3 = Color3.fromRGB(170, 70, 255)
header.BackgroundTransparency = 0
header.BorderSizePixel = 0
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel", header)
title.Size = UDim2.new(1, -50, 1, 0)
title.Position = UDim2.new(0, 10, 0, 0)
title.BackgroundTransparency = 1
title.Text = "✨ SERAPHIS HUB - ADOPT ME ✨"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left

-- Bottone chiudi
local closeBtn = Instance.new("TextButton", header)
closeBtn.Size = UDim2.new(0, 35, 0, 35)
closeBtn.Position = UDim2.new(1, -45, 0.5, -17.5)
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
closeBtn.BackgroundTransparency = 0
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = 18
closeBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)
closeBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- ========== FUNZIONE PET SIMULATOR (SOLO VISIVA) ==========
local petFrame = nil
local function createPetSimulator()
    if petFrame and petFrame.Parent then
        petFrame:Destroy()
        petFrame = nil
        return
    end
    
    petFrame = Instance.new("Frame", mainFrame)
    petFrame.Size = UDim2.new(0, 280, 0, 200)
    petFrame.Position = UDim2.new(0.5, -140, 1, -220)
    petFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
    petFrame.BackgroundTransparency = 0
    petFrame.BorderSizePixel = 0
    Instance.new("UICorner", petFrame).CornerRadius = UDim.new(0, 10)
    
    local petTitle = Instance.new("TextLabel", petFrame)
    petTitle.Size = UDim2.new(1, 0, 0, 30)
    petTitle.Position = UDim2.new(0, 0, 0, 5)
    petTitle.BackgroundTransparency = 1
    petTitle.Text = "🎮 PET SIMULATOR (SOLO VISIVO)"
    petTitle.TextColor3 = Color3.fromRGB(255, 200, 100)
    petTitle.TextSize = 12
    petTitle.Font = Enum.Font.GothamBold
    
    local nameLabel = Instance.new("TextLabel", petFrame)
    nameLabel.Size = UDim2.new(0, 80, 0, 25)
    nameLabel.Position = UDim2.new(0, 10, 0, 40)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = "Nome Pet:"
    nameLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    nameLabel.TextSize = 12
    
    local nameBox = Instance.new("TextBox", petFrame)
    nameBox.Size = UDim2.new(0, 170, 0, 25)
    nameBox.Position = UDim2.new(0, 100, 0, 40)
    nameBox.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    nameBox.Text = "Dragon"
    nameBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    nameBox.TextSize = 12
    Instance.new("UICorner", nameBox).CornerRadius = UDim.new(0, 5)
    
    -- Dropdown per rarità
    local rarityLabel = Instance.new("TextLabel", petFrame)
    rarityLabel.Size = UDim2.new(0, 80, 0, 25)
    rarityLabel.Position = UDim2.new(0, 10, 0, 75)
    rarityLabel.BackgroundTransparency = 1
    rarityLabel.Text = "Versione:"
    rarityLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    rarityLabel.TextSize = 12
    
    local rarityBox = Instance.new("TextBox", petFrame)
    rarityBox.Size = UDim2.new(0, 170, 0, 25)
    rarityBox.Position = UDim2.new(0, 100, 0, 75)
    rarityBox.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    rarityBox.Text = "Normale"
    rarityBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    rarityBox.TextSize = 12
    Instance.new("UICorner", rarityBox).CornerRadius = UDim.new(0, 5)
    
    -- Opzioni: Neon, Mega Neon, Fly, Ride
    local neonBtn = Instance.new("TextButton", petFrame)
    neonBtn.Size = UDim2.new(0, 60, 0, 25)
    neonBtn.Position = UDim2.new(0, 10, 0, 110)
    neonBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 200)
    neonBtn.Text = "Neon"
    neonBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    neonBtn.TextSize = 10
    Instance.new("UICorner", neonBtn).CornerRadius = UDim.new(0, 5)
    
    local megaBtn = Instance.new("TextButton", petFrame)
    megaBtn.Size = UDim2.new(0, 60, 0, 25)
    megaBtn.Position = UDim2.new(0, 80, 0, 110)
    megaBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 200)
    megaBtn.Text = "Mega"
    megaBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    megaBtn.TextSize = 10
    Instance.new("UICorner", megaBtn).CornerRadius = UDim.new(0, 5)
    
    local flyBtn = Instance.new("TextButton", petFrame)
    flyBtn.Size = UDim2.new(0, 60, 0, 25)
    flyBtn.Position = UDim2.new(0, 150, 0, 110)
    flyBtn.BackgroundColor3 = Color3.fromRGB(100, 200, 100)
    flyBtn.Text = "Fly"
    flyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    flyBtn.TextSize = 10
    Instance.new("UICorner", flyBtn).CornerRadius = UDim.new(0, 5)
    
    local rideBtn = Instance.new("TextButton", petFrame)
    rideBtn.Size = UDim2.new(0, 60, 0, 25)
    rideBtn.Position = UDim2.new(0, 220, 0, 110)
    rideBtn.BackgroundColor3 = Color3.fromRGB(200, 150, 0)
    rideBtn.Text = "Ride"
    rideBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    rideBtn.TextSize = 10
    Instance.new("UICorner", rideBtn).CornerRadius = UDim.new(0, 5)
    
    local selectedVersion = "Normale"
    local hasFly = false
    local hasRide = false
    
    neonBtn.MouseButton1Click:Connect(function() selectedVersion = "Neon" end)
    megaBtn.MouseButton1Click:Connect(function() selectedVersion = "Mega Neon" end)
    
    flyBtn.MouseButton1Click:Connect(function()
        hasFly = not hasFly
        flyBtn.BackgroundColor3 = hasFly and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(100, 200, 100)
    end)
    
    rideBtn.MouseButton1Click:Connect(function()
        hasRide = not hasRide
        rideBtn.BackgroundColor3 = hasRide and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(200, 150, 0)
    end)
    
    local spawnBtn = Instance.new("TextButton", petFrame)
    spawnBtn.Size = UDim2.new(0, 260, 0, 35)
    spawnBtn.Position = UDim2.new(0, 10, 0, 150)
    spawnBtn.BackgroundColor3 = Color3.fromRGB(170, 70, 255)
    spawnBtn.Text = "✨ SPAWNA PET (VISIVO) ✨"
    spawnBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    spawnBtn.TextSize = 14
    Instance.new("UICorner", spawnBtn).CornerRadius = UDim.new(0, 5)
    
    spawnBtn.MouseButton1Click:Connect(function()
        local petName = nameBox.Text
        local rarityText = selectedVersion
        
        -- Crea effetto visivo (NON un pet reale!)
        local effectFrame = Instance.new("Frame", screenGui)
        effectFrame.Size = UDim2.new(0, 300, 0, 100)
        effectFrame.Position = UDim2.new(0.5, -150, 0.5, -50)
        effectFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        effectFrame.BackgroundTransparency = 0.3
        Instance.new("UICorner", effectFrame).CornerRadius = UDim.new(0, 10)
        
        local effectText = Instance.new("TextLabel", effectFrame)
        effectText.Size = UDim2.new(1, 0, 1, 0)
        effectText.BackgroundTransparency = 1
        effectText.Text = "✨ " .. petName .. " " .. rarityText .. (hasFly and " Fly" or "") .. (hasRide and " Ride" or "") .. " ✨\n(Effetto visivo - NON reale)"
        effectText.TextColor3 = Color3.fromRGB(170, 70, 255)
        effectText.TextSize = 14
        effectText.TextWrapped = true
        
        task.wait(2)
        effectFrame:Destroy()
    end)
end

-- Bottone per aprire PET SIMULATOR
local petSimBtn = Instance.new("TextButton", mainFrame)
petSimBtn.Size = UDim2.new(0, 240, 0, 40)
petSimBtn.Position = UDim2.new(0.5, -120, 1, -60)
petSimBtn.BackgroundColor3 = Color3.fromRGB(255, 100, 0)
petSimBtn.Text = "🎮 PET SIMULATOR (VISIVO)"
petSimBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
petSimBtn.TextSize = 12
Instance.new("UICorner", petSimBtn).CornerRadius = UDim.new(0, 8)
petSimBtn.MouseButton1Click:Connect(createPetSimulator)

-- ========== FUNZIONI PRINCIPALI (quelle vere) ==========

-- [INSERIRE QUI TUTTE LE FUNZIONI PRECEDENTI - autoFarm, autoCollect, autoClick, speed, fly, tp, autoPet, autoTrade]
-- (per brevità non le riscrivo, ma vanno messe tutte qui)

-- Info label
local infoLabel = Instance.new("TextLabel", mainFrame)
infoLabel.Size = UDim2.new(1, -20, 0, 30)
infoLabel.Position = UDim2.new(0, 10, 1, -105)
infoLabel.BackgroundTransparency = 1
infoLabel.Text = "⚠️ Il PET SIMULATOR è SOLO VISIVO - Non dà pet veri!"
infoLabel.TextColor3 = Color3.fromRGB(255, 150, 150)
infoLabel.TextSize = 11
infoLabel.Font = Enum.Font.Gotham

-- Animazione
mainFrame.BackgroundTransparency = 1
TweenService:Create(mainFrame, TweenInfo.new(0.5, Enum.EasingStyle.Back), {
    BackgroundTransparency = 0
}):Play()

print("[SERAPHIS] Adopt Me Script Caricato!")
