local ServerScriptService = game:GetService("ServerScriptService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local Players = game:GetService("Players")

--Modules
local Template = require(ReplicatedStorage.Template)
local ProfileStore = require(ServerScriptService.Packages.ProfileStore)

--Reference
local Remote = ReplicatedStorage.Remotes


local DATA_STORE_KEY = 'Incremental_1'
if RunService:IsStudio() then
	DATA_STORE_KEY = 'Incremental_Test'
end

local function DeepCopy(v)
	if type(v) ~= 'table' then return v end
	local t = {}
	for k, val in pairs(v) do
		t[DeepCopy(k)] = DeepCopy(val)
	end
	return t
end

local PlayerStore = ProfileStore.New(DATA_STORE_KEY, DeepCopy(Template.DEFAULT_PLAYER_DATA))
local Profiles = {}

local Local= {}	
local Shared = {}

Shared.ProfileLoaded = Instance.new('BindableEvent')

function Shared.Init()
	Players.PlayerAdded:Connect(Local.LoadProfile)
	Players.PlayerRemoving:Connect(Local.RemoveProfile)
	 
	Remote.GetAllData.OnServerInvoke = Shared.GetData
end

function Shared.OnStart()
	for _, player in Players:GetPlayers() do
		task.spawn(Local.LoadProfile)
	end
end

function Local.CreateLeaderstats(player: Player)
	local profile = Profiles[player]
	if not profile then return end
	
	local data = profile.Data
	if not data then return end
	
	local leaderstarts = Instance.new('Folder')
	leaderstarts.Name = 'leaderstats'
	leaderstarts.Parent = player
	
	local Coin = Instance.new('NumberValue', leaderstarts)
	Coin.Name = 'Coin'
	Coin.Value = data.leaderstats.Coin 
	
	local Rebirth = Instance.new('NumberValue', leaderstarts)
	Rebirth.Name = 'Rebirth'
	Rebirth.Value = data.leaderstats.Rebirth
	

end


function Local.LoadProfile(player: Player)
	local profile = PlayerStore:StartSessionAsync(`{player.UserId}`, {
		Cancel = function()
			return player.Parent ~= Players
		end,
	})
	
	if profile == nil then
		return player:Kick('Profile failed to load. Please rejoin.')
	end
	
	profile:AddUserId(player.UserId)
	profile:Reconcile()
	
	profile.OnSessionEnd:Connect(function()
		Profiles[player] = nil
		player:Kick('Profile session ended. Please rejoin')
	end)
	
	local isInGame = player.Parent == Players
	if isInGame then
		Profiles[player] = profile
	else
	profile:EndSession()
	end
	
	Local.CreateLeaderstats(player)
	Shared.ProfileLoaded:Fire(player)
	
	if RunService:IsStudio() then
		print(Profiles[player].Data)
	end
end

function Local.RemoveProfile(player: Player)
	local profile = Profiles[player]
	if profile then
		profile:EndSession()
	end
end

function Shared.GetData(player: Player)
	local profile = Profiles[player]
	if not profile then return end
	
	return profile.Data
end

return Shared
