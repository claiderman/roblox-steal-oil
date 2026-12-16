--!strict
--[[
	PlayerDataTemplate.luau
	Plantilla canónica de datos de jugador. ProfileService guarda una copia de esto por perfil.

	Nota de seguridad: este módulo solo define la FORMA de los datos. Nunca se fía del cliente.
]]

type Inventory = {
	[string]: number,
}

type GamePassesOwned = {
	[string]: boolean,
}

type PlayerData = {
	Coins: number,
	OilStorageBarrels: number,
	MaxStorageCapacity: number,
	RefineryLevel: number,
	Inventory: Inventory,
	SecurityTurretsEnabled: boolean,
	GamePassesOwned: GamePassesOwned,
	LastLoginTimestamp: number,
}

local PlayerDataTemplate = {}

-- Devuelve una copia NUEVA en cada llamada: nunca compartir tablas entre perfiles.
function PlayerDataTemplate.Create(): PlayerData
	return {
		Coins = 500,
		OilStorageBarrels = 0,
		MaxStorageCapacity = 500,
		RefineryLevel = 1,
		Inventory = {},
		SecurityTurretsEnabled = false,
		GamePassesOwned = {},
		LastLoginTimestamp = 0,
	}
end

PlayerDataTemplate.Template = PlayerDataTemplate.Create()

return PlayerDataTemplate
