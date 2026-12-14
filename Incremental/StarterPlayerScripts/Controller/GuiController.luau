--Services
local	Players = game:GetService("Players")

--Player
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local Local = {}
local Shared = {}

Shared.Guis = {
	Main = playerGui:WaitForChild('Main'),
	SurfaceGuis = playerGui:WaitForChild('SurfaceGuis')
}

return Shared