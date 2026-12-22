-- Draggable, touch-friendly NPC conversation panel.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local remotes = ReplicatedStorage:WaitForChild("Remotes")
local dialogueEvent = remotes:WaitForChild("DialogueEvent")

local gui = Instance.new("ScreenGui")
gui.Name = "NPCDialogue"
gui.ResetOnSpawn = false
gui.Enabled = false
gui.Parent = player:WaitForChild("PlayerGui")

local panel = Instance.new("Frame")
panel.Name = "Panel"
panel.Size = UDim2.fromOffset(390, 330)
panel.Position = UDim2.new(0.5, -195, 0.58, -165)
panel.BackgroundColor3 = Color3.fromRGB(29, 34, 42)
panel.BorderSizePixel = 0
panel.Parent = gui
Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -54, 0, 42)
title.Position = UDim2.fromOffset(14, 0)
title.BackgroundTransparency = 1
title.Text = "Conversation"
title.TextColor3 = Color3.fromRGB(245, 247, 250)
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = panel

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(34, 30)
close.Position = UDim2.new(1, -44, 0, 6)
close.Text = "×"
close.TextSize = 22
close.Font = Enum.Font.GothamBold
close.TextColor3 = Color3.new(1,1,1)
close.BackgroundColor3 = Color3.fromRGB(75, 82, 92)
close.Parent = panel
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 7)

local quick = Instance.new("TextButton")
quick.Size = UDim2.new(0.5, -20, 0, 32)
quick.Position = UDim2.fromOffset(14, 48)
quick.Text = "Quick talk"
quick.Parent = panel

local advanced = Instance.new("TextButton")
advanced.Size = UDim2.new(0.5, -20, 0, 32)
advanced.Position = UDim2.new(0.5, 6, 0, 48)
advanced.Text = "Advanced topics"
advanced.Parent = panel

for _, button in ipairs({quick, advanced}) do
	button.Font = Enum.Font.GothamSemibold
	button.TextSize = 13
	button.TextColor3 = Color3.new(1,1,1)
	button.BackgroundColor3 = Color3.fromRGB(56, 91, 125)
	Instance.new("UICorner", button).CornerRadius = UDim.new(0, 7)
end

local list = Instance.new("ScrollingFrame")
list.Position = UDim2.fromOffset(12, 90)
list.Size = UDim2.new(1, -24, 1, -102)
list.BackgroundTransparency = 1
list.BorderSizePixel = 0
list.ScrollBarThickness = 5
list.AutomaticCanvasSize = Enum.AutomaticSize.Y
list.CanvasSize = UDim2.new()
list.Parent = panel
local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 7)
layout.Parent = list

local currentNpcId
local currentMode = "Quick"
local currentRole = "Civilian"
local currentLines = {}

local function clearRows()
	for _, child in ipairs(list:GetChildren()) do
		if child:IsA("TextButton") or child:IsA("TextLabel") then child:Destroy() end
	end
end

local function addRow(label, callback, isReply)
	local button = Instance.new("TextButton")
	button.Size = UDim2.new(1, -5, 0, isReply and 64 or 46)
	button.AutomaticSize = Enum.AutomaticSize.Y
	button.TextWrapped = true
	button.TextXAlignment = Enum.TextXAlignment.Left
	button.TextYAlignment = Enum.TextYAlignment.Center
	button.Text = "  " .. label
	button.Font = Enum.Font.Gotham
	button.TextSize = 14
	button.TextColor3 = Color3.fromRGB(238, 241, 245)
	button.BackgroundColor3 = isReply and Color3.fromRGB(43, 57, 67) or Color3.fromRGB(48, 57, 68)
	button.Parent = list
	Instance.new("UICorner", button).CornerRadius = UDim.new(0, 7)
	if callback then button.Activated:Connect(callback) end
end

local function render()
	clearRows()
	for _, item in ipairs(currentLines) do
		local label = item.topic and (item.topic .. "  •  " .. item.text) or item.text
		addRow(label, function()
			dialogueEvent:FireServer("choose", currentNpcId, item.id, currentMode)
			if item.reply then
				addRow("NPC: " .. item.reply, nil, true)
			else
				addRow("NPC: " .. item.text, nil, true)
			end
		end, false)
	end
	if #currentLines == 0 then addRow("This character has nothing to say right now.", nil, true) end
end

local function request(mode)
	currentMode = mode
	dialogueEvent:FireServer("open", currentNpcId, mode)
end

quick.Activated:Connect(function() request("Quick") end)
advanced.Activated:Connect(function() request("Advanced") end)
close.Activated:Connect(function() gui.Enabled = false end)

-- Drag by the header; touch and mouse both use the same input path.
local dragging, dragStart, startPosition, dragInput
title.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPosition = panel.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then dragging = false end
		end)
	end
end)
title.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
end)
UserInputService.InputChanged:Connect(function(input)
	if dragging and input == dragInput then
		local delta = input.Position - dragStart
		panel.Position = UDim2.new(startPosition.X.Scale, startPosition.X.Offset + delta.X, startPosition.Y.Scale, startPosition.Y.Offset + delta.Y)
	end
end)

dialogueEvent.OnClientEvent:Connect(function(action, data)
	if action == "open" and type(data) == "table" then
		currentNpcId = data.npcId
		currentRole = data.role or "Civilian"
		currentLines = data.lines or {}
		title.Text = data.name or "Conversation"
		gui.Enabled = true
		render()
	elseif action == "lines" and type(data) == "table" then
		currentLines = data.lines or {}
		render()
	end
end)
