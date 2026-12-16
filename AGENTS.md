# AGENTS.md — Contrato para agentes de IA

> Aplica a OpenCode, Claude Code, Codex, Copilot y a los conectores oficiales de Obsidian.
> Lee este archivo y [[docs/Home|Home]] **antes** de tocar código o notas.

## Fuentes de verdad

| Qué | Dónde | Regla |
|---|---|---|
| Código | `src/` + `default.project.json` (Rojo) | Editar en disco, nunca en Studio como fuente primaria |
| Conocimiento | `docs/` (vault Obsidian) | Toda decisión nueva se escribe como nota y se enlaza desde [[docs/Home|Home]] |
| Estado del juego | `roblox-steal-oil.rbxl` | Guardar con `save_place` al terminar cambios en Studio |
| Estado del sprint | [[Sprint-1]], [[Backlog]] | Actualizar al cerrar tareas |

## Reglas Luau / Roblox

1. Todo `.luau` empieza con `--!strict`. Sin excepciones.
2. **Servidor autoritario**: el cliente sólo envía intenciones. Distancia, cooldown, stock y capacidad se validan en el servidor (`[[OilRigService]]`).
3. Nunca confiar en atributos del jugador para decidir economy; los atributos son sólo replicación hacia el cliente (`[[DataController]]`).
4. `ProfileService` en `ReplicatedStorage.Packages.ProfileService` es **placeholder** en Studio mientras no se instale el paquete real. No darlo por persistente.
5. `workspace.AuthorityMode == Automatic` (servidor clásico, sin predicción). No activar `Enum.AuthorityMode.Server` sin aprobación humana: cambia input, streaming y eventos.
6. Usar claves `User_{UserId}` (RTBF) y `ListenToRelease` para doble sesión (`[[DataService]]`).
7. Antes de escribir código que toque APIs de Roblox: cargar skills `rbx-server-authority` / `rbx-docs-search` y consultar `get_best_practices` del MCP.

## Reglas Obsidian (formato 1.16.x)

8. Vault = raíz del repo. `.obsidian/` versionado; ignorar `.obsidian/workspace*`, `.obsidian/cache*`, `.trash/`.
9. Enlaces internos con **wikilinks** (`[[Nota]]`), nunca `[Nota](Nota.md)`. `app.json` usa `useMarkdownLinks: false`, `newLinkFormat: shortest`.
10. Toda nota en `docs/` lleva frontmatter con `title`, `tags`, `tipo` y `actualizado: 2026-12-16`. Las tareas además llevan `estado`, `prioridad`, `sprint` para que `[[Sprints.base]]` las muestre. `AGENTS.md` y `README.md` son archivos de control en la raíz, no notas del vault.
11. Crear nota nueva ⇒ añadir enlace desde su MOC padre y desde [[docs/Home|Home]]; no dejar notas huérfanas.
12. Usar callouts (`> [!warning]`) para bloqueos y `==resaltados==` para decisiones. Diagramas en `mermaid`.
13. `.base` válido = YAML con `filters`, `properties` (`note.campo`), `views`; `.canvas` válido = JSON Canvas Spec 1.0 (`nodes` + `edges`, IDs hex de 16 chars).
14. El skill `obsidian-cli` **no** se usa sin confirmación: puede borrar archivos, instalar plugins y ejecutar JS. Los skills de formato (`obsidian-markdown`, `obsidian-bases`, `json-canvas`) son seguros.

## Seguridad y privacidad

15. No escribir tokens, API keys, cookies ni datos personales en el vault. El vault se sube a Git.
16. Los conectores de IA no envían nada por sí solos, pero **toda nota leída entra al contexto del modelo**. Vault separado para trabajo sensible.
17. No publicar el place ni subir assets a Creator Store sin permiso explícito.

## Antes de dar por terminado un turno

- [ ] `--!strict` en los archivos nuevos.
- [ ] `loadstring`/parser sin errores y consola de Studio limpia.
- [ ] Notas enlazadas desde un MOC y propiedades del frontmatter completas.
- [ ] `save_place` si hubo cambios en Studio.
- [ ] Checklist completo en [[Checklist-Verificacion]].
