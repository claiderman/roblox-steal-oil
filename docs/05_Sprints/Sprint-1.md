---
title: Sprint 1 — Base del proyecto
tags:
  - sprints
  - roblox
  - obsidian
tipo: sprint
sprint: 1
estado: Hecho
actualizado: 2026-12-16
---

# Sprint 1 — Base del proyecto

==Objetivo: dejar el repositorio y el place listos para desarrollar el bucle de robo con servidor autoritario y documentación persistente.==

## Entregables completados

| Entregable | Evidencia |
|---|---|
| `default.project.json` válido | Mapea `ServerScriptService.Server`, `ReplicatedStorage.Shared` y `ReplicatedStorage.Client` |
| 5 módulos Luau con `--!strict` | [[PlayerDataTemplate]], [[OilConfig]], [[DataService]], [[OilRigService]], [[DataController]] |
| Jerarquía en Studio | [[Jerarquia-Studio]], [[CentralRig]], [[Refineria-Placeholder]] |
| Place guardado | `roblox-steal-oil.rbxl` guardado con `save_place` |
| Sin errores de consola | Verificado tras la creación de instancias y módulos |
| Segundo cerebro Obsidian | [[Tarea-005-Documentacion]], [[Home]], [[Sprints.base]], [[Mapa-Arquitectura.canvas]] |
| Contrato para agentes | `AGENTS.md` y [[Reglas-para-Agentes]] |

## Verificación realizada

- JSON de Rojo parseado correctamente.
- `--!strict` presente en los 5 archivos `src/**/*.luau`.
- Módulos compilados/parseados en Studio sin errores.
- Prueba funcional: defaults de `PlayerData` y constantes de `OilConfig`.
- Prompt texts verificados en [[Jerarquia-Studio]].

> [!warning] Deuda técnica detectada
> El sprint entrega la base, pero no el bucle jugable completo. Quedan [[Tarea-001-Cablear-Prompts]], [[Tarea-002-ProfileService-Real]], [[Tarea-003-Bootstrap-Cliente]] y [[Tarea-004-Tipos-y-Rutas]]. No publicar el place hasta cerrarlas.

## Decisiones heredadas

[[ADR-001-Arquitectura-Servidor]] · [[ADR-002-ProfileService]] · [[ADR-003-Rojo-y-Estructura]] · [[ADR-004-Obsidian-y-AI]]

## Siguiente

Continuar en [[Backlog]] con prioridad alta y revisar [[Checklist-Verificacion]] antes de dar por cerrado cualquier cambio.

Volver a [[Sprints]].
