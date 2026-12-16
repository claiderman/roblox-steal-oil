---
title: Modelo de servidor
tags:
  - roblox
  - arquitectura
  - server-authority
tipo: concepto
actualizado: 2026-12-16
---

# Modelo de servidor

## Estado real

`workspace.AuthorityMode == Enum.AuthorityMode.Automatic` → **servidor autoritario clásico**, sin predicción ni rollback.

> [!warning] No confundir
> "Servidor autoritario" (validar en servidor) ≠ "Server Authority" (modo de Roblox con `BindToSimulation`). Aquí hacemos lo primero. Activar lo segundo requiere aprobación: cambia input, `StreamingEnabled`, eventos diferidos y predicción de instancias.

## Dónde corre cada cosa

| Código | Lado | Mechanism | Propósito |
|---|---|---|---|
| [[DataService]] | Servidor | `Players.PlayerAdded` / `PlayerRemoving` | Perfil y coins |
| [[OilRigService]] | Servidor | `RunService.Heartbeat` | Producción pasiva y `TrySteal` |
| `ProximityPrompt.Triggered` | Servidor (pendiente) | Script en Studio | Intención del jugador |
| [[DataController]] | Cliente | `GetAttributeChangedSignal` | Reflejar datos en UI |

## Reglas de confianza

1. El cliente **nunca** envía cantidades, posiciones ni decisiones de economy.
2. Toda request pasa por `TrySteal(player, target)`; el servidor vuelve a calcular distancia (`MAX_INTERACTION_DISTANCE = 12`), cooldown (`2.5 s`), `freeSpace` y `oilStored`.
3. Los atributos del jugador son **salida** (replicación), no entrada de verdad.
4. `os.time()` / `os.clock()` están bien fuera de la simulación; dentro de `BindToSimulation` habría que usar `time()`.

## Si se activa Server Authority más adelante

- [ ] Entry module único `ReplicatedStorage/Simulation` con `Start()` y `BindToSimulation`.
- [ ] Estado cambiante en atributos de instancias predecidas (no en variables Luau ni en `Player`).
- [ ] InputActions bajo `Player/GameplayContext`, nunca `UserInputService` para gameplay.
- [ ] Partículas/sounds/UI fuera de la simulación (renderers).
- [ ] Probes de predicción en playtest con 2+ clientes.

Detalle completo en [[ADR-001-Arquitectura-Servidor]] y [[Herramientas-MCP]].
