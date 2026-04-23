-- AURA SCRIPT - TEST FUNZIONANTE
print("===================================")
print("  SERAPHIS AURA SCRIPT CARICATO!")
print("===================================")

local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- Crea una GUI semplice per test
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AuraTest"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 300, 0, 200)
frame.Position = UDim2.new(0.5, -150, 0.5, -100)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
frame.BackgroundTransparency = 0.5
frame.Parent = screenGui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.new(1, 0, 0, 40)
title.Position = UDim2.new(0, 0, 0, 10)
title.BackgroundTransparency = 1
title.Text = "✨ SERAPHIS AURA ✨"
title.TextColor3 = Color3.fromRGB(170, 70, 255)
title.TextSize = 18
title.Font = Enum.Font.GothamBold

local text = Instance.new("TextLabel", frame)
text.Size = UDim2.new(1, -20, 0, 30)
text.Position = UDim2.new(0, 10, 0, 60)
text.BackgroundTransparency = 1
text.Text = "Script caricato con successo!"
text.TextColor3 = Color3.fromRGB(200, 200, 200)
text.TextSize = 14

local closeBtn = Instance.new("TextButton", frame)
closeBtn.Size = UDim2.new(0, 100, 0, 30)
closeBtn.Position = UDim2.new(0.5, -50, 1, -45)
closeBtn.BackgroundColor3 = Color3.fromRGB(170, 70, 255)
closeBtn.Text = "CHIUDI"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 5)
closeBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

print("[AURA] Script avviato correttamente!")
print("[AURA] Giocatore: " .. player.Name)
