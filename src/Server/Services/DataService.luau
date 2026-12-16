--!strict
--[[
	DataService.luau  (SERVER AUTHORITATIVE)
	Gestiona perfiles ProfileService con Session Locking. La fuente de verdad es el servidor.

	Dependencia: ReplicatedStorage.Packages.ProfileService
	Al usar Rojo + Wally, ese objeto es el módulo real de ProfileService.
	Mientras tanto existe un placeholder en Studio para poder probar la jerarquía;
	REEMPLAZAR el placeholder por el paquete real antes de publicar.
]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Packages = ReplicatedStorage:WaitForChild("Packages")
local ProfileService = require(Packages:WaitForChild("ProfileService")) :: any

local PlayerDataTemplate = require(ReplicatedStorage.Shared.Modules.PlayerDataTemplate)
local type PlayerData = PlayerDataTemplate.PlayerData

local PROFILE_STORE_KEY = "PlayerData_v1.0"

local ProfileStore = ProfileService.GetProfileStore(PROFILE_STORE_KEY, PlayerDataTemplate.Create())

export type Profile = any -- ProfileService devuelve un objeto con .Data, :Release(), :ListenToRelease()

local profiles: { [Player]: Profile } = {}
local DataService = {}

local function onProfileReleased(player: Player)
	profiles[player] = nil
	-- Doble sesión: el otro servidor tomó el perfil. Expulsamos con aviso de seguridad.
	if player.Parent ~= nil then
		player:Kick("Security notice: your session was opened on another server. " ..
			"Reload the experience to continue with your progress.")
	end
end

function DataService.LoadProfileAsync(player: Player)
	if profiles[player] ~= nil then
		return profiles[player]
	end

	local profile = ProfileStore:LoadProfileAsync("User_" .. player.UserId, "ForceLoad")
	if profile == nil then
		player:Kick("Security notice: we could not load your data. Please rejoin.")
		return nil
	end

	profile:AddUserId(player.UserId) -- RTBF: la clave incluye el UserId
	profile:Reconcile() -- rellena campos nuevos sin borrar los existentes
	profile:ListenToRelease(function()
		onProfileReleased(player)
	end)

	if player.Parent ~= nil then
		profiles[player] = profile
		local data: PlayerData = profile.Data
		data.LastLoginTimestamp = os.time() -- código FUERA de la simulación: os.time es correcto aquí
	else
		profile:Release()
	end

	return profiles[player]
end

function DataService.ReleaseProfile(player: Player)
	local profile = profiles[player]
	if profile ~= nil then
		profile:Release()
		profiles[player] = nil
	end
end

function DataService.GetProfile(player: Player): Profile?
	return profiles[player]
end

function DataService.GetPlayerData(player: Player): PlayerData?
	local profile = profiles[player]
	if profile == nil then
		return nil
	end
	return profile.Data :: PlayerData
end

function DataService.AddCoins(player: Player, amount: number): number?
	assert(amount == amount and math.abs(amount) < math.huge, "AddCoins: invalid amount")

	local data = DataService.GetPlayerData(player)
	if data == nil then
		return nil
	end

	data.Coins = math.max(0, data.Coins + amount)
	return data.Coins
end

Players.PlayerAdded:Connect(DataService.LoadProfileAsync)
Players.PlayerRemoving:Connect(DataService.ReleaseProfile)

for _, player in Players:GetPlayers() do
	task.spawn(DataService.LoadProfileAsync, player)
end

return DataService
