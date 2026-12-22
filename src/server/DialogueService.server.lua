-- Server-authoritative dialogue routing.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local DialogueCatalog = require(ReplicatedStorage:WaitForChild("Shared"):WaitForChild("DialogueCatalog"))
local remote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("DialogueEvent")

local sessions = {}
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

local function canTalk(player, npc)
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
