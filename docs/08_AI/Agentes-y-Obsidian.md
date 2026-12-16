---
title: Agentes y Obsidian (realidad de versión)
tags:
  - ia
  - obsidian
  - versiones
tipo: aclaracion
actualizado: 2026-12-16
---

# Agentes y Obsidian (realidad de versión)

## ¿Existe "Obsidian 2.0"?

No como release oficial. El changelog publicado llega a **1.16.1 (9 diciembre 2026)**. Algunos artículos de terceros usan "2.0" como etiqueta de marketing, pero no es la versión que debe documentarse en este repositorio.

> [!warning] Decisión
> Escribir siempre **Obsidian 1.16.x**. Si el usuario dice "2.0", interpretarlo como "el vault moderno con Bases, Canvas y conectores", no como un número de versión real. Ver [[ADR-004-Obsidian-y-AI]].

## Qué sí existe y usamos

| Feature | Estado en 1.16.x | Uso aquí |
|---|---|---|
| Bases (`.base`) | Core plugin | [[Sprints.base]] |
| Canvas (`.canvas`) | Core plugin | [[Mapa-Arquitectura.canvas]] |
| Properties / frontmatter | Core plugin | Todas las notas |
| Wikilinks | Nativo, con `useMarkdownLinks: false` | Todo el vault |
| Conectores para agentes | Oficiales, via `obsidianmd/obsidian-skills` | [[Conectores-Obsidian]] |
| IA dentro de la app | No es una feature única oficial; hay plugins de comunidad | No requerido |

## Modelo mental correcto

```mermaid
graph LR
    A[Vault markdown en Git] --> B[Obsidian 1.16.x abre la carpeta]
    A --> C[Conector oficial del agente]
    C --> D[OpenCode / Claude / Codex / Copilot]
    D -->|lee y escribe notas| A
    D -->|edita src/ con Rojo| E[Studio]
```

El agente no "usa Obsidian 2.0": usa archivos y skills. El vault queda portable y auditable.

Ver [[Conectores-Obsidian]], [[Reglas-para-Agentes]] y [[Enlaces-Oficiales]].
