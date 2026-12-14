local RuneAttributes = require(game.ReplicatedStorage.Modules.RuneAttributes)


local Runes = {
	["Starter"] = {
		Cost = 100, StatCost = "Coin",
		["Common"] = {Rarity = 70,},
		["Rare"] = {Rarity = 25, },
		["Epic"] = {Rarity = 4},
		["Legendary"] = {Rarity = 1},
		
		
	},

}

local function RaritySum(Rune: string):number
	local total = 0
	for i,v in (Runes[Rune]) do
		if type (v) ~= "table" then continue end
		total += v.Rarity
	end
	return total
	
end

function Runes.Roll(Rune: string):string	
	local total = RaritySum(Rune)
	local Ran = math.random(1,total) / RuneAttributes.RuneLuck()
	
	local current = 0
	for i,v in (Runes[Rune]) do
		if type (v) ~= "table" then continue end
		current += v.Rarity
		if Ran <= current then
			return i
		end
	end
end


return Runes
