local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Runes = require(ReplicatedStorage.Modules.Runes)

for i= 1,25 do
	print(Runes.Roll("Starter"))
end
