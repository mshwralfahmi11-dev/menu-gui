-- Light GUI Menu (Fixed)

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local UIS = game:GetService("UserInputService")

-- GUI
local gui = Instance.new("ScreenGui", game.CoreGui)
local frame = Instance.new("Frame", gui)

frame.Size = UDim2.new(0, 260, 0, 220)
frame.Position = UDim2.new(0.1,0,0.3,0)
frame.BackgroundColor3 = Color3.fromRGB(255,255,255)
frame.Active = true
frame.Draggable = true

-- states
local esp = false
local speed = false
local invis = false
local dashCD = false
local infJump = false
local noclip = false

-- helper
local function createBtn(text, posX, posY)
    local b = Instance.new("TextButton", frame)
    b.Size = UDim2.new(0.5,0,0.16,0)
    b.Position = UDim2.new(posX,0,posY,0)
    b.Text = text
    b.TextColor3 = Color3.fromRGB(0,0,0)
    return b
end

-- buttons
local b1 = createBtn("ESP",0,0)
local b2 = createBtn("Speed",0.5,0)

local b3 = createBtn("Invisible",0,0.16)
local b4 = createBtn("Dash",0.5,0.16)

local b5 = createBtn("Inf Jump",0,0.32)
local b6 = createBtn("Jump Power",0.5,0.32)

local b7 = createBtn("NoClip",0,0.48)
local b8 = createBtn("Anti Lag",0.5,0.48)

-- ESP
local function applyESP()
    for _,p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            if not p.Character:FindFirstChild("Highlight") then
                local h = Instance.new("Highlight", p.Character)
                h.FillColor = Color3.fromRGB(255,0,0)
                h.FillTransparency = 0.5
            end
        end
    end
end

local function removeESP()
    for _,p in pairs(Players:GetPlayers()) do
        if p.Character then
            for _,v in pairs(p.Character:GetChildren()) do
                if v:IsA("Highlight") then
                    v:Destroy()
                end
            end
        end
    end
end

b1.MouseButton1Click:Connect(function()
    esp = not esp
    if esp then applyESP() else removeESP() end
end)

-- Speed
b2.MouseButton1Click:Connect(function()
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if not hum then return end
    speed = not speed
    hum.WalkSpeed = speed and 50 or 16
end)

-- Invisible
b3.MouseButton1Click:Connect(function()
    local char = LocalPlayer.Character
    if not char then return end
    invis = not invis
    for _,v in pairs(char:GetDescendants()) do
        if v:IsA("BasePart") then
            v.LocalTransparencyModifier = invis and 1 or 0
        end
    end
end)

-- Dash
b4.MouseButton1Click:Connect(function()
    if dashCD then return end
    dashCD = true

    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    local bv = Instance.new("BodyVelocity", hrp)
    bv.MaxForce = Vector3.new(1,1,1)*100000
    bv.Velocity = workspace.CurrentCamera.CFrame.LookVector * 120

    game:GetService("Debris"):AddItem(bv,0.2)

    task.wait(1)
    dashCD = false
end)

-- Infinite Jump
UIS.JumpRequest:Connect(function()
    if infJump then
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then
            hum:ChangeState
