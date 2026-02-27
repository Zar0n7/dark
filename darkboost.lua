if _G.DarkBoostLoaded then return end
_G.DarkBoostLoaded = true

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer

local canBoost = true
local boostEnabled = true
local menuVisible = true

local DASH_POWER = 300
local MIN_POWER = 100
local MAX_POWER = 800

local DASH_DURATION = 0.12
local COOLDOWN_TIME = 1.53

local currentSlot = 1

local function applyPowerfulBoost()
    if not canBoost or not boostEnabled then return end

    local char = player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not (root and hum) then return end

    canBoost = false

    local dir = hum.MoveDirection
    if dir.Magnitude == 0 then
        dir = root.CFrame.LookVector
    end

    local att = Instance.new("Attachment", root)
    local lv = Instance.new("LinearVelocity")
    lv.MaxForce = 9999999
    lv.VectorVelocity = (dir * DASH_POWER) + Vector3.new(0, 10, 0)
    lv.Attachment0 = att
    lv.Parent = root

    task.wait(DASH_DURATION)
    lv:Destroy()
    att:Destroy()

    task.wait(COOLDOWN_TIME - DASH_DURATION)
    canBoost = true
end

UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.One then currentSlot = 1
    elseif input.KeyCode == Enum.KeyCode.Two then currentSlot = 2
    elseif input.KeyCode == Enum.KeyCode.Three then currentSlot = 3
    elseif input.KeyCode == Enum.KeyCode.Four then currentSlot = 4
    elseif input.KeyCode == Enum.KeyCode.Five then currentSlot = 5
    end
end)

UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        local char = player.Character
        local tool = char and char:FindFirstChildOfClass("Tool")
        if tool and (tool.Name == "Skull Guitar" or currentSlot == 4) then
            applyPowerfulBoost()
        end
    end
end)

local gui = Instance.new("ScreenGui")
gui.Name = "DarkBoostGui"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local devLabel = Instance.new("TextLabel", gui)
devLabel.AnchorPoint = Vector2.new(1, 0)
devLabel.Position = UDim2.fromScale(0.995, 0.005)
devLabel.Size = UDim2.fromScale(0.16, 0.02)
devLabel.BackgroundTransparency = 1
devLabel.Text = "dev-god of dark"
devLabel.TextColor3 = Color3.fromRGB(0, 0, 0) 
devLabel.Font = Enum.Font.GothamMedium
devLabel.TextScaled = true
devLabel.TextXAlignment = Enum.TextXAlignment.Right
devLabel.ZIndex = 9999

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.fromScale(0.25, 0.28)
frame.Position = UDim2.fromScale(0.37, 0.34)
frame.BackgroundColor3 = Color3.fromRGB(22,22,22)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
Instance.new("UICorner", frame).CornerRadius = UDim.new(0,12)

local logo = Instance.new("ImageLabel", frame)
logo.Size = UDim2.fromScale(0.18, 0.25)
logo.Position = UDim2.fromScale(0.02, 0.05)
logo.BackgroundTransparency = 1
logo.Image = "rbxassetid://139334389411930" -- ← ТВОЙ PNG
logo.ZIndex = 5

local function makeButton(text, y)
    local b = Instance.new("TextButton", frame)
    b.Size = UDim2.fromScale(0.9, 0.15)
    b.Position = UDim2.fromScale(0.05, y)
    b.Text = text
    b.BackgroundColor3 = Color3.fromRGB(40,40,40)
    b.TextColor3 = Color3.new(1,1,1)
    b.Font = Enum.Font.GothamBold
    b.TextScaled = true
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,10)
    return b
end

local title = Instance.new("TextLabel", frame)
title.Size = UDim2.fromScale(1, 0.17)
title.Position = UDim2.fromScale(0, 0)
title.Text = "Pidoraser Boost"
title.TextColor3 = Color3.fromRGB(180,80,255)
title.Font = Enum.Font.GothamBlack
title.TextScaled = true
title.BackgroundTransparency = 1


local toggle = makeButton("XUI: ON", 0.22)
toggle.MouseButton1Click:Connect(function()
    boostEnabled = not boostEnabled
    toggle.Text = "XUI: " .. (boostEnabled and "ON" or "OFF")
end)

local powerPlus = makeButton("Power +", 0.40)
powerPlus.MouseButton1Click:Connect(function()
    DASH_POWER = math.clamp(DASH_POWER + 50, MIN_POWER, MAX_POWER)
end)

local powerMinus = makeButton("Power -", 0.56)
powerMinus.MouseButton1Click:Connect(function()
    DASH_POWER = math.clamp(DASH_POWER - 50, MIN_POWER, MAX_POWER)
end)

local info = makeButton("", 0.72)
info.AutoButtonColor = false

task.spawn(function()
    while task.wait(0.15) do
        info.Text = "O4KO: "..currentSlot.." | XUIRANGE: "..DASH_POWER
    end
end)


UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.PageUp then
        menuVisible = not menuVisible
        frame.Visible = menuVisible
    end
end)

print("yougay?")
