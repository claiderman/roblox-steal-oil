---
title: OilConfig
tags:
  - roblox
  - configuracion
  - economia
tipo: modulo
modulo: src/Shared/Modules/OilConfig.luau
actualizado: 2026-12-16
---

# OilConfig

Código: `src/Shared/Modules/OilConfig.luau` · Dueño: compartido (solo lectura) · Estado: implementado.

## Constantes

| Constante | Valor | Unidad |
|---|---|---|
| `CentralRigCooldown` | `2.5` | segundos |
| `StealAmountPerPrompt` | `50` | barriles por interacción |
| `DefaultMaxStorage` | `500` | barriles |
| `CentralRigProductionPerSecond` | `2` | barriles/segundo (añadido en Sprint 1) |

## Bombas (`Pumps`)

| Id | DisplayName | BaseRate/s | StorageBonus | UnlockCost |
|---|---|---:|---:|---:|
| `ManualCartoon` | Bomba Manual Cartoon | 1 | 0 | 0 |
| `DieselIndustrial` | Bomba Diésel Industrial | 4 | 250 | 1500 |
| `NeonTurbo` | Bomba Neón Turbo | 10 | 750 | 5000 |

`GetPump(id: string): PumpDefinition?` busca por `Id` y devuelve `nil` si no existe.

> [!note] Balance
> `BaseRatePerSecond`, `StorageBonus` y `UnlockCost` son datos de diseño; hoy no consumidos por [[OilRigService]] (la producción usa la constante global). Ver [[Backlog]].

## Relaciones

[[OilRigService]] · [[PlayerDataTemplate]] · [[Gameplay-Loop]]
