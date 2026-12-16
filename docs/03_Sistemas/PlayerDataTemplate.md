---
title: PlayerDataTemplate
tags:
  - roblox
  - datos
  - tipos
tipo: modulo
modulo: src/Shared/Modules/PlayerDataTemplate.luau
actualizado: 2026-12-16
---

# PlayerDataTemplate

Código: `src/Shared/Modules/PlayerDataTemplate.luau` · Dueño: compartido · Estado: implementado.

Define el tipo `PlayerData` y una fábrica `Create()` que devuelve una **copia nueva** en cada llamada (nunca compartir tablas entre perfiles).

| Campo | Tipo | Default |
|---|---|---|
| `Coins` | `number` | `500` |
| `OilStorageBarrels` | `number` | `0` |
| `MaxStorageCapacity` | `number` | `500` |
| `RefineryLevel` | `number` | `1` |
| `Inventory` | `{[string]: number}` | `{}` |
| `SecurityTurretsEnabled` | `boolean` | `false` |
| `GamePassesOwned` | `{[string]: boolean}` | `{}` |
| `LastLoginTimestamp` | `number` | `0` |

## Notas

- `Create()` se pasa como template a `ProfileService.GetProfileStore` en [[DataService]].
- `profile:Reconcile()` rellena campos nuevos en perfiles antiguos sin borrar progreso.
- `Inventory.OilBarrels` se incrementa en [[OilRigService]] al robar; es una clave dinámica del tipo `Inventory`.
- Estado real: los tipos están declarados como aliases internos (`type`, no `export type`). El contrato original pedía `PlayerData` exportado; ver [[Tarea-004-Tipos-y-Rutas]]. `--!strict` sigue activo.

> [!tip] Extensión
> Nuevo campo ⇒ añadir aquí + `Reconcile` + [[DataController]] si debe replicarse + actualizar [[Flujo-de-Datos]].

## Relaciones

[[DataService]] · [[OilConfig]] · [[ADR-002-ProfileService]]
