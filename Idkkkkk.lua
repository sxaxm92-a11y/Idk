--// Load WindUI
local WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/WindUI/main/source.lua"))()

--// Create Window
local Window = WindUI:CreateWindow({
    Title = "Universal Hub",
    Theme = "Dark",
    Size = UDim2.fromOffset(500, 350)
})

--// Player
local player = game.Players.LocalPlayer
local char = player.Character or player.CharacterAdded:Wait()
local humanoid = char:WaitForChild("Humanoid")

--// TAB
local Tab = Window:CreateTab("Main")

--------------------------------------------------
-- SPEED
Tab:CreateSlider({
    Name = "Speed",
    Min = 16,
    Max = 200,
    Default = 16,
    Callback = function(value)
        humanoid.WalkSpeed = value
    end
})

--------------------------------------------------
-- JUMP
Tab:CreateSlider({
    Name = "Jump Power",
    Min = 50,
    Max = 200,
    Default = 50,
    Callback = function(value)
        humanoid.JumpPower = value
    end
})

--------------------------------------------------
-- NOCLIP
local noclip = false
Tab:CreateToggle({
    Name = "Noclip",
    Callback = function(state)
        noclip = state
    end
})

game:GetService("RunService").Stepped:Connect(function()
    if noclip and char then
        for _, part in pairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

--------------------------------------------------
-- FLY
local flying = false
local speed = 50

Tab:CreateToggle({
    Name = "Fly",
    Callback = function(state)
        flying = state
        if flying then
            local bv = Instance.new("BodyVelocity")
            bv.MaxForce = Vector3.new(1,1,1) * 1e5
            bv.Parent = char:WaitForChild("HumanoidRootPart")

            local bg = Instance.new("BodyGyro")
            bg.MaxTorque = Vector3.new(1,1,1) * 1e5
            bg.Parent = char:WaitForChild("HumanoidRootPart")

            game:GetService("RunService").RenderStepped:Connect(function()
                if not flying then return end
                bv.Velocity = workspace.CurrentCamera.CFrame.LookVector * speed
                bg.CFrame = workspace.CurrentCamera.CFrame
            end)
        else
            for _, v in pairs(char.HumanoidRootPart:GetChildren()) do
                if v:IsA("BodyVelocity") or v:IsA("BodyGyro") then
                    v:Destroy()
                end
            end
        end
    end
})

--------------------------------------------------
-- ESP
local espEnabled = false

Tab:CreateToggle({
    Name = "ESP",
    Callback = function(state)
        espEnabled = state

        for _, plr in pairs(game.Players:GetPlayers()) do
            if plr ~= player and plr.Character then
                if state then
                    if not plr.Character:FindFirstChild("Highlight") then
                        local hl = Instance.new("Highlight")
                        hl.FillColor = Color3.fromRGB(255, 0, 0)
                        hl.Parent = plr.Character
                    end
                else
                    if plr.Character:FindFirstChild("Highlight") then
                        plr.Character.Highlight:Destroy()
                    end
                end
            end
        end
    end
})

game.Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function(char)
        if espEnabled then
            local hl = Instance.new("Highlight")
            hl.FillColor = Color3.fromRGB(255, 0, 0)
            hl.Parent = char
        end
    end)
end)

--------------------------------------------------
WindUI:Notify({
    Title = "Loaded",
    Content = "Script loaded successfully!",
    Duration = 5
})
