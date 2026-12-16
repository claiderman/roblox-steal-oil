---
title: Bucle de juego
tags:
  - roblox
  - gameplay
tipo: concepto
actualizado: 2026-12-16
---

# Bucle de juego

```mermaid
graph TD
    A[Unirse] --> B[DataService carga perfil]
    B --> C[Refinería produce barriles]
    C --> D{Decisión del jugador}
    D -->|Extraer en CentralRig| E[TrySteal valida en servidor]
    D -->|Robar refinería ajena| E
    E -->|Válido| F[Sumar a OilStorageBarrels + Inventory]
    E -->|Inválido| G[0 transferido: distancia/cooldown/capacidad]
    F --> H[Vender / usar Coins]
    H --> I[Mejorar RefineryLevel o bomba]
    I --> C
```

## Bucles por tiempo

| Bucle | Periodo | Dueño | Nota |
|---|---|---|---|
| Producción pasiva | 1 s (`COLLECT_INTERVAL`) | [[OilRigService]] | `CentralRigProductionPerSecond = 2` |
| Cooldown de robo | 2.5 s | [[OilRigService]] | `os.clock()` en servidor |
| Persistencia | Eventos `PlayerAdded` / `PlayerRemoving` | [[DataService]] | Session Locking |
| Replicación UI | Al cambiar atributos | [[DataController]] | Solo lectura |

> [!warning] Pendiente
> Los `ProximityPrompt` aún no están cableados a `TrySteal`. Ver [[Tarea-001-Cablear-Prompts]].

## Regla de oro del bucle

> [!danger] Cliente = intención, servidor = verdad
> Un jugador puede pedir "robar" desde cualquier lado; el servidor comprueba distancia real, stock y capacidad antes de modificar `PlayerData`.

Ver [[Modelo-de-Servidor]], [[Flujo-de-Datos]] y [[Glosario]].
