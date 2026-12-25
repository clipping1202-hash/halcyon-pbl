local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local settings = {
    espBox = false, boxHue = 0.5,
    espName = false, nameHue = 0.55,
    espHealth = false, hpHue = 0.33,
    softAim = false, softHue = 0.55, fov = 250, smooth = 0.25,
    hitbox = false, hitboxSize = 3,
    bind = "Q", bindHeld = false
}

local espCache = {}

local function color(h) return Color3.fromHSV(math.clamp(h, 0, 1), 1, 1) end

local gui = Instance.new("ScreenGui", CoreGui)
gui.Name = "Halcyon"; gui.ResetOnSpawn = false; gui.IgnoreGuiInset = true

local win = Instance.new("Frame", gui)
win.Size = UDim2.new(0, 340, 0, 340)
win.Position = UDim2.new(0.5, -170, 0.5, -170)
win.BackgroundColor3 = Color3.fromRGB(12, 12, 15)
win.Active = true; win.Draggable = true; win.BorderSizePixel = 0
Instance.new("UICorner", win).CornerRadius = UDim.new(0, 4)
local stroke = Instance.new("UIStroke", win); stroke.Color = color(settings.boxHue); stroke.Thickness = 1

local title = Instance.new("TextLabel", win)
title.Size = UDim2.new(1, 0, 0, 26)
title.BackgroundColor3 = Color3.fromRGB(17, 17, 21); title.BorderSizePixel = 0
title.Text = "HALCYON // PBL"; title.TextColor3 = color(settings.boxHue)
title.Font = Enum.Font.GothamBold; title.TextSize = 12

local function addButton(text, y, callback)
    local b = Instance.new("TextButton", win)
    b.Size = UDim2.new(1, -16, 0, 22); b.Position = UDim2.new(0, 8, 0, y)
    b.BackgroundColor3 = Color3.fromRGB(22, 22, 26); b.BorderSizePixel = 0
    b.Text = text; b.TextColor3 = color(settings.boxHue); b.Font = Enum.Font.Gotham; b.TextSize = 11
    b.MouseButton1Click:Connect(callback)
    return b
end

local bBox = addButton("ESP Box: OFF", 32, function()
    settings.espBox = not settings.espBox
    bBox.Text = "ESP Box: " .. (settings.espBox and "ON" or "OFF")
end)

local bName = addButton("ESP Name: OFF", 60, function()
    settings.espName = not settings.espName
    bName.Text = "ESP Name: " .. (settings.espName and "ON" or "OFF")
end)

local bHP = addButton("ESP Health: OFF", 88, function()
    settings.espHealth = not settings.espHealth
    bHP.Text = "ESP Health: " .. (settings.espHealth and "ON" or "OFF")
end)

local bAim = addButton("Soft Aim: OFF", 116, function()
    settings.softAim = not settings.softAim
    bAim.Text = "Soft Aim: " .. (settings.softAim and "ON" or "OFF")
end)

local bBind = addButton("Bind: Q", 144, function()
    bBind.Text = "Press any key..."
    local conn
    conn = UserInputService.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Keyboard then
            settings.bind = input.KeyCode.Name
            bBind.Text = "Bind: " .. settings.bind
            conn:Disconnect()
        end
    end)
end)

local bHit = addButton("Hitbox: OFF", 172, function()
    settings.hitbox = not settings.hitbox
    bHit.Text = "Hitbox: " .. (settings.hitbox and "ON" or "OFF")
end)

UserInputService.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode.Name == settings.bind then
        settings.bindHeld = true
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode.Name == settings.bind then
        settings.bindHeld = false
    end
end)

RunService.RenderStepped:Connect(function()
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local char = player.Character
            local head = char:FindFirstChild("Head")
            local hrp = char:FindFirstChild("HumanoidRootPart")
            local hum = char:FindFirstChild("Humanoid")
            if head and hrp and hum and hum.Health > 0 then
                if not espCache[player] then
                    local box = Instance.new("Frame", gui)
                    box.BackgroundTransparency = 1; box.BorderSizePixel = 0; box.Visible = false; box.ZIndex = 2
                    Instance.new("UIStroke", box).Thickness = 1.5
                    local nm = Instance.new("TextLabel", gui)
                    nm.BackgroundTransparency = 1; nm.Visible = false; nm.Font = Enum.Font.GothamBold
                    nm.TextSize = 12; nm.TextStrokeTransparency = 0; nm.ZIndex = 3
                    local hp = Instance.new("Frame", gui)
                    hp.BackgroundColor3 = Color3.fromRGB(30, 30, 30); hp.BorderSizePixel = 0; hp.Visible = false; hp.ZIndex = 2
                    local hpf = Instance.new("Frame", hp)
                    hpf.BackgroundColor3 = Color3.fromRGB(0, 255, 100); hpf.BorderSizePixel = 0; hpf.Size = UDim2.new(1, 0, 1, 0)
                    espCache[player] = {box = box, nm = nm, hp = hp, hpf = hpf}
                end
                local d = espCache[player]
                local top, o1 = Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 1, 0))
                local bot, o2 = Camera:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3, 0))
                local vis = o1 and o2 and top.Z > 0 and bot.Z > 0
                local hh = math.abs(bot.Y - top.Y); local ww = hh * 0.55
                d.box.Visible = vis and settings.espBox
                d.nm.Visible = vis and settings.espName
                d.hp.Visible = vis and settings.espHealth
                if vis then
                    d.box.Position = UDim2.new(0, top.X - ww / 2, 0, top.Y)
                    d.box.Size = UDim2.new(0, ww, 0, hh)
                    d.nm.Text = player.Name; d.nm.TextColor3 = color(settings.nameHue)
                    d.nm.Position = UDim2.new(0, top.X - 60, 0, top.Y - 16); d.nm.Size = UDim2.new(0, 120, 0, 14)
                    d.hp.Position = UDim2.new(0, top.X - ww / 2 - 5, 0, top.Y); d.hp.Size = UDim2.new(0, 3, 0, hh)
                    local r = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
                    d.hpf.Size = UDim2.new(1, 0, r, 0); d.hpf.Position = UDim2.new(0, 0, 1 - r, 0)
                    d.hpf.BackgroundColor3 = color(settings.hpHue)
                end
                if settings.hitbox then
                    for _, pt in ipairs(char:GetChildren()) do
                        if pt:IsA("BasePart") then pt.Size = Vector3.new(settings.hitboxSize, settings.hitboxSize, settings.hitboxSize); pt.Transparency = 0.75 end
                    end
                end
            end
        end
    end

    if settings.softAim and settings.bindHeld then
        local myChar = LocalPlayer.Character
        local myHRP = myChar and myChar:FindFirstChild("HumanoidRootPart")
        if myHRP then
            local best, bd = nil, settings.fov
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character then
                    local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        local sp, on = Camera:WorldToViewportPoint(hrp.Position)
                        if on and sp.Z > 0 then
                            local dist = (Vector2.new(sp.X, sp.Y) - Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)).Magnitude
                            local d3 = (hrp.Position - myHRP.Position).Magnitude
                            if dist <= settings.fov and d3 < bd then best, bd = hrp, d3 end
                        end
                    end
                end
            end
            if best then
                local look = CFrame.lookAt(Camera.CFrame.Position, best.Position)
                Camera.CFrame = Camera.CFrame:Lerp(look, settings.smooth)
            end
        end
    end
end)

print("Halcyon PBL loaded")
