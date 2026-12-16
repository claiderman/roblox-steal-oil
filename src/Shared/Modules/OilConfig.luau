--!strict
--[[
	OilConfig.luau
	Constantes compartidas (servidor AUTORITARIO). El cliente puede leerlas, nunca escribirlas.
]]

type PumpDefinition = {
	Id: string,
	DisplayName: string,
	BaseRatePerSecond: number,
	StorageBonus: number,
	UnlockCost: number,
}

local OilConfig = {
	CentralRigCooldown = 2.5,
	StealAmountPerPrompt = 50,
	DefaultMaxStorage = 500,

	-- Producción pasiva global de la plataforma neutral (barriles/segundo).
	CentralRigProductionPerSecond = 2,

	Pumps = {
		{
			Id = "ManualCartoon",
			DisplayName = "Bomba Manual Cartoon",
			BaseRatePerSecond = 1,
			StorageBonus = 0,
			UnlockCost = 0,
		},
		{
			Id = "DieselIndustrial",
			DisplayName = "Bomba Diésel Industrial",
			BaseRatePerSecond = 4,
			StorageBonus = 250,
			UnlockCost = 1500,
		},
		{
			Id = "NeonTurbo",
			DisplayName = "Bomba Neón Turbo",
			BaseRatePerSecond = 10,
			StorageBonus = 750,
			UnlockCost = 5000,
		},
	},
}

function OilConfig.GetPump(id: string): PumpDefinition?
	for _, pump in OilConfig.Pumps do
		if pump.Id == id then
			return pump
		end
	end
	return nil
end

return OilConfig
