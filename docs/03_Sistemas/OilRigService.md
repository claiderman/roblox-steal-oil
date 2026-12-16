---
title: OilRigService
tags:
  - roblox
  - servidor
  - economia
tipo: modulo
modulo: src/Server/Services/OilRigService.luau
actualizado: 2026-12-16
---

# OilRigService

Código: `src/Server/Services/OilRigService.luau` · Dueño: servidor · Estado: **implementado, sin cablear**.

## Responsabilidad

1. Producir barriles pasivamente en background (`RunService.Heartbeat`).
2. Validar intenciones de robo **en el servidor** (`TrySteal`).

## Constantes locales

| Constante | Valor | Uso |
|---|---|---|
| `MAX_INTERACTION_DISTANCE` | 12 studs | Distancia Real a `HumanoidRootPart` |
| `COLLECT_INTERVAL` | 1 s | Paso de producción pasiva |
| `OilConfig.CentralRigCooldown` | 2.5 s | Anticheat de spam |
| `OilConfig.StealAmountPerPrompt` | 50 | Máximo por interacción |

## `TrySteal(player, target): number`

```text
1. isNear(player, target)                     → false ⇒ 0
2. os.clock() - lastStealAt >= 2.5            → false ⇒ 0
3. DataService.GetPlayerData(player) ~= nil   → nil   ⇒ 0
4. freeSpace = MaxStorageCapacity - OilStorageBarrels > 0
5. amount = min(50, freeSpace, oilStored)
6. oilStored -= amount
   data.OilStorageBarrels += amount
   data.Inventory.OilBarrels += amount
7. return amount
```

> [!tip] Diseño
> Devolver `0` en rechazo mantiene una sola API y hace imposible que un cliente "fuerce" un número.

## Producción pasiva

`StartProduction()` conecta `Heartbeat`, acumula `deltaTime` y cada segundo suma `CentralRigProductionPerSecond * COLLECT_INTERVAL` (2 barriles/s). El stock global vive en `oilStored`, variable del módulo (servidor).

> [!warning] Tres huecos
> `StartProduction()` no se llama todavía, los prompts no disparan `TrySteal` y el `require` apunta a `ReplicatedStorage.Shared.OilConfig` mientras Rojo monta `Shared.Modules.OilConfig`. Ver [[Tarea-001-Cablear-Prompts]], [[Tarea-003-Bootstrap-Cliente]] y [[Tarea-004-Tipos-y-Rutas]].

## Relaciones

[[OilConfig]] · [[DataService]] · [[CentralRig]] · [[Gameplay-Loop]] · [[Modelo-de-Servidor]]
