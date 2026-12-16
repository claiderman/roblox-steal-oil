---
title: Prompt Pack
tags:
  - ia
  - prompts
tipo: referencia
actualizado: 2026-12-16
---

# Prompt Pack

Prompts reutilizables. Ninguno debe contener secretos ni datos personales.

## Arranque de sesión

```text
Lee AGENTS.md y docs/Home.md. Resume el estado de Sprint-1.md y Backlog.md,
lista los bloqueos abiertos en Sprints.base y dime qué reglas limitan tu trabajo.
No modifiques nada todavía.
```

## Cablear prompts

```text
Cierra Tarea-001-Cablear-Prompts siguiendo Modelo-de-Servidor.md y OilRigService.md.
Edita en disco con Rojo, valida --!strict, verifica consola en Studio con Runbook-Studio.md
y guarda con save_place. Actualiza la tarea en Sprints.base y enlaza la evidencia desde Sprint-1.md.
```

## Nueva decisión

```text
Crea un ADR usando Plantilla-ADR.md para esta decisión. Añade contexto, decisión
en ==resaltado==, consecuencias y alternativas descartadas. Enlázalo desde Decisiones.md
y desde Home.md. Usa actualizado: 2026-12-16.
```

## Nueva nota

```text
Crea la nota en docs/00_Inbox/ con Plantilla-Nota.md, completa title/tags/tipo/actualizado,
muévela a la carpeta correcta, enlázala desde su MOC y desde Home.md. Usa wikilinks.
```

## Verificación final

```text
Ejecuta Checklist-Verificacion.md completa. Reporta cada ítem como OK/FALLO con evidencia.
Si queda algo abierto, crea o actualiza la tarea correspondiente en Sprints.base.
```

## Corrección de versión de Obsidian

```text
Corrige cualquier mención a "Obsidian 2.0": la versión oficial es 1.16.1.
No elimines el contenido; añade el enlace a Agentes-y-Obsidian.md y ADR-004-Obsidian-y-AI.md.
```

Ver [[AI-Context]], [[Herramientas-MCP]] y [[Reglas-para-Agentes]].
