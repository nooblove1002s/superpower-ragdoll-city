-- Server bootstrap: creates the shared remote-event interface.
-- Gameplay handlers are added in later milestones and must validate all client requests.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local remotes = ReplicatedStorage:FindFirstChild("Remotes")
if not remotes then
    remotes = Instance.new("Folder")
    remotes.Name = "Remotes"
    remotes.Parent = ReplicatedStorage
end

local remoteNames = {
    "SummonRequest",
    "DialogueEvent",
    "CombatRequest",
    "CharacterCustomizationRequest",
    "CombatFeedback",
}

for _, remoteName in ipairs(remoteNames) do
    local remote = remotes:FindFirstChild(remoteName)
    if not remote then
        remote = Instance.new("RemoteEvent")
        remote.Name = remoteName
        remote.Parent = remotes
    end
end

print("[Superpower Ragdoll City] Server foundation initialized.")
