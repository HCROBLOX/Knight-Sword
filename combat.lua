--// HC NEON HUB FULL

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local VIM = game:GetService("VirtualInputManager")
local TeleportService = game:GetService("TeleportService")
local Lighting = game:GetService("Lighting")

local LP = Players.LocalPlayer

pcall(function()
    game.CoreGui.HC_NEON_HUB:Destroy()
end)

--// SETTINGS
getgenv().AutoSwing = false
getgenv().FastSwing = false
getgenv().AutoSkill = false
getgenv().AntiAFK = false
getgenv().ESP = false

--// GUI
local Gui = Instance.new("ScreenGui")
Gui.Name = "Night Sword"
Gui.Parent = game.CoreGui
Gui.ResetOnSpawn = false

--// MINI LOGO
local Logo = Instance.new("TextButton")
Logo.Parent = Gui
Logo.Size = UDim2.new(0,60,0,60)
Logo.Position = UDim2.new(0.03,0,0.35,0)
Logo.BackgroundColor3 = Color3.fromRGB(10,10,10)
Logo.Text = "⚔"
Logo.TextScaled = true
Logo.TextColor3 = Color3.fromRGB(0,170,255)
Logo.Font = Enum.Font.GothamBold
Logo.BorderSizePixel = 0
Logo.Active = true
Logo.Draggable = true

Instance.new("UICorner",Logo).CornerRadius = UDim.new(1,0)

local LogoStroke = Instance.new("UIStroke",Logo)
LogoStroke.Color = Color3.fromRGB(0,170,255)
LogoStroke.Thickness = 3

--// MAIN
local Main = Instance.new("Frame")
Main.Parent = Gui
Main.Size = UDim2.new(0,330,0,420)
Main.Position = UDim2.new(0.08,0,0.18,0)
Main.BackgroundColor3 = Color3.fromRGB(10,10,10)
Main.BorderSizePixel = 0

Instance.new("UICorner",Main).CornerRadius = UDim.new(0,16)

local MainStroke = Instance.new("UIStroke",Main)
MainStroke.Color = Color3.fromRGB(0,170,255)
MainStroke.Thickness = 2

--// TITLE
local Title = Instance.new("TextLabel")
Title.Parent = Main
Title.Size = UDim2.new(1,0,0,45)
Title.BackgroundTransparency = 1
Title.Text = "⚔ Night Sword"
Title.TextScaled = true
Title.Font = Enum.Font.GothamBold
Title.TextColor3 = Color3.fromRGB(0,170,255)

--// CLOSE
local Close = Instance.new("TextButton")
Close.Parent = Main
Close.Size = UDim2.new(0,35,0,35)
Close.Position = UDim2.new(1,-42,0,6)
Close.BackgroundColor3 = Color3.fromRGB(20,20,20)
Close.Text = "X"
Close.TextScaled = true
Close.TextColor3 = Color3.fromRGB(255,255,255)
Close.Font = Enum.Font.GothamBold
Close.BorderSizePixel = 0

Instance.new("UICorner",Close).CornerRadius = UDim.new(1,0)

Close.MouseButton1Click:Connect(function()
    Main.Visible = false
end)

Logo.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

--// SCROLL
local Scroll = Instance.new("ScrollingFrame")
Scroll.Parent = Main
Scroll.Position = UDim2.new(0,10,0,55)
Scroll.Size = UDim2.new(1,-20,1,-65)
Scroll.CanvasSize = UDim2.new(0,0,0,900)
Scroll.ScrollBarThickness = 3
Scroll.BackgroundTransparency = 1
Scroll.BorderSizePixel = 0

local Layout = Instance.new("UIListLayout",Scroll)
Layout.Padding = UDim.new(0,8)

--// BUTTON FUNCTION
local function CreateToggle(text,callback)

    local Btn = Instance.new("TextButton")
    Btn.Parent = Scroll
    Btn.Size = UDim2.new(1,0,0,45)
    Btn.BackgroundColor3 = Color3.fromRGB(15,15,15)
    Btn.TextColor3 = Color3.fromRGB(0,170,255)
    Btn.TextScaled = true
    Btn.Font = Enum.Font.GothamBold
    Btn.Text = text.." : OFF"
    Btn.BorderSizePixel = 0

    Instance.new("UICorner",Btn).CornerRadius = UDim.new(0,12)

    local Stroke = Instance.new("UIStroke",Btn)
    Stroke.Color = Color3.fromRGB(0,170,255)

    local State = false

    Btn.MouseButton1Click:Connect(function()

        State = not State

        if State then
            Btn.Text = text.." : ON"
            Btn.BackgroundColor3 = Color3.fromRGB(0,120,255)
        else
            Btn.Text = text.." : OFF"
            Btn.BackgroundColor3 = Color3.fromRGB(15,15,15)
        end

        callback(State)

    end)
end

--// SPEED BOX
local SpeedBox = Instance.new("TextBox")
SpeedBox.Parent = Scroll
SpeedBox.Size = UDim2.new(1,0,0,45)
SpeedBox.PlaceholderText = "WalkSpeed (0-500)"
SpeedBox.Text = ""
SpeedBox.TextScaled = true
SpeedBox.BackgroundColor3 = Color3.fromRGB(15,15,15)
SpeedBox.TextColor3 = Color3.fromRGB(0,170,255)
SpeedBox.Font = Enum.Font.GothamBold
SpeedBox.BorderSizePixel = 0

Instance.new("UICorner",SpeedBox).CornerRadius = UDim.new(0,12)

