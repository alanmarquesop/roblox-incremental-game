local Shared = {}

Shared.DEFAULT_PLAYER_DATA = {
	leaderstats = {
		Coin = 100_000,
		Rebirth = 0,
	},
	Upgrades = {
		CoinAmount =1,
		CoinCapacity = 1,
		CoinMultiplier = 1,
		CoinSpawnRate = 3,
		CoinCircle = 5
		
	}
	
}

local function DeepFreeze (t)
	if type(t) ~= 'table' then return end
	for _, v in pairs(t) do
		DeepFreeze(v) 
	end
	table.freeze(t)
	return t
end

DeepFreeze(Shared.DEFAULT_PLAYER_DATA)

export type PlayerData = typeof(Shared.DEFAULT_PLAYER_DATA)

return Shared
