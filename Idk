-- Load Orion Library (Delta compatible)
local OrionLib = loadstring(game:HttpGet(("https://raw.githubusercontent.com/shlexware/Orion/main/source")))()

local Window = OrionLib:MakeWindow({
    Name = "Xiiro Hub",
    HidePremium = false,
    SaveConfig = false
})

local PlayerTab = Window:MakeTab({
    Name = "Player",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

-- Player refs
local player = game.Players.LocalPlayer

local function getChar()
    return player.Character or player.CharacterAdded:Wait()
end

-- Notification
OrionLib:MakeNotification({
    Name = "Xiiro's Script",
    Content = "Welcome To Xiiro's Script",
    Time = 5
})

-- Speed
PlayerTab:AddSlider({
    Name = "Speed",
    Min = 16,
    Max = 150,
    Default = 16,
    Callback = function(Value)
        local char = getChar()
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.WalkSpeed = Value
        end
    end
})

-- Jump
PlayerTab:AddSlider({
    Name = "Jump Power",
    Min = 50,
    Max = 150,
    Default = 50,
    Callback = function(Value)
        local char = getChar()
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.JumpPower = Value
        end
    end
})

-- Fly (more stable)
local flying = false
local bv

PlayerTab:AddToggle({
    Name = "Fly",
    Default = false,
    Callback = function(Value)
        flying = Value
        local char = getChar()
        local hrp = char:WaitForChild("HumanoidRootPart")

        if flying then
            bv = Instance.new("BodyVelocity")
            bv.MaxForce = Vector3.new(9e9,9e9,9e9)
            bv.Velocity = Vector3.new(0,0,0)
            bv.Parent = hrp

            game:GetService("RunService").RenderStepped:Connect(function()
                if flying and bv then
                    bv.Velocity = workspace.CurrentCamera.CFrame.LookVector * 60
                end
            end)
        else
            if bv then
                bv:Destroy()
                bv = nil
            end
        end
    end
})

-- Noclip (fixed for Delta)
local noclip = false

PlayerTab:AddToggle({
    Name = "Noclip",
    Default = false,
    Callback = function(Value)
        noclip = Value
    end
})

game:GetService("RunService").Stepped:Connect(function()
    if noclip then
        local char = getChar()
        for _, v in pairs(char:GetDescendants()) do
            if v:IsA("BasePart") then
                v.CanCollide = false
            end
        end
    end
end)

OrionLib:Init()
