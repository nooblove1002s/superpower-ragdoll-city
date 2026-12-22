-- Server-authoritative dialogue routing.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local DialogueCatalog = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("DialogueCatalog"))
local remote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("DialogueEvent")

local sessions = {}
local canTalk
local function attachPrompt(npc)
	if not npc:IsA("Model") then return end
	local root = npc:FindFirstChild("HumanoidRootPart") or npc.PrimaryPart
	if not root or root:FindFirstChild("TalkPrompt") then return end
	local prompt = Instance.new("ProximityPrompt")
	prompt.Name = "TalkPrompt"
	prompt.ActionText = "Talk"
	prompt.ObjectText = npc:GetAttribute("DisplayName") or npc.Name
	prompt.KeyboardKeyCode = Enum.KeyCode.E
	prompt.GamepadKeyCode = Enum.KeyCode.ButtonX
	prompt.HoldDuration = 0
	prompt.MaxActivationDistance = 12
	prompt.RequiresLineOfSight = false
	prompt.Parent = root
	prompt.Triggered:Connect(function(player)
		if not canTalk(player, npc) then return end
		local npcId = npc:GetAttribute("DialogueId")
		if type(npcId) ~= "string" then return end
		local role = npc:GetAttribute("Role") or "Civilian"
		sessions[player] = { npcId = npcId, mode = "Quick", openedAt = os.clock() }
		remote:FireClient(player, "open", {
			npcId = npcId, role = role,
			name = npc:GetAttribute("DisplayName") or npc.Name,
			lines = DialogueCatalog.Get(role, "Quick"),
		})
	end)
end

local npcFolder = workspace:WaitForChild("NPCs", 30)
if npcFolder then
	for _, npc in ipairs(npcFolder:GetChildren()) do attachPrompt(npc) end
	npcFolder.ChildAdded:Connect(function(npc) task.defer(attachPrompt, npc) end)
end

local lastRequest = {}

local function getNpc(npcId)
	if type(npcId) ~= "string" then return nil end
	local folder = workspace:FindFirstChild("NPCs")
	if not folder then return nil end
	for _, npc in ipairs(folder:GetChildren()) do
		if npc:GetAttribute("DialogueId") == npcId then return npc end
	end
	return nil
end

canTalk = function(player, npc)
	local character = player.Character
	local root = character and character:FindFirstChild("HumanoidRootPart")
	local npcRoot = npc and (npc:FindFirstChild("HumanoidRootPart") or npc.PrimaryPart)
	if not root or not npcRoot then return false end
	return (root.Position - npcRoot.Position).Magnitude <= 18
end

remote.OnServerEvent:Connect(function(player, action, npcId, choiceId, mode)
	local now = os.clock()
	if now - (lastRequest[player] or 0) < 0.15 then return end
	lastRequest[player] = now

	local npc = getNpc(npcId)
	if not npc or not canTalk(player, npc) then return end
	local role = npc:GetAttribute("Role") or "Civilian"
	local npcName = npc:GetAttribute("DisplayName") or npc.Name

	if action == "open" then
		local selectedMode = mode == "Advanced" and "Advanced" or "Quick"
		local lines = DialogueCatalog.Get(role, selectedMode)
		sessions[player] = { npcId = npcId, mode = selectedMode, openedAt = now }
		remote:FireClient(player, "open", {
			npcId = npcId, role = role, name = npcName, lines = lines,
		})
	elseif action == "choose" then
		local session = sessions[player]
		if not session or session.npcId ~= npcId then return end
		local lines = DialogueCatalog.Get(role, session.mode)
		for _, line in ipairs(lines) do
			if line.id == choiceId then
				remote:FireClient(player, "lines", { lines = lines })
				return
			end
		end
	end
end)

Players.PlayerRemoving:Connect(function(player)
	sessions[player] = nil
	lastRequest[player] = nil
end)
