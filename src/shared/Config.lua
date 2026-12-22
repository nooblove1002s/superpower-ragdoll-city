-- Shared game configuration. Keep tuning values centralized.
local Config = {}

Config.Game = {
    Name = "Superpower Ragdoll City",
    Version = "0.1.0",
}

Config.World = {
    Style = "ModernAmericanCity",
    DefaultTimeOfDay = 14,
    EnableCyberpunkVisuals = false,
}

Config.NPC = {
    InitialAmbientCount = 12,
    MaximumAmbientCount = 40,
    SpawnRadius = 180,
    DespawnRadius = 320,
    ThinkInterval = 0.5,
}

Config.Summoning = {
    MaximumSummonedCharacters = 12,
    SpawnDistance = 12,
}

Config.Combat = {
    PunchMaximumChargeSeconds = 2.5,
    PunchCooldownSeconds = 0.65,
    MinimumPunchImpulse = 28,
    MaximumPunchImpulse = 115,
}

Config.Destruction = {
    MaximumActiveDebris = 180,
    DebrisLifetimeSeconds = 18,
    EnableStructuralCollapse = false, -- Enable only after structural tests exist.
}

return Config
