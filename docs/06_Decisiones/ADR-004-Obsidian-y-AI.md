---
title: ADR 004 — Obsidian y AI
tags:
  - decisiones
  - obsidian
  - ia
tipo: adr
estado: Aceptada
actualizado: 2026-12-16
---

# ADR 004 — Obsidian y AI

## Contexto

El usuario pidió "Obsidian 2.0" y documentación para IA. La versión oficial publicada en el changelog es **1.16.1 (9 dic 2026)**; no existe un release oficial "2.0". Las features relevantes (Bases, Canvas, Properties, conectores de IA) ya están en 1.16.x.

> [!warning] No documentar marketing como versión
> Llamar "Obsidian 2.0" al vault sería incorrecto. En su lugar se documenta el comportamiento real de 1.16.x y se explica la diferencia en [[Agentes-y-Obsidian]].

## Decisión

==Vault = raíz del repo, markdown plano, wikilinks, Bases y Canvas; IA externa vía agentes/conectores, no una feature imaginaria de la app.==

- `.obsidian/` versionado; `.obsidian/workspace*`, `.obsidian/cache*` y `.trash/` ignorados.
- `useMarkdownLinks: false`, `newLinkFormat: shortest`.
- `.base` con `filters`, `properties` (`note.campo`) y `views`.
- `.canvas` según JSON Canvas Spec 1.0 (IDs hex de 16 chars).
- Skills de formato (`obsidian-markdown`, `obsidian-bases`, `json-canvas`) seguros; `obsidian-cli` sólo con confirmación.

## Consecuencias

- Positivo: el segundo cerebro viaja con el código y funciona con OpenCode, Claude, Codex, Copilot y conectores oficiales.
- Positivo: `AGENTS.md` da reglas accionables y reduce alucinaciones de versión.
- Negativo: cualquier nota leída entra al contexto del modelo; no poner secretos. Ver [[Reglas-para-Agentes]].

## Referencias

[[Enlaces-Oficiales]] · [[Conectores-Obsidian]] · [[AI-Context]] · [[Tarea-005-Documentacion]]

Volver a [[Decisiones]].
