--Services
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local SoundService = game:GetService("SoundService")

local Players = game:GetService("Players")
local Player = Players.LocalPlayer

--Module
local ZoneModule = require(ReplicatedStorage.Modules.Zone)


local PlayerController = require(script.Parent.Parent.PlayerController)
local Data = PlayerController.GetData()


--References

local Remotes = ReplicatedStorage:WaitForChild('Remotes')
local Objects = ReplicatedStorage:WaitForChild('Assets'):WaitForChild('Objects')

local Area = workspace:WaitForChild('Area')
local Zone1 = Area:WaitForChild('Zone1')

--Variables
local CircleRing = Objects:WaitForChild('CircleRing'):Clone ()
local Connection: RBXScriptConnection = nil
local Size = 5

local Local = {}
local Shared = {}

function Shared.Init()
	Remotes.Coin.OnClientEvent:Connect(Shared.SpawnCoin)
end

function Shared.OnStart()
	Shared.SetupZone()
end


function Shared.SetupZone()
	local zone = ZoneModule.new(Zone1)
	
	zone.playerEntered:Connect(function(player)
		Shared.SpawnCoin(player)
	end)
end

local RNG= Random.new()
local function RandomPoint(spawnArea: BasePart)
	local halfX, halfZ = spawnArea.Size.X*0.45, spawnArea.Size.Z*0.45
	return Vector3.new(
		RNG:NextNumber(spawnArea.Position.X - halfX, spawnArea.Position.X +halfX),
		spawnArea.Position.Y + (spawnArea.Size.Y/2 ),
		RNG:NextNumber(spawnArea.Position.Z - halfZ, spawnArea.Position.Z + halfZ)
	)
end

function Shared.SpawnCoin()
	local newCoin = Objects.Coin:Clone()
	newCoin.Position = RandomPoint(Zone1:WaitForChild('SpawnArea')) + Vector3.new(0,newCoin.Size.Y /2 ,0)
	newCoin.Size = Vector3.new (0,0,0)
	newCoin.Orientation = Vector3.new (0,360,0)
	newCoin.Parent = workspace
	

	
	TweenService:Create( newCoin, TweenInfo.new(0.5), {Size = Objects.Coin.Size,Orientation= Vector3.new (0,RNG:NextNumber(0,360),0) }):Play()
	
	newCoin.Touched:Once(function()
		newCoin.CoinColl:Play()
		
		TweenService:Create( newCoin, TweenInfo.new(0.5), {Size = Objects.Coin.Size * 2.5,Transparency = 1}):Play()

		Remotes.Coin:FireServer()
		
		Debris:AddItem(newCoin,0.5)
	
	end)
	
end

return Shared