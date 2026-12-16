---
title: Contexto para agentes de IA
tags:
  - ia
  - contexto
tipo: contexto
actualizado: 2026-12-16
---

# Contexto para agentes de IA

Lean esta nota y `AGENTS.md` antes de tocar código o documentación.

## Resumen ejecutivo

- Proyecto: **🛢️ STEAL THE OIL! [Rig Raid]**, juego competitivo de simulación industrial en Roblox.
- Código: `src/`, `--!strict`, Rojo vía `default.project.json`.
- Servidor: autoritario clásico (`RunService.Heartbeat`), `AuthorityMode = Automatic`.
- Datos: ProfileService con `User_{UserId}`, session locking y RTBF. **Placeholder aún no persistente**.
- Documentación: vault Obsidian en la raíz del repo; [[Home]] es el MOC principal.
- Versión correcta de Obsidian: **1.16.1**, no "2.0". Ver [[Agentes-y-Obsidian]].

## Fuente de verdad

| Pregunta | Responder con |
|---|---|
| ¿Qué código es válido? | `src/` + `default.project.json` |
| ¿Qué pasó en el Sprint 1? | [[Sprint-1]] |
| ¿Qué falta? | [[Backlog]] y [[Sprints.base]] |
| ¿Por qué se decidió? | [[Decisiones]] |
| ¿Cómo verificar? | [[Checklist-Verificacion]] |
| ¿Cómo actuar? | [[Reglas-para-Agentes]] |

## Estado de deuda técnica

> [!warning] No dar por terminado
> [[Tarea-001-Cablear-Prompts]], [[Tarea-002-ProfileService-Real]], [[Tarea-003-Bootstrap-Cliente]] y [[Tarea-004-Tipos-y-Rutas]] siguen abiertas.

## Instrucciones de arranque para un agente

1. Leer `AGENTS.md` y [[Home]].
2. Leer la nota de la subsystem que va a cambiar ([[Arquitectura]], [[Sprint-1]], [[Backlog]]).
3. Editar en disco, nunca en Studio como fuente primaria.
4. Si toca APIs de Roblox: cargar skills `rbx-server-authority` / `rbx-docs-search` y consultar `get_best_practices`.
5. Verificar con [[Checklist-Verificacion]] y guardar el place con `save_place` si hubo cambios en Studio.
6. Escribir la decisión nueva como nota y enlazarla desde su MOC y [[Home]].

Ver [[Prompt-Pack]] y [[Herramientas-MCP]].
