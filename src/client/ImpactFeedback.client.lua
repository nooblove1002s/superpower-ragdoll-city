-- Brief, non-graphic visual response to impact zones.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local feedback = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CombatFeedback")
feedback.OnClientEvent:Connect(function(model, zoneName, duration, tint)
    if typeof(model) ~= "Instance" or not model:IsA("Model") or not model.Parent then return end
    local highlight = Instance.new("Highlight")
    highlight.Name = "TemporaryImpactFlash"
    highlight.Adornee = model
    highlight.FillColor = tint
    highlight.OutlineColor = Color3.fromRGB(245, 245, 245)
    highlight.FillTransparency = 0.58
    highlight.OutlineTransparency = 0.25
    highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    highlight.Parent = model
    model:SetAttribute("LastImpactZone", tostring(zoneName))
    task.delay(math.clamp(tonumber(duration) or 0.35, 0.15, 0.8), function()
        if highlight.Parent then highlight:Destroy() end
    end)
end)
