---
title: Tarea 004 — Tipos exportados y rutas
tags:
  - tarea
  - roblox
  - tipos
tipo: tarea
estado: Pendiente
prioridad: Alta
sprint: 2
actualizado: 2026-12-16
---

# Tarea 004 — Tipos exportados y rutas

## Objetivo

Corregir dos defectos detectados en la verificación del Sprint 1.

## Criterios de aceptación

- [ ] `src/Shared/Modules/PlayerDataTemplate.luau` expone `export type PlayerData`, `export type Inventory` y `export type GamePassesOwned`.
- [ ] [[DataService]] y [[DataController]] consumen los tipos exportados sin pérdida de información.
- [ ] `OilRigService` requiere `ReplicatedStorage.Shared.Modules.OilConfig` **o** se crea un alias `ReplicatedStorage.Shared.OilConfig` coherente con `default.project.json`.
- [ ] `require` de [[OilRigService]] funciona en Studio sin errores.
- [ ] `PumpDefinition` se exporta o se documenta como tipo interno de [[OilConfig]].

> [!warning] Error actual
> `OilRigService` hace `require(ReplicatedStorage.Shared.OilConfig)`, pero Rojo monta el archivo en `ReplicatedStorage.Shared.Modules.OilConfig`. Ver [[ADR-003-Rojo-y-Estructura]].

Volver a [[Sprints]].
