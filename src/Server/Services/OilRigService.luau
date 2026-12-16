--!strict
--[[
	OilRigService.luau  (SERVER AUTHORITATIVE)
	Producción pasiva y validación de robos. NINGUNA decisión del cliente es confiable:
	el ProximityPrompt sólo dispara una intención; la distancia, el cooldown y la capacidad
	se comprueban aquí, en el servidor.

	Este módulo es un "servicio clásico" (RunService.Heartbeat + RemoteEvent en servidor),
	no un grupo BindToSimulation: el lugar no tiene Server Authority activado.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local OilConfig = require(ReplicatedStorage.Shared.OilConfig)
local DataService = require(script.Parent.DataService)

local MAX_INTERACTION_DISTANCE = 12
local COLLECT_INTERVAL = 1

local oilStored = 0
local accumulator = 0
local lastStealAt: { [Player]: number } = {}

local OilRigService = {}

local function getRoot(player: Player): BasePart?
	local character = player.Character
	if character == nil then
		return nil
	end
	return character:FindFirstChild("HumanoidRootPart") :: BasePart?
end

local function isNear(player: Player, target: BasePart): boolean
	local root = getRoot(player)
	if root == nil then
		return false
	end
	return (root.Position - target.Position).Magnitude <= MAX_INTERACTION_DISTANCE
end

-- Producción pasiva de la plataforma neutral, en segundo plano, en el servidor.
function OilRigService.StartProduction()
	RunService.Heartbeat:Connect(function(deltaTime: number)
		accumulator += deltaTime
		if accumulator < COLLECT_INTERVAL then
			return
		end
		accumulator -= COLLECT_INTERVAL
		oilStored += OilConfig.CentralRigProductionPerSecond * COLLECT_INTERVAL
	end)
end

function OilRigService.GetStoredOil(): number
	return oilStored
end

--[[
	Intención de robo: el cliente sólo puede pedir "robar", pero el servidor valida:
	 1) distancia real al objetivo,
	 2) cooldown central,
	 3) capacidad del inventario del jugador RECEPTOR,
	 4) stock disponible en la plataforma.
	Devuelve la cantidad realmente transferida (0 = rechazado).
]]
function OilRigService.TrySteal(player: Player, target: BasePart): number
	if not isNear(player, target) then
		return 0
	end

	local now = os.clock()
	if now - (lastStealAt[player] or 0) < OilConfig.CentralRigCooldown then
		return 0
	end

	local data = DataService.GetPlayerData(player)
	if data == nil then
		return 0
	end

	local freeSpace = data.MaxStorageCapacity - data.OilStorageBarrels
	if freeSpace <= 0 then
		return 0
	end

	local amount = math.min(OilConfig.StealAmountPerPrompt, freeSpace, oilStored)
	if amount <= 0 then
		return 0
	end

	lastStealAt[player] = now
	oilStored -= amount
	data.OilStorageBarrels += amount
	data.Inventory.OilBarrels = (data.Inventory.OilBarrels or 0) + amount

	return amount
end

return OilRigService
