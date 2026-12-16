--!strict
--[[
	DataController.luau  (CLIENTE)
	Sólo ESCUCHA. El cliente jamás escribe datos: el servidor replica los valores
	mediante atributos en el jugador y este controlador reacciona a los cambios.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local PlayerDataTemplate = require(ReplicatedStorage.Shared.Modules.PlayerDataTemplate)
local type PlayerData = PlayerDataTemplate.PlayerData

local DataController = {}
DataController.Data = nil :: PlayerData?
DataController.OnChanged = nil :: ((PlayerData) -> ())?

local function onAttributeChanged(localPlayer: Player, attributeName: string)
	if DataController.Data == nil then
		DataController.Data = PlayerDataTemplate.Create()
	end

	local data = DataController.Data
	if data == nil then
		return
	end

	local value = localPlayer:GetAttribute(attributeName)
	if attributeName == "Coins" and type(value) == "number" then
		data.Coins = value
	elseif attributeName == "OilStorageBarrels" and type(value) == "number" then
		data.OilStorageBarrels = value
	elseif attributeName == "MaxStorageCapacity" and type(value) == "number" then
		data.MaxStorageCapacity = value
	elseif attributeName == "RefineryLevel" and type(value) == "number" then
		data.RefineryLevel = value
	elseif attributeName == "SecurityTurretsEnabled" and type(value) == "boolean" then
		data.SecurityTurretsEnabled = value
	end

	if DataController.OnChanged ~= nil then
		DataController.OnChanged(data)
	end
end

function DataController.Start()
	local localPlayer = Players.LocalPlayer
	if localPlayer == nil then
		return
	end

	for _, attributeName in { "Coins", "OilStorageBarrels", "MaxStorageCapacity", "RefineryLevel", "SecurityTurretsEnabled" } do
		localPlayer:GetAttributeChangedSignal(attributeName):Connect(function()
			onAttributeChanged(localPlayer, attributeName)
		end)
		local value = localPlayer:GetAttribute(attributeName)
		if value ~= nil then
			onAttributeChanged(localPlayer, attributeName)
		end
	end
end

return DataController
