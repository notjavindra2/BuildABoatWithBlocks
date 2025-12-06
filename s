local Version = "1.6.31"
local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/download/" .. Version .. "/main.lua"))()

local Window = WindUI:CreateWindow({Title="Treasure Farm", Size=UDim2.new(0,360,0,140), Theme="Dark"})
local Tab = Window:Tab({Title="Main", Icon="sailboat"})

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local autoFarm = false
local pos = Vector3.new(4460, 85, 48)

Tab:Toggle({
    Title = "Auto Farm Treasure",
    Default = false,
    Callback = function(v)
        autoFarm = v
        if not v then return end

        task.spawn(function()
            while autoFarm do
                local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
                local hrp = char:WaitForChild("HumanoidRootPart")
                hrp.CFrame = CFrame.new(pos + Vector3.new(0,6,0))
                task.wait(0.6)

                local prompt = workspace.Map:FindFirstChild("EndPartOfMap", true)
                    and workspace.Map.EndPartOfMap:FindFirstChild("Treasure Chest", true)
                    and workspace.Map.EndPartOfMap["Treasure Chest"]:FindFirstChild("Top", true)
                    and workspace.Map.EndPartOfMap["Treasure Chest"].Top:FindFirstChild("MainUnion", true)
                    and workspace.Map.EndPartOfMap["Treasure Chest"].Top.MainUnion:FindFirstChild("ProximityPrompt")

                if prompt then
                    fireproximityprompt(prompt)
                    task.wait(18)
                else
                    task.wait(2)
                end
            end
        end)
    end
})
