-- Client bootstrap: confirms the replicated interface is available.
-- PC/mobile input bindings will be implemented in the controls milestone.

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local remotes = ReplicatedStorage:WaitForChild("Remotes")
for _, remoteName in ipairs({
    "SummonRequest",
    "DialogueEvent",
    "CombatRequest",
    "CharacterCustomizationRequest",
}) do
    remotes:WaitForChild(remoteName)
end

print("[Superpower Ragdoll City] Client foundation connected.")
