--Services
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Players = game:GetService("Players")
local Player = Players.LocalPlayer

--Modules
local GuiController = require(script.Parent.Parent.GuiController)
local PlayerController = require(script.Parent.Parent.PlayerController)
local Data = PlayerController.GetData()

--Refences
local Remotes = ReplicatedStorage.Remotes

--Variables
local Main:ScreenGui = GuiController.Guis.Main
local CurrencyFrame = Main.Currency

local Local = {}
local Shared = {}

function Shared.Init()
	
end

function Shared.OnStart()
	Shared.SetupCurrency()
end

function Shared.SetupCurrency()
	for _, currency:Frame in CurrencyFrame:GetChildren() do
		if not currency:IsA("Frame") then continue end
		
		local currencyValue = Player.leaderstats:FindFirstChild(currency.Name)
		if currencyValue then
			currencyValue.Changed:Connect(function(value)
				currency.Amount.Text = value
			end)
			currency.Amount.Text = currencyValue.Value
		end
	end
end

return Shared