 --Services
local ReplicatedStorage = game:GetService("ReplicatedStorage")


--Modules
local Template = require(ReplicatedStorage.Template)

--Refences
local Remotes = ReplicatedStorage.Remotes

local PlayerData: Template.PlayerData
local isDataLoaded = false

local Local = {}
local Shared = {}

function Local.LoadData()
	if isDataLoaded then return end
	
	while not PlayerData do
		PlayerData = Remotes.GetAllData:InvokeServer()
		task.wait(1)
	end
	
	print('Player data retrieved')
	print (PlayerData)
	isDataLoaded = true
end


function Shared.OnStart()
	Local.LoadData()
end

function Shared.GetData()
	return PlayerData
end

Remotes.Upgrade.OnClientEvent:Connect(function(directory,name,amount)
	PlayerData.Upgrades[name] = amount
end)

return Shared