--Services
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

--Modules
local PlayerData = require(script.Parent.Parent.PlayerData)

--Refences
local Remotes = ReplicatedStorage.Remotes

local Local = {}
local Shared = {}

local Objects = {}

function Shared.Init()
	Players.PlayerAdded:Connect(Shared.OnPlayerAdded)
	Players.PlayerRemoving:Connect(Shared.OnPlayerRemoving)
	
	Remotes.Coin.OnServerEvent:Connect(Shared.GiveCoin)
end

function Shared.OnStart()
	PlayerData.ProfileLoaded.Event:Connect(function(player)
		Shared.SpawnCoin(player)
	end)
end

function Shared.OnPlayerAdded(player: Player)
	
end

function Shared.OnPlayerRemoving(player: Player)

end

function Shared.GiveCoin(player: Player)
	if Objects[player] and Objects[player] > 0 then
		Objects[player] -= 1
	end
	
	local data = PlayerData.GetData(player)
	if not data then return end
	
	local coin = data.Upgrades.CoinAmount
	coin *= data.Upgrades.CoinMultiplier
	
	data.leaderstats.Coin += coin
	player.leaderstats.Coin.Value = data.leaderstats.Coin
end


function Shared.SpawnCoin(player: Player)
	task.delay(2,function()
		local data = PlayerData.GetData(player)
		if not data then return end
		
		Objects[player] = 0
		
		while player and player.Parent == Players do 
			if Objects[player] < data.Upgrades.CoinCapacity then	
				Objects[player] +=1
				Remotes.Coin:FireClient(player)
			end
			task.wait(data.Upgrades.CoinSpawnRate)
		end
	end)
end


return Shared