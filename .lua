local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local MarketplaceService = game:GetService("MarketplaceService")
local localPlayer = Players.LocalPlayer
local camera = workspace.CurrentCamera

-- エクスプローラーの制限対策（CoreGuiがダメならPlayerGuiを使う安全設計）
local targetParent = localPlayer:WaitForChild("PlayerGui")
pcall(function()
    if gethui then
        targetParent = gethui()
    elseif game:GetService("CoreGui") then
        targetParent = game:GetService("CoreGui")
    end
end)

-- 過去のGUIが残っていれば消去
pcall(function()
    if targetParent:FindFirstChild("IROIROHUBAITEST") then
        targetParent.IROIROHUBAITEST:Destroy()
    end
    if localPlayer.PlayerGui:FindFirstChild("IROIROHUBAITEST") then
        localPlayer.PlayerGui.IROIROHUBAITEST:Destroy()
    end
end)

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "IROIROHUBAITEST"
ScreenGui.ResetOnSpawn = false

local success, err = pcall(function()
    ScreenGui.Parent = targetParent
end)
if not success then
    ScreenGui.Parent = localPlayer.PlayerGui
end

---------------------------------------------------------
-- メインハブ画面（即表示）
---------------------------------------------------------
local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
MainFrame.Position = UDim2.new(0.5, -170, 0.5, -160)
MainFrame.Size = UDim2.new(0, 340, 0, 320)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = true

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(130, 80, 255)
MainStroke.Thickness = 2
MainStroke.Parent = MainFrame

local TitleContainer = Instance.new("Frame")
TitleContainer.Parent = MainFrame
TitleContainer.BackgroundTransparency = 1
TitleContainer.Position = UDim2.new(0, 15, 0, 10)
TitleContainer.Size = UDim2.new(0, 260, 0, 32)

local TitleLayout = Instance.new("UIListLayout")
TitleLayout.Parent = TitleContainer
TitleLayout.FillDirection = Enum.FillDirection.Horizontal
TitleLayout.VerticalAlignment = Enum.VerticalAlignment.Center
TitleLayout.SortOrder = Enum.SortOrder.LayoutOrder
TitleLayout.Padding = UDim.new(0, 4)

local TitlePart1 = Instance.new("TextLabel")
TitlePart1.Parent = TitleContainer
TitlePart1.BackgroundTransparency = 1
TitlePart1.Size = UDim2.new(0, 135, 0, 30)
TitlePart1.Font = Enum.Font.GothamBold
TitlePart1.Text = "⚡ AITEST2"
TitlePart1.TextColor3 = Color3.fromRGB(100, 220, 255)
TitlePart1.TextSize = 14
TitlePart1.TextXAlignment = Enum.TextXAlignment.Left
TitlePart1.LayoutOrder = 1

local TitlePart2 = Instance.new("TextLabel")
TitlePart2.Parent = TitleContainer
TitlePart2.BackgroundTransparency = 1
TitlePart2.Size = UDim2.new(0, 100, 0, 30)
TitlePart2.Font = Enum.Font.GothamBold
TitlePart2.Text = "HUB"
TitlePart2.TextColor3 = Color3.fromRGB(0, 120, 255)
TitlePart2.TextSize = 20
TitlePart2.TextXAlignment = Enum.TextXAlignment.Left
TitlePart2.LayoutOrder = 2

local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = MainFrame
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
CloseBtn.Position = UDim2.new(1, -35, 0, 14)
CloseBtn.Size = UDim2.new(0, 22, 0, 22)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Text = "×"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 12

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseBtn

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

local TabFrame = Instance.new("Frame")
TabFrame.Parent = MainFrame
TabFrame.BackgroundTransparency = 1
TabFrame.Position = UDim2.new(0, 10, 0, 48)
TabFrame.Size = UDim2.new(1, -20, 0, 32)

local Tab1Btn = Instance.new("TextButton")
Tab1Btn.Parent = TabFrame
Tab1Btn.BackgroundColor3 = Color3.fromRGB(130, 80, 255)
Tab1Btn.Size = UDim2.new(0.23, 0, 1, 0)
Tab1Btn.Font = Enum.Font.GothamBold
Tab1Btn.Text = "メ1"
Tab1Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
Tab1Btn.TextSize = 11
local t1c = Instance.new("UICorner") t1c.CornerRadius = UDim.new(0, 6) t1c.Parent = Tab1Btn

local Tab2Btn = Instance.new("TextButton")
Tab2Btn.Parent = TabFrame
Tab2Btn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
Tab2Btn.Position = UDim2.new(0.25, 0, 0, 0)
Tab2Btn.Size = UDim2.new(0.23, 0, 1, 0)
Tab2Btn.Font = Enum.Font.GothamBold
Tab2Btn.Text = "メ2"
Tab2Btn.TextColor3 = Color3.fromRGB(180, 180, 200)
Tab2Btn.TextSize = 11
local t2c = Instance.new("UICorner") t2c.CornerRadius = UDim.new(0, 6) t2c.Parent = Tab2Btn

local Tab3Btn = Instance.new("TextButton")
Tab3Btn.Parent = TabFrame
Tab3Btn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
Tab3Btn.Position = UDim2.new(0.50, 0, 0, 0)
Tab3Btn.Size = UDim2.new(0.23, 0, 1, 0)
Tab3Btn.Font = Enum.Font.GothamBold
Tab3Btn.Text = "メ3"
Tab3Btn.TextColor3 = Color3.fromRGB(180, 180, 200)
Tab3Btn.TextSize = 11
local t3c = 
