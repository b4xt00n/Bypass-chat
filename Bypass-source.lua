-- b4xt00n
local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local StarterGui = game:GetService("StarterGui")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local backgroundColor = Color3.fromRGB(40, 40, 40)
local accentColor = Color3.fromRGB(0, 102, 204)
local textColor = Color3.fromRGB(255, 255, 255)
local darkColor = Color3.fromRGB(20, 20, 20)

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ChatBypassUI"
ScreenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false

local mainPosition = UDim2.new(0.5, -160, 0.7, -60)
local buttonPosition = UDim2.new(0.5, -30, 0.8, -30)

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 320, 0, 120)
MainFrame.Position = mainPosition
MainFrame.BackgroundColor3 = backgroundColor
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Text = "Обход цензуры чата"
TitleLabel.Size = UDim2.new(1, 0, 0, 28)
TitleLabel.Position = UDim2.new(0, 0, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.TextColor3 = textColor
TitleLabel.Font = Enum.Font.GothamSemibold
TitleLabel.TextSize = 16
TitleLabel.Parent = MainFrame


local InputBox = Instance.new("TextBox")
InputBox.Size = UDim2.new(1, -20, 0, 40)
InputBox.Position = UDim2.new(0, 10, 0, 36)
InputBox.BackgroundColor3 = darkColor
InputBox.TextColor3 = textColor
InputBox.Font = Enum.Font.Gotham
InputBox.TextSize = 14
InputBox.PlaceholderText = "Введите ваше сообщение..."
InputBox.ClearTextOnFocus = false
InputBox.Parent = MainFrame

local InputCorner = Instance.new("UICorner")
InputCorner.CornerRadius = UDim.new(0, 8)
InputCorner.Parent = InputBox

local SendButton = Instance.new("TextButton")
SendButton.Size = UDim2.new(0, 100, 0, 28)
SendButton.Position = UDim2.new(1, -110, 1, -38)
SendButton.BackgroundColor3 = accentColor
SendButton.TextColor3 = textColor
SendButton.Font = Enum.Font.Gotham
SendButton.TextSize = 14
SendButton.Text = "Отправить"
SendButton.Parent = MainFrame

local SendCorner = Instance.new("UICorner")
SendCorner.CornerRadius = UDim.new(0, 8)
SendCorner.Parent = SendButton

local MinimizeButton = Instance.new("TextButton")
MinimizeButton.Size = UDim2.new(0, 28, 0, 28)
MinimizeButton.Position = UDim2.new(1, -34, 0, 4)
MinimizeButton.BackgroundColor3 = accentColor
MinimizeButton.TextColor3 = textColor
MinimizeButton.Font = Enum.Font.Gotham
MinimizeButton.TextSize = 16
MinimizeButton.Text = "-"
MinimizeButton.Parent = MainFrame
MinimizeButton.ZIndex = 2

local MinimizeCorner = Instance.new("UICorner")
MinimizeCorner.CornerRadius = UDim.new(0, 8)
MinimizeCorner.Parent = MinimizeButton

local AccessButton = Instance.new("TextButton")
AccessButton.Size = UDim2.new(0, 60, 0, 60)
AccessButton.Position = buttonPosition
AccessButton.BackgroundColor3 = backgroundColor
AccessButton.TextColor3 = textColor
AccessButton.Font = Enum.Font.GothamSemibold
AccessButton.TextSize = 32
AccessButton.Text = "C"
AccessButton.Visible = false
AccessButton.Parent = ScreenGui
AccessButton.ZIndex = 10
AccessButton.AutoButtonColor = true
AccessButton.BackgroundTransparency = 0
AccessButton.BorderSizePixel = 2
AccessButton.BorderColor3 = accentColor
AccessButton.AnchorPoint = Vector2.new(0.5, 0.5)
AccessButton.Name = "AccessButton"
AccessButton.TextWrapped = true

local AccessCorner = Instance.new("UICorner")
AccessCorner.CornerRadius = UDim.new(0.5, 0)
AccessCorner.Parent = AccessButton

local TweenTime = 0.3

local function minimizeUI()
    mainPosition = MainFrame.Position
    local tween = TweenService:Create(
        MainFrame,
        TweenInfo.new(TweenTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        {BackgroundTransparency = 1, Position = UDim2.new(mainPosition.X.Scale, mainPosition.X.Offset, mainPosition.Y.Scale, mainPosition.Y.Offset + 40)}
    )
    
    for _, child in MainFrame:GetChildren() do
        if child:IsA("GuiObject") and child ~= MinimizeButton then
            TweenService:Create(
                child,
                TweenInfo.new(TweenTime),
                {TextTransparency = 1, BackgroundTransparency = 1}
            ):Play()
        end
    end
    
    tween:Play()
    tween.Completed:Connect(function()
        MainFrame.Visible = false
        AccessButton.Visible = true
        AccessButton.Position = UDim2.new(mainPosition.X.Scale, mainPosition.X.Offset + 130, mainPosition.Y.Scale, mainPosition.Y.Offset + 30)
        buttonPosition = AccessButton.Position
        AccessButton.BackgroundTransparency = 0
        AccessButton.TextTransparency = 0
    end)
end

local function maximizeUI()
    MainFrame.Visible = true
    MainFrame.Position = mainPosition
    
    local tween = TweenService:Create(
        MainFrame,
        TweenInfo.new(TweenTime, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
        {BackgroundTransparency = 0, Position = mainPosition}
    )
    
    for _, child in MainFrame:GetChildren() do
        if child:IsA("GuiObject") then
            TweenService:Create(
                child,
                TweenInfo.new(TweenTime),
                {TextTransparency = 0, BackgroundTransparency = 0}
            ):Play()
        end
    end
    
    tween:Play()
    AccessButton.Visible = false
end

MinimizeButton.MouseButton1Click:Connect(minimizeUI)
AccessButton.MouseButton1Click:Connect(maximizeUI)

local dragging = false
local dragInput, dragStart, startPos

local function updateInput(input)
    local delta = input.Position - dragStart
    MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

MainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        updateInput(input)
    end
end)

local function replaceCyrillic(text)
    local replacements = {
        ["а"] = "a", ["б"] = "б", ["в"] = "v", ["г"] = "r", ["д"] = "d",
        ["е"] = "e", ["ё"] = "e", ["ж"] = "ж", ["з"] = "з", ["и"] = "u",
        ["й"] = "й", ["к"] = "k", ["л"] = "l", ["м"] = "m", ["н"] = "h",
        ["о"] = "o", ["п"] = "n", ["р"] = "p", ["с"] = "c", ["т"] = "t",
        ["у"] = "y", ["ф"] = "ф", ["х"] = "x", ["ц"] = "ц", ["ч"] = "ч",
        ["ш"] = "ш", ["щ"] = "щ", ["ъ"] = "ъ", ["ы"] = "ы", ["ь"] = "ь",
        ["э"] = "e", ["ю"] = "ю", ["я"] = "я",
        ["А"] = "A", ["Б"] = "Б", ["В"] = "B", ["Г"] = "Г", ["Д"] = "D",
        ["Е"] = "E", ["Ё"] = "E", ["Ж"] = "Ж", ["З"] = "З", ["И"] = "U",
        ["Й"] = "Й", ["К"] = "K", ["Л"] = "L", ["М"] = "M", ["Н"] = "H",
        ["О"] = "O", ["П"] = "П", ["Р"] = "P", ["С"] = "C", ["Т"] = "T",
        ["У"] = "Y", ["Ф"] = "Ф", ["Х"] = "X", ["Ц"] = "Ц", ["Ч"] = "Ч",
        ["Ш"] = "Ш", ["Щ"] = "Щ", ["Ъ"] = "Ъ", ["Ы"] = "Ы", ["Ь"] = "Ь",
        ["Э"] = "E", ["Ю"] = "Ю", ["Я"] = "Я"
    }
    
    for cyrillic, latin in pairs(replacements) do
        text = string.gsub(text, cyrillic, latin)
    end
    
    return text
end

SendButton.MouseButton1Click:Connect(function()
    local message = InputBox.Text
    if message ~= "" then
        local convertedText = replaceCyrillic(message)
        
        if TextChatService:FindFirstChild("TextChannels") and TextChatService.TextChannels:FindFirstChild("RBXGeneral") then
            TextChatService.TextChannels.RBXGeneral:SendAsync(convertedText)
        elseif ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents") and ReplicatedStorage.DefaultChatSystemChatEvents:FindFirstChild("SayMessageRequest") then
            ReplicatedStorage.DefaultChatSystemChatEvents.SayMessageRequest:FireServer(convertedText, "All")
        else
            StarterGui:SetCore("ChatMakeSystemMessage", {
                Text = convertedText,
                Color = Color3.fromRGB(255, 255, 255),
                Font = Enum.Font.SourceSansBold,
                FontSize = Enum.FontSize.Size24
            })
        end
        
        InputBox.Text = ""
    end
end)
