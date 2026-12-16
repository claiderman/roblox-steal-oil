---
title: Reglas para agentes
tags:
  - ia
  - obsidian
  - contrato
tipo: reglas
actualizado: 2026-12-16
---

# Reglas para agentes

Espejo legible del contrato en `AGENTS.md`. Si hay conflicto, manda `AGENTS.md`.

## Código y Roblox

1. Todo `.luau` empieza con `--!strict`.
2. Cliente = intención; servidor = verdad. Distancia, cooldown, stock y capacidad se validan en [[OilRigService]].
3. Los atributos del jugador son replicación hacia la UI, nunca entrada de economy ([[DataController]]).
4. `ProfileService` en Studio es placeholder hasta [[Tarea-002-ProfileService-Real]].
5. No activar `Enum.AuthorityMode.Server` sin aprobación humana ([[ADR-001-Arquitectura-Servidor]]).
6. Claves `User_{UserId}` y `ListenToRelease` ([[DataService]]).
7. Antes de escribir APIs de Roblox: skills `rbx-server-authority` / `rbx-docs-search` + `get_best_practices`.

## Obsidian

8. Vault = raíz del repo; `.obsidian/` versionado; ignorar workspace/cache y `.trash/`.
9. Wikilinks (`[[Nota]]`), nunca `[Nota](Nota.md)` internos.
10. Frontmatter obligatorio en `docs/`: `title`, `tags`, `tipo`, `actualizado`. Tareas: `estado`, `prioridad`, `sprint`. `AGENTS.md` y `README.md` son archivos de control, no notas.
11. Nota nueva ⇒ enlace desde su MOC y desde [[Home]].
12. Callouts para bloqueos, `==resaltados==` para decisiones, `mermaid` para diagramas.
13. `.base`: YAML con `filters`, `properties` (`note.campo`), `views`. `.canvas`: JSON Canvas 1.0 con IDs hex de 16 chars.
14. Skills `obsidian-markdown`, `obsidian-bases`, `json-canvas`: seguras. `obsidian-cli`: **sólo con confirmación**.

## Seguridad

15. Sin tokens, API keys, cookies ni datos personales en el vault: se sube a Git.
16. Los conectores no envían nada por sí solos, pero **toda nota leída entra al contexto del modelo**.
17. No publicar el place ni subir assets sin permiso explícito.

## Verificación final

- [ ] `--!strict` y parser/compilador sin errores.
- [ ] Consola de Studio limpia.
- [ ] Notas enlazadas y frontmatter completo.
- [ ] `save_place` si hubo cambios en Studio.
- [ ] [[Checklist-Verificacion]] completa.

Ver [[AI-Context]], [[Conectores-Obsidian]] y [[Prompt-Pack]].
