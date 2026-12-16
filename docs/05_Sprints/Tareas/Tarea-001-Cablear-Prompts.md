---
title: Tarea 001 — Cablear ProximityPrompts
tags:
  - tarea
  - roblox
  - servidor
tipo: tarea
estado: Pendiente
prioridad: Alta
sprint: 2
actualizado: 2026-12-16
---

# Tarea 001 — Cablear ProximityPrompts

## Objetivo

Hacer que `ExtractPrompt` y `StealPrompt` disparen la intención de robo en el servidor.

## Criterios de aceptación

- [ ] Un `Script` en `ServerScriptService` require [[OilRigService]] y llama a `StartProduction()` una sola vez.
- [ ] `Workspace.CentralRig.OilTower.ExtractPrompt.Triggered` llama a `OilRigService.TrySteal(player, OilTower)`.
- [ ] `Workspace.Bases.PlayerRefinery_Placeholder.TankModule.StealPrompt.Triggered` llama a `TrySteal(player, TankModule)`.
- [ ] El servidor sigue validando distancia, cooldown y capacidad; el cliente nunca envía cantidades.
- [ ] Playtest: 2 barriles/s de producción, 50 barriles por prompt, rechazo a distancia > 12 y rechazo por cooldown < 2.5 s.

## Notas

Depende de [[Tarea-004-Tipos-y-Rutas]]: sin la ruta correcta a [[OilConfig]], `require` falla.

Ver [[CentralRig]], [[Refineria-Placeholder]], [[Gameplay-Loop]] y [[Modelo-de-Servidor]].

Volver a [[Sprints]].
