-- COLOQUE SEU USERID AQUI
local ADMIN_ID = 9169693047

if game.Players.LocalPlayer.UserId ~= ADMIN_ID then
    return
end

local player = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui", player.PlayerGui)
gui.Name = "LendarioAdmin"
gui.ResetOnSpawn = false

-------------------------
-- BOTÃO FLUTUANTE
-------------------------

local open = Instance.new("TextButton", gui)
open.Size = UDim2.new(0,65,0,65)
open.Position = UDim2.new(0,20,0,200)
open.Text = "ADMIN"
open.TextScaled = true
open.BackgroundColor3 = Color3.fromRGB(20,20,20)
open.TextColor3 = Color3.fromRGB(0,255,170)
open.Active = true
open.Draggable = true

Instance.new("UICorner", open)

-------------------------
-- MENU
-------------------------

local frame = Instance.new("Frame", gui)
frame.Size = UDim2.new(0,0,0,0)
frame.Position = UDim2.new(0.5,-125,0.5,-150)
frame.BackgroundColor3 = Color3.fromRGB(30,30,30)
frame.Visible = false

Instance.new("UICorner", frame)

local function animateOpen()
    frame.Visible = true
    frame:TweenSize(
        UDim2.new(0,250,0,300),
        Enum.EasingDirection.Out,
        Enum.EasingStyle.Back,
        0.25,
        true
    )
end

local function animateClose()
    frame:TweenSize(
        UDim2.new(0,0,0,0),
        Enum.EasingDirection.In,
        Enum.EasingStyle.Back,
        0.25,
        true
    )
    task.wait(0.25)
    frame.Visible = false
end

local opened = false

open.MouseButton1Click:Connect(function()
    opened = not opened
    if opened then
        animateOpen()
    else
        animateClose()
    end
end)

-------------------------
-- LAYOUT
-------------------------

local layout = Instance.new("UIListLayout", frame)
layout.Padding = UDim.new(0,10)
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.VerticalAlignment = Enum.VerticalAlignment.Center

-------------------------
-- BOTÃO PADRÃO
-------------------------

local function createButton(text)

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0,200,0,45)
    btn.BackgroundColor3 = Color3.fromRGB(45,45,45)
    btn.TextColor3 = Color3.new(1,1,1)
    btn.TextScaled = true
    btn.Text = text
    
    Instance.new("UICorner", btn)
    
    btn.Parent = frame
    
    return btn
end

------------------------------------------------
-- ESP
------------------------------------------------

local espOn = false
local highlights = {}

local espBtn = createButton("ESP OFF")

local function toggleESP()

    espOn = not espOn
    espBtn.Text = espOn and "ESP ON" or "ESP OFF"

    if espOn then
        
        for _,plr in pairs(game.Players:GetPlayers()) do
            
            if plr ~= player and plr.Character then
                
                local h = Instance.new("Highlight")
                h.FillColor = Color3.fromRGB(255,0,0)
                h.OutlineTransparency = 1
                h.Parent = plr.Character
                
                highlights[plr] = h
            end
        end
        
    else
        
        for _,h in pairs(highlights) do
            h:Destroy()
        end
        
        highlights = {}
    end
end

espBtn.MouseButton1Click:Connect(toggleESP)

------------------------------------------------
-- FLY
------------------------------------------------

local flying = false
local bv, bg

local flyBtn = createButton("FLY OFF")

local function toggleFly()

    local char = player.Character
    if not char then return end
    
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end

    flying = not flying
    flyBtn.Text = flying and "FLY ON" or "FLY OFF"

    if flying then
        
        bv = Instance.new("BodyVelocity")
        bv.MaxForce = Vector3.new(9e9,9e9,9e9)
        bv.Parent = root
        
        bg = Instance.new("BodyGyro")
        bg.MaxTorque = Vector3.new(9e9,9e9,9e9)
        bg.CFrame = root.CFrame
        bg.Parent = root
        
        game:GetService("RunService").RenderStepped:Connect(function()
            if flying then
                bv.Velocity = workspace.CurrentCamera.CFrame.LookVector * 80
                bg.CFrame = workspace.CurrentCamera.CFrame
            end
        end)
        
    else
        
        if bv then bv:Destroy() end
        if bg then bg:Destroy() end
        
    end
end

flyBtn.MouseButton1Click:Connect(toggleFly)

------------------------------------------------
-- SPEED
------------------------------------------------

local speedOn = false
local speedBtn = createButton("SPEED OFF")

local function toggleSpeed()

    local humanoid = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end

    speedOn = not speedOn
    speedBtn.Text = speedOn and "SPEED ON" or "SPEED OFF"

    humanoid.WalkSpeed = speedOn and 40 or 16
end

speedBtn.MouseButton1Click:Connect(toggleSpeed)
