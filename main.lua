local VortexLib = loadstring(game:HttpGet("https://raw.githubusercontent.com/VortexWareOfficial/UI-Lib/main/source.lua"))()

local Window = VortexLib:CreateWindow({
    Name = "VortexWare ⚡ Sniper Duels",
    LoadingTitle = "VortexWare Premium",
    LoadingSubtitle = "Loading the best features...",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "VortexWareConfigs",
        FileName = "SniperDuelsConfig"
    },
    KeySystem = false
})

local Tab1 = Window:CreateTab("Combat", 13047297254)
local Tab2 = Window:CreateTab("Visuals", 13047297254)
local Tab3 = Window:CreateTab("Movement", 13047297254)
local Tab4 = Window:CreateTab("Misc", 13047297254)

-- Combat Tab
Tab1:AddLabel("Aimbot Settings")

Tab1:AddToggle("AimbotEnabled", {
    Text = "Enable Silent Aim",
    Default = false,
    Callback = function(Value)
        getgenv().SilentAimEnabled = Value
        if Value then
            VortexLib:Notify("Silent Aim Activated!", 3)
        end
    end
})

Tab1:AddSlider("HitChance", {
    Text = "Hit Chance %",
    Min = 0,
    Max = 100,
    Default = 98,
    Callback = function(Value)
        getgenv().HitChance = Value
    end
})

Tab1:AddDropdown("HitPart", {
    Text = "Target Part",
    Options = {"Head", "HumanoidRootPart", "UpperTorso"},
    Default = "Head",
    Callback = function(Value)
        getgenv().AimPart = Value
    end
})

Tab1:AddToggle("TriggerBot", {
    Text = "Trigger Bot (Auto Shoot)",
    Default = false,
    Callback = function(Value)
        getgenv().TriggerBot = Value
    end
})

-- Visuals Tab
Tab2:AddLabel("ESP Features")

Tab2:AddToggle("BoxESP", {
    Text = "Box ESP",
    Default = false,
    Callback = function(Value)
        getgenv().BoxESP = Value
    end
})

Tab2:AddToggle("Tracers", {
    Text = "Tracers (From Screen Bottom)",
    Default = false,
    Callback = function(Value)
        getgenv().TracersEnabled = Value
    end
})

Tab2:AddToggle("NameESP", {
    Text = "Name & Distance ESP",
    Default = false,
    Callback = function(Value)
        getgenv().NameESP = Value
    end
})

Tab2:AddColorpicker("ESPColor", {
    Text = "ESP Color",
    Default = Color3.fromRGB(255, 0, 100),
    Callback = function(Value)
        getgenv().ESPColor = Value
    end
})

-- Movement Tab
Tab3:AddSlider("WalkSpeed", {
    Text = "WalkSpeed",
    Min = 16,
    Max = 300,
    Default = 100,
    Callback = function(Value)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
    end
})

Tab3:AddSlider("JumpPower", {
    Text = "Jump Power",
    Min = 50,
    Max = 250,
    Default = 120,
    Callback = function(Value)
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = Value
    end
})

Tab3:AddToggle("FlyHack", {
    Text = "Fly (Press E to toggle)",
    Default = false,
    Callback = function(Value)
        getgenv().FlyEnabled = Value
        if Value then
            VortexLib:Notify("Fly Activated - Hold Space to fly!", 5)
        end
    end
})

-- Misc Tab
Tab4:AddButton("Rejoin Server", function()
    game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)
end)

Tab4:AddButton("Server Hop", function()
    VortexLib:Notify("Searching for new server...", 3)
    loadstring(game:HttpGet("https://raw.githubusercontent.com/VortexWareOfficial/ServerHop/main/hop.lua"))()
end)

Tab4:AddToggle("AutoRespawn", {
    Text = "Instant Respawn",
    Default = true
})

Tab4:AddLabel("Made with 💜 by VortexWare")
Tab4:AddLabel("Best Sniper Duels Script 2025")

-- Silent Aim + Triggerbot Loop (runs silently)
spawn(function()
    while wait(0.01) do
        if getgenv().SilentAimEnabled then
            local Closest = nil
            local ClosestDistance = math.huge
            local Camera = workspace.CurrentCamera

            for _, Player in pairs(game.Players:GetPlayers()) do
                if Player ~= game.Players.LocalPlayer and Player.Character and Player.Character:FindFirstChild("Head") then
                    local Distance = (Player.Character.Head.Position - Camera.CFrame.Position).Magnitude
                    if Distance < ClosestDistance then
                        Closest = Player
                        ClosestDistance = Distance
                    end
                end
            end

            if Closest and math.random(1, 100) <= (getgenv().HitChance or 98) then
                local Predict = Closest.Character[getgenv().AimPart or "Head"].Position + (Closest.Character[getgenv().AimPart or "Head"].Velocity * 0.12)
                local Args = {Predict, Closest.Character[getgenv().AimPart or "Head"]}
                game:GetService("ReplicatedStorage").Events.Hit:FireServer(unpack(Args))
            end
        end

        if getgenv().TriggerBot then
            if game.Players.LocalPlayer:GetMouse().Target and game.Players.LocalPlayer:GetMouse().Target.Parent:FindFirstChild("Humanoid") then
                game:GetService("ReplicatedStorage").Events.Shoot:FireServer()
            end
        end
    end
end)

VortexLib:Notify("VortexWare successfully loaded!", 6)