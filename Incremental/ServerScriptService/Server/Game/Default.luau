--Services
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

--Modules
local PlayerData = require(script.Parent.Parent.PlayerData)

--Refences
local Remotes = ReplicatedStorage.Remotes

local Local = {}
local Shared = {}

function Shared.Init()
	Players.PlayerAdded:Connect(Shared.OnPlayerAdded)
	Players.PlayerRemoving:Connect(Shared.OnPlayerRemoving)
end

function Shared.OnStart()
	
end

function Shared.OnPlayerAdded(player: Player)
	
end

function Shared.OnPlayerRemoving(player: Player)

end

return Shared