---
title: Checklist de verificación
tags:
  - operaciones
  - checklist
tipo: checklist
actualizado: 2026-12-16
---

# Checklist de verificación

Completar **antes** de dar por terminado un turno con cambios de código, notas o Studio.

## Código

- [ ] Todo `.luau` nuevo empieza con `--!strict`.
- [ ] Servidor valida distancia, cooldown, stock y capacidad; cliente sólo intenciones.
- [ ] Atributos del jugador se usan como salida, nunca como verdad de economy.
- [ ] `require` resuelve a rutas reales del DataModel (ver [[Tarea-004-Tipos-y-Rutas]]).
- [ ] Parser/compilador sin errores.

## Studio

- [ ] Jerarquía coincide con [[Jerarquia-Studio]].
- [ ] Prompts con `ObjectText`/`ActionText` correctos ([[CentralRig]], [[Refineria-Placeholder]]).
- [ ] Consola limpia (`get_console_output`).
- [ ] `save_place` ejecutado si hubo cambios en instancias.

## Vault / Obsidian

- [ ] Notas con `title`, `tags`, `tipo`, `actualizado`.
- [ ] Tareas con `estado`, `prioridad`, `sprint` y tag `tarea`.
- [ ] Nota nueva enlazada desde su MOC y desde [[Home]].
- [ ] Wikilinks, no links Markdown internos.
- [ ] [[Sprints.base]] parsea como YAML; [[Mapa-Arquitectura.canvas]] parsea como JSON.

## IA y seguridad

- [ ] `AGENTS.md` y [[Reglas-para-Agentes]] respetados.
- [ ] Sin tokens, API keys, cookies ni datos personales.
- [ ] Sin publicación del place sin permiso.

## Bloqueos activos

> [!warning] No marcado como listo para publicar
> Mientras sigan abiertas [[Tarea-001-Cablear-Prompts]], [[Tarea-002-ProfileService-Real]], [[Tarea-003-Bootstrap-Cliente]] o [[Tarea-004-Tipos-y-Rutas]], el place es **base de desarrollo**, no release.

Volver a [[Operaciones]].
