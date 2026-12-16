---
title: DataService
tags:
  - roblox
  - servidor
  - datos
tipo: modulo
modulo: src/Server/Services/DataService.luau
actualizado: 2026-12-16
---

# DataService

Código: `src/Server/Services/DataService.luau` · Dueño: servidor · Estado: **implementado, con placeholder**.

## Responsabilidad

Cargar y mantener perfiles ProfileService con **Session Locking**, exponer `GetPlayerData(player)` y `AddCoins(player, amount)`.

## API

| Función | Firma | Retorno |
|---|---|---|
| `LoadProfileAsync` | `(player: Player)` | `Profile?` (interno; conectado a `PlayerAdded`) |
| `ReleaseProfile` | `(player: Player)` | `void` (conectado a `PlayerRemoving`) |
| `GetProfile` | `(player: Player)` | `Profile?` |
| `GetPlayerData` | `(player: Player)` | `PlayerData?` |
| `AddCoins` | `(player: Player, amount: number)` | `number?` (nuevo saldo) |

## Detalles de seguridad

- Store: `ProfileService.GetProfileStore("PlayerData_v1.0", PlayerDataTemplate.Create())`.
- Clave: `"User_" .. player.UserId` → compatible con **RTBF** (ver [[ADR-002-ProfileService]]).
- `profile:AddUserId(player.UserId)` y `profile:Reconcile()`.
- `profile:ListenToRelease(...)` → `onProfileReleased` → `player:Kick("Security notice: ...")` en doble sesión.
- Si `LoadProfileAsync` devuelve `nil`, expulsa al jugador: no se juega sin datos.
- `AddCoins` valida `NaN`/`inf` con `amount == amount and math.abs(amount) < math.huge` y aplica `math.max(0, ...)`.
- `LastLoginTimestamp = os.time()` se escribe fuera de la simulación (correcto).

> [!warning] Bloqueo
> `ReplicatedStorage.Packages.ProfileService` es un **stub sin DataStore**. No persiste entre sesiones. Ver [[Tarea-002-ProfileService-Real]].

## Relaciones

[[PlayerDataTemplate]] · [[Flujo-de-Datos]] · [[ADR-002-ProfileService]] · [[Checklist-Verificacion]]
