---
title: ADR 001 — Arquitectura de servidor
tags:
  - decisiones
  - roblox
  - server-authority
tipo: adr
estado: Aceptada
actualizado: 2026-12-16
---

# ADR 001 — Arquitectura de servidor

## Contexto

Roblox ofrece un modo **Server Authority** con predicción/rollback (`BindToSimulation`, `AuthorityMode.Server`). Activarlo cambia input, `StreamingEnabled`, signals diferidos, replicación y requiere un entry module de simulación. El place actual tiene `workspace.AuthorityMode == Enum.AuthorityMode.Automatic`.

## Decisión

==Usar servidor autoritario clásico: `RunService.Heartbeat`, validación en servidor y cliente como simple emisor de intenciones.== No activar `Enum.AuthorityMode.Server` sin aprobación humana.

## Consecuencias

- Positivo: implementación simple, sin estado predecido, sin migración de InputActions.
- Positivo: distancia, cooldown, stock y capacidad se validan en [[OilRigService]].
- Negativo: sin predicción local; latencia visible en interacciones.
- Negativo: si el modo cambia, [[Modelo-de-Servidor]] y [[Herramientas-MCP]] deben revisarse por completo.

## Alternativas descartadas

1. Confiar en atributos del cliente para economy — descartado: exploit.
2. Activar Server Authority ya — descartado: alto impacto y sin aprobación.

## Seguimiento

[[Tarea-001-Cablear-Prompts]] · [[Modelo-de-Servidor]] · [[Herramientas-MCP]]

Volver a [[Decisiones]].
