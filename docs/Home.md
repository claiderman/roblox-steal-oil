---
title: Home — Steal The Oil (Rig Raid)
tags:
  - roblox
  - moc
tipo: moc
actualizado: 2026-12-16
---

# 🛢️ Home — Steal The Oil! [Rig Raid]

Este es el **segundo cerebro** del proyecto: markdown plano en la raíz del repo, abierto como vault de Obsidian. El código vive en `src/`; aquí vive el *por qué*.

> [!important] Estado
> [[Sprint-1]] está completado y verificado. Los bloqueos activos están en [[Backlog]] y en `[[Sprints.base]]`.

## Entradas rápidas

| Necesito… | Ir a |
|---|---|
| Entender el juego | [[Vision]] · [[Gameplay-Loop]] · [[Glosario]] |
| Entender el código | [[Arquitectura]] · [[Modelo-de-Servidor]] · [[Flujo-de-Datos]] |
| Ver un módulo | [[DataService]] · [[OilRigService]] · [[DataController]] · [[PlayerDataTemplate]] · [[OilConfig]] |
| Ver la escena | [[Jerarquia-Studio]] · [[CentralRig]] · [[Refineria-Placeholder]] |
| Saber qué sigue | [[Sprints]] · [[Sprint-1]] · [[Backlog]] · [[Sprints.base]] |
| Decisiones tomadas | [[Decisiones]] · [[ADR-001-Arquitectura-Servidor]] · [[ADR-002-ProfileService]] · [[ADR-003-Rojo-y-Estructura]] · [[ADR-004-Obsidian-y-AI]] |
| Trabajar con IA | [[AI]] · [[AI-Context]] · [[Reglas-para-Agentes]] · [[Agentes-y-Obsidian]] · [[Conectores-Obsidian]] · [[Prompt-Pack]] · [[Herramientas-MCP]] |
| Operar | [[Operaciones]] · [[Runbook-Rojo]] · [[Runbook-Studio]] · [[Checklist-Verificacion]] |
| Capturar ideas | [[Como-usar-el-Inbox]] |
| Referencias y plantillas | [[Referencias]] · [[Enlaces-Oficiales]] · [[Plantillas]] |

## Mapa visual

![[Mapa-Arquitectura.canvas]]

## Tabla de tareas (Bases)

![[Sprints.base]]

## Flujo de conocimiento

```mermaid
graph LR
    A[src/*.luau] -->|Rojo sync| B[DataModel en Studio]
    B -->|verificación MCP| C[Runbook-Studio]
    C -->|evidencia| D[Sprint-1]
    D -->|decisiones| E[ADRs]
    E -->|reglas| F[AGENTS.md]
    F -->|agentes| A
    D -->|siguiente| G[Backlog]
    G -->|kanban| H[Sprints.base]
```

## Convenciones del vault

- Vault = raíz del repo; configuración en `.obsidian/` versionada.
- Wikilinks (`[[Nota]]`), no links Markdown internos. Alias con `|`.
- Frontmatter obligatorio en `docs/`: `title`, `tags`, `tipo`, `actualizado`. `AGENTS.md` y `README.md` son archivos de control.
- Tareas con `estado`, `prioridad`, `sprint` → alimentan [[Sprints.base]].
- Plantillas en `Plantilla-ADR`, `Plantilla-Sprint`, `Plantilla-Nota`, `Plantilla-Tarea`.
- Reglas completas para agentes: `AGENTS.md` en la raíz y [[Reglas-para-Agentes]].

> [!warning] No es Obsidian 2.0
> No existe release oficial "2.0". La versión real es 1.16.x (9 dic 2026). Detalle y consecuencias en [[ADR-004-Obsidian-y-AI]] y [[Agentes-y-Obsidian]].
