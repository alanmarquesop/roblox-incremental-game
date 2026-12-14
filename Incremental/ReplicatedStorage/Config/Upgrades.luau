local module = {}

function module.GetUpgradeCount (base, current,increment,max)
	local count = (current-base)/increment
	
	if increment > 0 then
		count = math.floor (count + 0.5)
	else
		count = math.floor (count + 0.5)
	end
	
	local maxCount = (max - base )/ increment
	if increment > 0 then
		maxCount = math.floor (maxCount)
	else
		maxCount = math.ceil (maxCount)
	end
	
	return math.clamp(count,0,maxCount)
	
end


module.CoinUpgrades = {
	
	CoinAmount = {
		Currency = 'Coin',
		CurrencyPath = {'leaderstats','Coin'},
		Subtitle = 'Earn More Coins',
		Image = 'rbxassetid://136395335508889',
		Cost = 1,
		GrowthRate = 1.25,
		Increment = 1,
		Max = 100,
		Suffix = ''
	},
	
	CoinCapacity = {
		Currency = 'Coin',
		CurrencyPath = {'leaderstats','Coin'},
		Subtitle = 'Max Amount of spawn',
		Image = 'rbxassetid://5430510661',
		Cost = 1,
		GrowthRate = 1.25,
		Increment = 1,
		Max = 20,
		Suffix = ''
	},
	
	CoinMultiplier = {
		Currency = 'Coin',
		CurrencyPath = {'leaderstats','Coin'},
		Subtitle = 'Multiply your Coins',
		Image = 'rbxassetid://9341850470',
		Cost = 2,
		GrowthRate = 1.3,
		Increment = 1,
		Max = 100,
		Suffix = 'x'
	},
	
	CoinSpawnRate = {
		Currency = 'Coin',
		CurrencyPath = {'leaderstats','Coin'},
		Subtitle = 'Spawn Coins Faster',
		Image = 'rbxassetid://107925833572993',
		Cost = 1,
		GrowthRate = 1.4,
		Increment = -0.2,
		Max = 0.2,
		Suffix = 's'
	},
	
	CoinCircle = {
		Currency = 'Coin',
		CurrencyPath = {'leaderstats','Coin'},
		Subtitle = 'Make Circle bigger',
		Image = 'rbxassetid://7185003058',
		Cost = 5,
		GrowthRate = 1.275,
		Increment = 1,
		Max = 25,
		Suffix = ''
	},
	
	
	
}



return module
