-- SERAPHIS AURA - SCRIPT COMPLETO FUNZIONANTE
print("=== SERAPHIS AURA CARICATO ===")

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Crea la GUI principale
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SeraphisAura"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

-- Frame principale
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 450, 0, 350)
mainFrame.Position = UDim2.new(0.5, -225, 0.5, -175)
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
mainFrame.BackgroundTransparency = 0
mainFrame.BorderSizePixel = 0
mainFrame.Parent = screenGui
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 12)

-- Stroke (bordo)
local stroke = Instance.new("UIStroke", mainFrame)
stroke.Color = Color3.fromRGB(170, 70, 255)
stroke.Thickness = 2
stroke.Transparency = 0.3

-- Header
local header = Instance.new("Frame", mainFrame)
header.Size = UDim2.new(1, 0, 0, 50)
header.BackgroundColor3 = Color3.fromRGB(170, 70, 255)
header.BackgroundTransparency = 0
header.BorderSizePixel = 0
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel", header)
title.Size = UDim2.new(1, 0, 1, 0)
title.BackgroundTransparency = 1
title.Text = "✨ SERAPHIS AURA ✨"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextSize = 22
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Center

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

-- Contenuto
local content = Instance.new("Frame", mainFrame)
content.Size = UDim2.new(1, -20, 1, -70)
content.Position = UDim2.new(0, 10, 0, 60)
content.BackgroundTransparency = 1
content.Parent = mainFrame

-- Label benvenuto
local welcomeLabel = Instance.new("TextLabel", content)
welcomeLabel.Size = UDim2.new(1, 0, 0, 40)
welcomeLabel.Position = UDim2.new(0, 0, 0, 10)
welcomeLabel.BackgroundTransparency = 1
welcomeLabel.Text = "Benvenuto, " .. player.Name .. "!"
welcomeLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
welcomeLabel.TextSize = 18
welcomeLabel.Font = Enum.Font.GothamBold

-- Descrizione
local descLabel = Instance.new("TextLabel", content)
descLabel.Size = UDim2.new(1, 0, 0, 60)
descLabel.Position = UDim2.new(0, 0, 0, 60)
descLabel.BackgroundTransparency = 1
descLabel.Text = "Script caricato con successo!\nUsa questo pannello per gestire le funzionalità."
descLabel.TextColor3 = Color3.fromRGB(180, 180, 200)
descLabel.TextSize = 14
descLabel.Font = Enum.Font.Gotham
descLabel.TextWrapped = true

-- Bottone esempio
local exampleBtn = Instance.new("TextButton", content)
exampleBtn.Size = UDim2.new(0, 150, 0, 40)
exampleBtn.Position = UDim2.new(0.5, -75, 1, -50)
exampleBtn.BackgroundColor3 = Color3.fromRGB(170, 70, 255)
exampleBtn.Text = "🎮 APRI MENU"
exampleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
exampleBtn.TextSize = 14
exampleBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", exampleBtn).CornerRadius = UDim.new(0, 8)
exampleBtn.MouseButton1Click:Connect(function()
    print("[AURA] Bottone cliccato!")
    descLabel.Text = "Hai cliccato il bottone! Funziona tutto correttamente."
    task.wait(2)
    descLabel.Text = "Script caricato con successo!\nUsa questo pannello per gestire le funzionalità."
end)

-- Animazione di entrata
mainFrame.BackgroundTransparency = 1
mainFrame.Size = UDim2.new(0, 400, 0, 0)
TweenService = game:GetService("TweenService")
TweenService:Create(mainFrame, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Size = UDim2.new(0, 450, 0, 350),
    BackgroundTransparency = 0
}):Play()

print("[SERAPHIS AURA] Script avviato con successo!")
print("[SERAPHIS AURA] Giocatore: " .. player.Name)
