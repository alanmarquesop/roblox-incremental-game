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

local Local = {}
local Shared = {}

function Shared.Init()
	
end

function Shared.OnStart()
	
end

return Shared