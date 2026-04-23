-- SERAPHIS HUB LOADER - VERSIONE CORRETTA
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- CONFIGURAZIONE
local Config = {
    HubName = "Seraphis Hub",
    Subtitle = "Public Version",
    LogoLetter = "S",
    LoadTime = 3,
    
    -- >>> LINK CORRETTO DEL TUO SCRIPT <<<
    ScriptToLoad = "https://raw.githubusercontent.com/Goulilvero/my-scripts/refs/heads/main/aura.lua",
    
    Messages = {
        "Connecting...",
        "Authenticating...", 
        "Loading assets...",
        "Ready!"
    },
    Tips = {
        "Welcome to Seraphis Hub!",
        "Enjoy your experience!"
    },
    
    Theme = {
        Primary = Color3.fromRGB(170, 70, 255),
        Background = Color3.fromRGB(20, 20, 30),
        Text = Color3.fromRGB(255, 255, 255)
    }
}

-- CREAZIONE UI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SeraphisHubLoader"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local container = Instance.new("Frame")
container.Size = UDim2.new(0, 400, 0, 250)
container.Position = UDim2.new(0.5, -200, 0.5, -125)
container.BackgroundColor3 = Config.Theme.Background
container.BackgroundTransparency = 1
container.Parent = screenGui

Instance.new("UICorner", container).CornerRadius = UDim.new(0, 15)

-- Logo
local logo = Instance.new("Frame", container)
logo.Size = UDim2.new(0, 60, 0, 60)
logo.Position = UDim2.new(0.5, -30, 0, 20)
logo.BackgroundColor3 = Config.Theme.Primary
Instance.new("UICorner", logo).CornerRadius = UDim.new(0, 15)

local logoText = Instance.new("TextLabel", logo)
logoText.Size = UDim2.new(1, 0, 1, 0)
logoText.BackgroundTransparency = 1
logoText.Text = Config.LogoLetter
logoText.TextColor3 = Color3.fromRGB(255, 255, 255)
logoText.TextSize = 32
logoText.Font = Enum.Font.GothamBold

-- Titolo
local title = Instance.new("TextLabel", container)
title.Size = UDim2.new(1, -40, 0, 30)
title.Position = UDim2.new(0, 20, 0, 95)
title.BackgroundTransparency = 1
title.Text = Config.HubName
title.TextColor3 = Config.Theme.Text
title.TextSize = 24
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Center

-- Sottotitolo
local subtitle = Instance.new("TextLabel", container)
subtitle.Size = UDim2.new(1, -40, 0, 18)
subtitle.Position = UDim2.new(0, 20, 0, 122)
subtitle.BackgroundTransparency = 1
subtitle.Text = Config.Subtitle
subtitle.TextColor3 = Color3.fromRGB(150, 150, 170)
subtitle.TextSize = 12
subtitle.Font = Enum.Font.Gotham
subtitle.TextXAlignment = Enum.TextXAlignment.Center

-- Barra di progresso
local progressBg = Instance.new("Frame", container)
progressBg.Size = UDim2.new(1, -60, 0, 8)
progressBg.Position = UDim2.new(0, 30, 0, 155)
progressBg.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
Instance.new("UICorner", progressBg).CornerRadius = UDim.new(1, 0)

local progressFill = Instance.new("Frame", progressBg)
progressFill.Size = UDim2.new(0, 0, 1, 0)
progressFill.BackgroundColor3 = Config.Theme.Primary
Instance.new("UICorner", progressFill).CornerRadius = UDim.new(1, 0)

-- Percentuale
local percentText = Instance.new("TextLabel", container)
percentText.Size = UDim2.new(1, 0, 0, 25)
percentText.Position = UDim2.new(0, 0, 0, 175)
percentText.BackgroundTransparency = 1
percentText.Text = "0%"
percentText.TextColor3 = Config.Theme.Primary
percentText.TextSize = 18
percentText.Font = Enum.Font.GothamBold

-- Status text
local statusText = Instance.new("TextLabel", container)
statusText.Size = UDim2.new(1, -40, 0, 20)
statusText.Position = UDim2.new(0, 20, 0, 210)
statusText.BackgroundTransparency = 1
statusText.Text = "Initializing..."
statusText.TextColor3 = Color3.fromRGB(150, 150, 170)
statusText.TextSize = 12
statusText.Font = Enum.Font.Gotham

-- ANIMAZIONE INTRO
container.BackgroundTransparency = 0
TweenService:Create(container, TweenInfo.new(0.5, Enum.EasingStyle.Back), {
    BackgroundTransparency = 0
}):Play()

-- FUNZIONE PROGRESSO
local currentPercent = 0
local function updateProgress(target, duration)
    local start = currentPercent
    local steps = duration * 60
    local increment = (target - start) / steps
    local step = 0
    local conn
    conn = game:GetService("RunService").Heartbeat:Connect(function()
        step = step + 1
        if step >= steps then
            currentPercent = target
            percentText.Text = math.floor(target) .. "%"
            progressFill.Size = UDim2.new(target / 100, 0, 1, 0)
            conn:Disconnect()
        else
            currentPercent = currentPercent + increment
            if currentPercent <= target then
                percentText.Text = math.floor(currentPercent) .. "%"
                progressFill.Size = UDim2.new(currentPercent / 100, 0, 1, 0)
            end
        end
    end)
end

local function updateStatus(msg)
    statusText.Text = msg
end

-- MAIN EXECUTION
task.spawn(function()
    local stepDuration = Config.LoadTime / #Config.Messages
    
    for i, msg in ipairs(Config.Messages) do
        updateStatus(msg)
        updateProgress((i / #Config.Messages) * 100, stepDuration)
        task.wait(stepDuration)
    end
    
    updateStatus("Loading script...")
    updateProgress(100, 0.5)
    task.wait(0.5)
    
    -- CARICA LO SCRIPT DAL TUO LINK
    local success, err = pcall(function()
        local scriptContent = game:HttpGet(Config.ScriptToLoad)
        local func = loadstring(scriptContent)
        if func then
            func()
        else
            error("Failed to compile script")
        end
    end)
    
    if success then
        updateStatus("Success! Launching...")
        task.wait(0.5)
        screenGui:Destroy()
    else
        updateStatus("Error: " .. tostring(err))
        statusText.TextColor3 = Color3.fromRGB(255, 80, 80)
        print("[ERROR]", err)
    end
end)
