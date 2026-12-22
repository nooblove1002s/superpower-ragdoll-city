local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local dialogueEvent = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("DialogueEvent")
local Catalog = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("DialogueCatalog"))

local gui = Instance.new("ScreenGui")
gui.Name = "CityDialogueUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")
local panel = Instance.new("Frame")
panel.Name = "DialoguePanel"
panel.Size = UDim2.fromOffset(390, 270)
panel.Position = UDim2.new(0.5, -195, 0.68, -135)
panel.BackgroundColor3 = Color3.fromRGB(25, 31, 40)
panel.BorderSizePixel = 0
panel.Visible = false
panel.Parent = gui
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 12)
local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(92, 112, 132)
stroke.Transparency = 0.25
stroke.Parent = panel
local top = Instance.new("TextButton")
top.Name = "DragBar"
top.Size = UDim2.new(1, 0, 0, 42)
top.BackgroundColor3 = Color3.fromRGB(37, 48, 62)
top.Text = "  Conversation  •  drag to move"
top.TextXAlignment = Enum.TextXAlignment.Left
top.TextColor3 = Color3.fromRGB(245, 248, 255)
top.Font = Enum.Font.GothamBold
top.TextSize = 14
top.AutoButtonColor = false
top.Parent = panel
Instance.new("UICorner", top).CornerRadius = UDim.new(0, 12)
local speaker = Instance.new("TextLabel")
speaker.BackgroundTransparency = 1
speaker.Position = UDim2.fromOffset(16, 50)
speaker.Size = UDim2.new(1, -32, 0, 24)
speaker.TextXAlignment = Enum.TextXAlignment.Left
speaker.TextColor3 = Color3.fromRGB(120, 205, 255)
speaker.Font = Enum.Font.GothamBold
speaker.TextSize = 15
speaker.Parent = panel
local line = Instance.new("TextLabel")
line.BackgroundTransparency = 1
line.Position = UDim2.fromOffset(16, 78)
line.Size = UDim2.new(1, -32, 0, 62)
line.TextWrapped = true
line.TextXAlignment = Enum.TextXAlignment.Left
line.TextYAlignment = Enum.TextYAlignment.Top
line.TextColor3 = Color3.fromRGB(238, 241, 245)
line.Font = Enum.Font.Gotham
line.TextSize = 14
line.Parent = panel
local choices = Instance.new("Frame")
choices.BackgroundTransparency = 1
choices.Position = UDim2.fromOffset(16, 148)
choices.Size = UDim2.new(1, -32, 0, 108)
choices.Parent = panel
local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 6)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = choices

local function showLine(category)
    local pool = Catalog.Default[category] or Catalog.Default.Greeting
    line.Text = pool[math.random(1, #pool)]
end
local function clearChoices()
    for _, child in ipairs(choices:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
end
local function addChoice(label, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 24)
    button.BackgroundColor3 = Color3.fromRGB(48, 63, 80)
    button.BorderSizePixel = 0
    button.Text = label
    button.TextColor3 = Color3.fromRGB(240, 245, 250)
    button.Font = Enum.Font.GothamMedium
    button.TextSize = 12
    button.Parent = choices
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 6)
    button.Activated:Connect(callback)
end
dialogueEvent.OnClientEvent:Connect(function(data)
    speaker.Text = tostring(data.speaker or "Citizen")
    panel.Visible = true
    showLine("Greeting")
    clearChoices()
    for _, choice in ipairs(Catalog.Choices) do
        addChoice(choice.label, function()
            showLine(choice.category)
            if choice.id == "bye" then
                task.delay(1.2, function()
                    if panel.Parent then panel.Visible = false end
                end)
            end
        end)
    end
    addChoice("Close conversation", function() panel.Visible = false end)
end)

-- Drag with mouse or touch using the title bar.
local dragging, dragInput, dragStart, startPosition = false, nil, nil, nil
top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging, dragStart, startPosition = true, input.Position, panel.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
top.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and input == dragInput then
        local delta = input.Position - dragStart
        panel.Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X,
            startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
    end
end)
