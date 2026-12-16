---
title: DataController
tags:
  - roblox
  - cliente
  - ui
tipo: modulo
modulo: src/Client/Controllers/DataController.luau
actualizado: 2026-12-16
---

# DataController

Código: `src/Client/Controllers/DataController.luau` · Dueño: **cliente** · Estado: implementado, sin arrancar.

## Responsabilidad

Escuchar cambios en los atributos del `LocalPlayer` y mantener una copia local de `PlayerData` para la UI.

> [!danger] Sólo lectura
> Este módulo **nunca escribe datos**. Ni `SetAttribute`, ni `AddCoins`, ni inventario. La verdad está en [[DataService]].

## Superficie

| Miembro | Tipo | Uso |
|---|---|---|
| `DataController.Data` | `PlayerData?` | Copia local para binding de UI |
| `DataController.OnChanged` | `((PlayerData) -> ())?` | Callback para la UI |
| `DataController.Start()` | `()` | Conecta `GetAttributeChangedSignal` |

## Atributos observados

`Coins`, `OilStorageBarrels`, `MaxStorageCapacity`, `RefineryLevel`, `SecurityTurretsEnabled`.

Los valores se validan por tipo (`type(value) == "number"` / `"boolean"`) antes de asignarlos. `Inventory` y `GamePassesOwned` aún no se replican (ver [[Backlog]]).

> [!warning] Pendiente
> Ningún `LocalScript` llama a `Start()`. Ver [[Tarea-003-Bootstrap-Cliente]].

## Relaciones

[[Flujo-de-Datos]] · [[PlayerDataTemplate]] · [[Runbook-Studio]]
