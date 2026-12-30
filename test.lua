local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")

local plr = Players.LocalPlayer
local pg = plr:WaitForChild("PlayerGui")

local g = Instance.new("ScreenGui")
g.Name = "PerfOverlay"
g.ResetOnSpawn = false
g.IgnoreGuiInset = true
g.DisplayOrder = 999
g.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

if gethui then
    pcall(function() g.Parent = gethui() end)
elseif syn and syn.protect_gui then
    pcall(syn.protect_gui, g)
    g.Parent = pg
else
    g.Parent = pg
end

local box = Instance.new("Frame")
box.AnchorPoint = Vector2.new(1, 0)
box.Size = UDim2.new(0, 152, 0, 40)
box.Position = UDim2.new(1, -12, 0, 12)
box.BackgroundColor3 = Color3.fromRGB(20, 14, 26)
box.BackgroundTransparency = 0.15
box.BorderSizePixel = 0
box.Parent = g

local cr = Instance.new("UICorner")
cr.CornerRadius = UDim.new(0, 10)
cr.Parent = box

local sk = Instance.new("UIStroke")
sk.Color = Color3.fromRGB(155, 89, 182)
sk.Thickness = 1.4
sk.Transparency = 0.25
sk.Parent = box

local tx = Instance.new("TextLabel")
tx.Size = UDim2.new(1, 0, 1, 0)
tx.BackgroundTransparency = 1
tx.Font = Enum.Font.Code
tx.TextSize = 20
tx.TextColor3 = Color3.fromRGB(190, 130, 255)
tx.Text = "FPS --"
tx.Parent = box

local n, t = 0, 0
RunService.RenderStepped:Connect(function(dt)
    n += 1
    t += dt
    if t >= 1 then
        local f = math.floor(n / t)
        tx.Text = "FPS " .. f
        if f >= 60 then
            tx.TextColor3 = Color3.fromRGB(190, 130, 255)
        elseif f >= 30 then
            tx.TextColor3 = Color3.fromRGB(230, 150, 220)
        else
            tx.TextColor3 = Color3.fromRGB(255, 100, 140)
        end
        n, t = 0, 0
    end
end)

pcall(function()
    if setfpscap then setfpscap(9999) end
end)

pcall(function()
    local us = game:GetService("UserSettings")
    if us and us.GameSettings then
        us.GameSettings.SavedQualityLevel = Enum.SavedQualitySetting.Automatic
    end
end)

for _, e in ipairs(Lighting:GetDescendants()) do
    if e:IsA("BloomEffect") or e:IsA("BlurEffect")
    or e:IsA("SunRaysEffect") or e:IsA("DepthOfFieldEffect") then
        pcall(function() e.Enabled = false end)
    end
end

pcall(function()
    Lighting.ShadowSoftness = 0
    Lighting.EnvironmentDiffuseScale = 0
    Lighting.EnvironmentSpecularScale = 0
end)

pcall(function()
    for _, d in ipairs(workspace:GetDescendants()) do
        if d:IsA("ParticleEmitter") and d.Rate and d.Rate <= 3 then
            d.Enabled = false
        elseif d:IsA("Beam") or d:IsA("Trail") then
            d.Enabled = false
        end
    end
end)
