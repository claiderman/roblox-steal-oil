---
title: ADR 003 — Rojo y estructura de código
tags:
  - decisiones
  - roblox
  - rojo
tipo: adr
estado: Aceptada con defecto
actualizado: 2026-12-16
---

# ADR 003 — Rojo y estructura de código

## Contexto

Studio guarda el place binario; el repo necesita código revisable, diffable y automatizable.

## Decisión

==El código fuente vive en `src/` y `default.project.json` es el único mapa hacia el DataModel.== Studio es una proyección, no la fuente primaria.

Mapa acordado:

| DataModel | Disco |
|---|---|
| `ServerScriptService.Server` | `src/Server` |
| `ReplicatedStorage.Shared` | `src/Shared` |
| `ReplicatedStorage.Client` | `src/Client` |

## Consecuencias

- Positivo: `git diff` legible, `--!strict` versionado, CI posible.
- Positivo: separación clara servidor / compartido / cliente.
- Negativo: requiere `rojo serve` activo para ver cambios en Studio. Ver [[Runbook-Rojo]].
- Defecto actual: `OilRigService` require `ReplicatedStorage.Shared.OilConfig`, pero el módulo se monta en `ReplicatedStorage.Shared.Modules.OilConfig`. Ver [[Tarea-004-Tipos-y-Rutas]].

## Seguimiento

[[Arquitectura]] · [[Jerarquia-Studio]] · [[Plantillas]]

Volver a [[Decisiones]].