SpeedBox.FocusLost:Connect(function()

    local num = tonumber(SpeedBox.Text)

    if num then
        pcall(function()
            LP.Character.Humanoid.WalkSpeed = num
        end)
    end

end)

--// JUMP BOX
local JumpBox = Instance.new("TextBox")
JumpBox.Parent = Scroll
JumpBox.Size = UDim2.new(1,0,0,45)
JumpBox.PlaceholderText = "JumpPower (0-500)"
JumpBox.Text = ""
JumpBox.TextScaled = true
JumpBox.BackgroundColor3 = Color3.fromRGB(15,15,15)
JumpBox.TextColor3 = Color3.fromRGB(0,170,255)
JumpBox.Font = Enum.Font.GothamBold
JumpBox.BorderSizePixel = 0

Instance.new("UICorner",JumpBox).CornerRadius = UDim.new(0,12)

JumpBox.FocusLost:Connect(function()

    local num = tonumber(JumpBox.Text)

    if num then
        pcall(function()
            LP.Character.Humanoid.JumpPower = num
        end)
    end

end)

--// AUTO SWING
CreateToggle("Auto Swing",function(v)

    getgenv().AutoSwing = v

    if v then
        task.spawn(function()

            while getgenv().AutoSwing do
                task.wait(0.1)

                pcall(function()

                    local Tool = LP.Character:FindFirstChildOfClass("Tool")

                    if Tool then

                        for _,plr in pairs(Players:GetPlayers()) do

                            if plr ~= LP and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then

                                local dist = (LP.Character.HumanoidRootPart.Position - plr.Character.HumanoidRootPart.Position).Magnitude

                                if dist <= 10 then
                                    Tool:Activate()
                                end
                            end
                        end
                    end
                end)
            end
        end)
    end
end)

--// FAST SWING
CreateToggle("Super Fast Swing",function(v)

    getgenv().FastSwing = v

    if v then
        task.spawn(function()

            while getgenv().FastSwing do
                task.wait()

                pcall(function()

                    local Tool = LP.Character:FindFirstChildOfClass("Tool")

                    if Tool then
                        Tool:Activate()
                    end

                end)
            end
        end)
    end
end)

--// AUTO SKILL
CreateToggle("Auto Skill Q",function(v)

    getgenv().AutoSkill = v

    if v then
        task.spawn(function()

            while getgenv().AutoSkill do
                task.wait(1)

                pcall(function()

                    VIM:SendKeyEvent(true,"Q",false,game)
                    task.wait(0.1)
                    VIM:SendKeyEvent(false,"Q",false,game)

                end)
            end
        end)
    end
end)

--// ANTI AFK
CreateToggle("Anti AFK",function(v)

    getgenv().AntiAFK = v

    if v then

        local vu = game:GetService("VirtualUser")

        LP.Idled:Connect(function()

            if getgenv().AntiAFK then

                vu:Button2Down(Vector2.new(0,0),workspace.CurrentCamera.CFrame)
                task.wait(1)
                vu:Button2Up(Vector2.new(0,0),workspace.CurrentCamera.CFrame)

            end
        end)
    end
end)

--// ESP
CreateToggle("ESP Player",function(v)

    getgenv().ESP = v

    if v then

        for _,plr in pairs(Players:GetPlayers()) do

            if plr ~= LP and plr.Character then

                local h = Instance.new("Highlight")
                h.FillColor = Color3.fromRGB(0,170,255)
                h.OutlineColor = Color3.new(1,1,1)
                h.Parent = plr.Character

            end
        end
    else

        for _,plr in pairs(Players:GetPlayers()) do

            if plr.Character then

                local h = plr.Character:FindFirstChildOfClass("Highlight")

                if h then
                    h:Destroy()
                end
            end
        end
    end
end)

--// FPS BOOST
CreateToggle("FPS Boost",function(v)

    if v then

        Lighting.GlobalShadows = false
        Lighting.FogEnd = 999999
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01

        for _,obj in pairs(game:GetDescendants()) do

            if obj:IsA("BasePart") then
                obj.Material = Enum.Material.Plastic
                obj.Reflectance = 0
            end

        end
    end
end)

--// REJOIN
local Rejoin = Instance.new("TextButton")
Rejoin.Parent = Scroll
Rejoin.Size = UDim2.new(1,0,0,45)
Rejoin.BackgroundColor3 = Color3.fromRGB(15,15,15)
Rejoin.Text = "Rejoin Server"
Rejoin.TextScaled = true
Rejoin.TextColor3 = Color3.fromRGB(0,170,255)
Rejoin.Font = Enum.Font.GothamBold
Rejoin.BorderSizePixel = 0

Instance.new("UICorner",Rejoin).CornerRadius = UDim.new(0,12)

local Stroke = Instance.new("UIStroke",Rejoin)
Stroke.Color = Color3.fromRGB(0,170,255)

Rejoin.MouseButton1Click:Connect(function()

    TeleportService:Teleport(game.PlaceId,LP)

end)

--// RANGE INDICATOR
local Range = Instance.new("Part")
Range.Shape = Enum.PartType.Ball
Range.Size = Vector3.new(20,20,20)
Range.Material = Enum.Material.ForceField
Range.Color = Color3.fromRGB(0,170,255)
Range.Transparency = 0.7
Range.CanCollide = false
Range.Anchored = false
Range.Parent = LP.Character

local Weld = Instance.new("WeldConstraint")
Weld.Part0 = LP.Character.HumanoidRootPart
Weld.Part1 = Range
Weld.Parent = Range

Range.CFrame = LP.Character.HumanoidRootPart.CFrame

print("Night Sword LOADED")