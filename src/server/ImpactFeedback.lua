-- Non-graphic, location-based impact feedback.
-- Call ImpactFeedback.Play(targetModel, struckPartName) from the server combat handler.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local feedback = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CombatFeedback")
local ImpactFeedback = {}
local ZONES = {
    Head = { zone = "Head", duration = 0.45, tint = Color3.fromRGB(255, 220, 150) },
    Torso = { zone = "Torso", duration = 0.6, tint = Color3.fromRGB(255, 190, 120) },
    Arm = { zone = "Arm", duration = 0.35, tint = Color3.fromRGB(180, 210, 255) },
    Leg = { zone = "Leg", duration = 0.5, tint = Color3.fromRGB(180, 210, 255) },
    Other = { zone = "Body", duration = 0.3, tint = Color3.fromRGB(220, 225, 235) },
}
local function classify(partName)
    local name = string.lower(partName or "")
    if string.find(name, "head") then return ZONES.Head end
    if string.find(name, "torso") or string.find(name, "root") then return ZONES.Torso end
    if string.find(name, "arm") or string.find(name, "hand") then return ZONES.Arm end
    if string.find(name, "leg") or string.find(name, "foot") then return ZONES.Leg end
    return ZONES.Other
end
function ImpactFeedback.Play(targetModel, struckPartName)
    if typeof(targetModel) ~= "Instance" or not targetModel:IsA("Model") then return end
    local zone = classify(struckPartName)
    feedback:FireAllClients(targetModel, zone.zone, zone.duration, zone.tint)
end
return ImpactFeedback
