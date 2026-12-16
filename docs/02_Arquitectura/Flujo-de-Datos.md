---
title: Flujo de datos
tags:
  - roblox
  - arquitectura
  - datos
tipo: concepto
actualizado: 2026-12-16
---

# Flujo de datos

## 1. Carga de perfil

```mermaid
sequenceDiagram
    participant P as Player
    participant DS as DataService (Server)
    participant PS as ProfileService
    P->>DS: PlayerAdded
    DS->>PS: LoadProfileAsync("User_<UserId>", "ForceLoad")
    PS-->>DS: Profile / nil
    alt nil
        DS->>P: Kick (seguridad)
    else Profile
        DS->>PS: AddUserId + Reconcile + ListenToRelease
        DS->>DS: profiles[player] = profile
        DS->>DS: data.LastLoginTimestamp = os.time()
    end
```

## 2. Extracción / robo

```mermaid
sequenceDiagram
    participant UI as ProximityPrompt (cliente)
    participant S as OilRigService (servidor)
    participant D as PlayerData
    UI->>S: intención TrySteal(player, target)
    S->>S: distancia <= 12
    S->>S: now - lastStealAt >= 2.5
    S->>D: freeSpace = Max - OilStorageBarrels
    S->>S: amount = min(50, freeSpace, oilStored)
    S->>D: OilStorageBarrels += amount; Inventory.OilBarrels += amount
    S-->>D: oilStored -= amount
```

## 3. Replicación al cliente

`DataService` expone `GetPlayerData(player)`. La UI futura debe leer atributos del jugador; [[DataController]] escucha `Coins`, `OilStorageBarrels`, `MaxStorageCapacity`, `RefineryLevel` y `SecurityTurretsEnabled`.

> [!danger] Never
> El cliente no escribe estos atributos. Si lo hace, es un exploit; el servidor debe ignorarlos siempre.

## Mapa de campos

| `PlayerData` | Tipo | Default | Replicado como atributo |
|---|---|---|---|
| `Coins` | number | 500 | `Coins` |
| `OilStorageBarrels` | number | 0 | `OilStorageBarrels` |
| `MaxStorageCapacity` | number | 500 | `MaxStorageCapacity` |
| `RefineryLevel` | number | 1 | `RefineryLevel` |
| `Inventory` | `{[string]: number}` | `{}` | no (por ahora) |
| `SecurityTurretsEnabled` | boolean | false | `SecurityTurretsEnabled` |
| `GamePassesOwned` | `{[string]: boolean}` | `{}` | no (por ahora) |
| `LastLoginTimestamp` | number | 0 | no |

Ver [[PlayerDataTemplate]], [[DataService]] y [[OilRigService]].
