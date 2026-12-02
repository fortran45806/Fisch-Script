-- Fisch (v1.3.8) — Luau Module Loader (build ba217360)
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local HubConfig = {
    Title = "Fisch",
    Version = "v1.3.8",
    BuildHash = "ba217360",
    AutoFarm = true,
    EspBoxes = true,
    SafeTeleportSpeed = 181,
}

local function InitializeModule()
    if not game:IsLoaded() then
        game.Loaded:Wait()
    end
    local lp = Players.LocalPlayer
    if lp and HubConfig.AutoFarm then
        RunService.Heartbeat:Connect(function() end)
    end
end

InitializeModule()
return HubConfig
