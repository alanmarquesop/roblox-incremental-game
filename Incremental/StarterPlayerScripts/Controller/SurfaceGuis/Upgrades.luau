--Services
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")

local Players = game:GetService("Players")
local Player = Players.LocalPlayer

--Modules
local GuiController = require(script.Parent.Parent.GuiController)
local PlayerController = require(script.Parent.Parent.PlayerController)
local Data = PlayerController.GetData()
local Template = require(ReplicatedStorage.Template)

local UpgradeConfig = require(ReplicatedStorage.Config.Upgrades)

--Refences
local Remotes = ReplicatedStorage.Remotes

--Variables
local SurfaceGuis = GuiController.Guis.SurfaceGuis

local Local = {}
local Shared = {}

function Shared.Init()
	Remotes.Upgrade.OnClientEvent:Connect(Shared.UpdateBoard)
end

function Shared.OnStart()
	Shared.SetupBoards()
end

local function RoundToDecimal (number, decimalPlaces)
	local multiplier = 10 ^ decimalPlaces
	local epsilon = 10e-9	
	return math.floor((number * multiplier) +0.5 * epsilon) / multiplier
end

function Shared.UpdateBoard(directory:string,name:string,amount :number)
	local upgradeUI = SurfaceGuis:FindFirstChild(directory)
	if not upgradeUI then return end
	
	local upgradeFrame = upgradeUI.Frame:FindFirstChild(name)
	if not upgradeFrame then return end
	
	local upgradeData = UpgradeConfig[directory][name]
	
	local baseAmount = Template.DEFAULT_PLAYER_DATA.Upgrades[name]
	local currentUpgradeCount = UpgradeConfig.GetUpgradeCount(baseAmount - upgradeData.Increment, amount,upgradeData.Increment,upgradeData.Max)
	local maxCount = UpgradeConfig.GetUpgradeCount(baseAmount - upgradeData.Increment, upgradeData.Max,upgradeData.Increment,upgradeData.Max)

	local cost= math.floor(upgradeData.Cost * (upgradeData.GrowthRate ^ (currentUpgradeCount-1)))
	
	amount =RoundToDecimal( amount,2)
	
	if amount == upgradeData.Max then
		upgradeFrame.Upgrade.Text = `{amount} {upgradeData.Suffix or ''}`
		upgradeFrame.Cost.Text = "MAXED"
	else
		upgradeFrame.Upgrade.Text = `{amount} > {RoundToDecimal(amount + upgradeData.Increment,2)} {upgradeData.Suffix or ''}`
		upgradeFrame.Cost.Text = `Cost:{cost}{upgradeData.Currency}`
	end

	upgradeFrame.Title.Text = `Upgrades: {currentUpgradeCount}/{maxCount}`
	
end


function Shared.SetupBoards()
	for _, upgradeUI in SurfaceGuis:GetChildren() do
		if not UpgradeConfig[upgradeUI.Name]then continue end
			
		for _, frame in upgradeUI.Frame:GetChildren() do
			if UpgradeConfig[upgradeUI.Name][frame.Name]then
				local upgradeData = UpgradeConfig[upgradeUI.Name][frame.Name]
				
				
				Shared.UpdateBoard(upgradeUI.Name,frame.Name,Data.Upgrades[frame.Name])
				
				frame.Subtitle.Text = upgradeData.Subtitle
				frame.Icon.Image = upgradeData.Image
				
				frame.Buy.MouseButton1Click:Connect(function()
					SoundService.click:Play()
					Remotes.Upgrade:FireServer(upgradeUI.Name, frame.Name,1)
				end)
				frame.Max.MouseButton1Click:Connect(function()
					SoundService.click:Play()
					Remotes.Upgrade:FireServer(upgradeUI.Name, frame.Name,0)
				
				end)
				
			end
		end
			
			

	end
end
	
	
return Shared