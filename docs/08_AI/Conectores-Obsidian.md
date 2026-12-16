---
title: Conectores oficiales de Obsidian
tags:
  - ia
  - obsidian
  - conectores
tipo: referencia
actualizado: 2026-12-16
---

# Conectores oficiales de Obsidian

Los **Connectors** permiten que un agente lea y escriba el vault manteniendo la propiedad de los datos. Se instalan desde el marketplace/directorio de plugins del agente, o desde `obsidianmd/obsidian-skills`.

## Agentes soportados

Claude, ChatGPT/Codex, Antigravity, Cursor, GitHub Copilot, Grok Bot, Hermes, Kiro, Muse y **OpenCode**, entre otros.

## Skills incluidas

| Skill | Uso en este proyecto |
|---|---|
| `obsidian-markdown` | Notas con wikilinks, callouts y properties ([[Reglas-para-Agentes]]) |
| `obsidian-bases` | Mantener [[Sprints.base]] |
| `json-canvas` | Mantener [[Mapa-Arquitectura.canvas]] |
| `obsidian-cli` | **Sólo con confirmación**: puede gestionar plugins y ejecutar comandos |
| `obsidian-headless` | Sync/publicación sin app de escritorio (no usado) |
| `defuddle` | Extraer markdown de webs (no usado) |
| `knap` | Renderizar plantillas desde JSON/CSV (no usado) |

> [!note] Requisitos
> `obsidian-markdown`, `obsidian-bases` y `json-canvas` sólo describen formatos: funcionan con cualquier agente que lea/escriba archivos. `obsidian-cli` necesita la app de escritorio abierta y el CLI activado.

## Instalación de ejemplo

```shell
# Claude Code
claude plugin marketplace add obsidianmd/obsidian-skills
claude plugin install obsidian@obsidian-skills
claude plugin update obsidian@obsidian-skills
```

Para OpenCode u otros clientes, apuntar al agente a `https://obsidian.md/help/Connectors` o copiar las carpetas de `plugins/obsidian/skills/` a su directorio de skills.

## Privacidad

> [!danger] Leer es exponer
> Los conectores **no envían nada por sí solos**, pero las notas que un agente lee pasan a formar parte de la conversación y son procesadas por el modelo elegido. No apuntarlos a vaults sensibles. Regla 15-16 en [[Reglas-para-Agentes]].

Ver [[Agentes-y-Obsidian]], [[Enlaces-Oficiales]], [[ADR-004-Obsidian-y-AI]].
