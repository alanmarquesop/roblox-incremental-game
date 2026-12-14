--Services
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

--Modules
local PlayerData = require(script.Parent.Parent.PlayerData)
local Template = require(ReplicatedStorage.Template)

local UpgradeConfig = require(ReplicatedStorage.Config.Upgrades)

--Refences
local Remotes = ReplicatedStorage.Remotes

local Local = {}
local Shared = {}

Shared.Cooldowns = {}

function Shared.Init()
	Players.PlayerAdded:Connect(Shared.OnPlayerAdded)
	Players.PlayerRemoving:Connect(Shared.OnPlayerRemoving)
	
	Remotes.Upgrade.OnServerEvent:Connect(Shared.Upgrade)
	
end

function Shared.OnStart()
	
end

function Shared.OnPlayerAdded(player: Player)
	Shared.Cooldowns[player] = false
	
end

function Shared.OnPlayerRemoving(player: Player)
	if Shared.Cooldowns[player] then
		Shared.Cooldowns[player] = nil
	end
end

function Shared.Upgrade(player: Player,directory : string, name: string, amount: number)
	if not (amount ==1 or amount ==0) then return end
	if Shared.Cooldowns[player] then return end
	Shared.Cooldowns[player] = true
	task.delay(0.25, function()if Shared.Cooldowns[player]then Shared.Cooldowns[player] = false end end)
	
	local data = PlayerData.GetData(player)
	if not data then return end
	
	local currentValue = data.Upgrades[name]
	if not currentValue then return end
	
	local upgradeData = UpgradeConfig[directory][name]
	if not upgradeData then return end
	
	if currentValue == upgradeData.Max then return end
	if currentValue > upgradeData.Max and upgradeData.Increment > 0 then
		data.Upgrades[name] = upgradeData.Max
		Remotes.Upgrade:FireClient(player,directory,name,data.Upgrades[name])
		return
	end
	if currentValue < upgradeData.Max and upgradeData.Increment < 0 then
		data.Upgrades[name] = upgradeData.Max
		Remotes.Upgrade:FireClient(player,directory,name,data.Upgrades[name])
		return
	end
	
	local baseAmount= Template.DEFAULT_PLAYER_DATA.Upgrades[name]
	
	while currentValue ~= upgradeData.Max do
		local currentCount = UpgradeConfig.GetUpgradeCount(baseAmount - upgradeData.Increment, data.Upgrades[name],upgradeData.Increment,upgradeData.Max)
		
		local growthRate = upgradeData.GrowthRate
		local currency = upgradeData.Currency 
		
		local cost = math.floor(upgradeData.Cost *(growthRate^(currentCount - 1)))
		if cost > data.leaderstats [currency] then break end
	
		
		
		data.leaderstats [currency] -= upgradeData.Cost 
		if player.leaderstats:FindFirstChild(currency) then
			player.leaderstats[currency].Value = data.leaderstats[currency]
		end

		data.Upgrades[name] += upgradeData.Increment
		currentValue = data.Upgrades[name]
		
		if amount == 1 then break end
		
		if currentValue == upgradeData.Max then return end
		if currentValue > upgradeData.Max and upgradeData.Increment > 0 then
			data.Upgrades[name] = upgradeData.Max
			break
		end
		if currentValue < upgradeData.Max and upgradeData.Increment < 0 then
			data.Upgrades[name] = upgradeData.Max
			break
		end

	end
	

	
	Remotes.Upgrade:FireClient(player,directory,name,data.Upgrades[name])
end

return Shared