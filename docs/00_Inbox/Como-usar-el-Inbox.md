---
title: Cómo usar el Inbox
tags:
  - obsidian
  - workflow
tipo: guia
actualizado: 2026-12-16
---

# Cómo usar el Inbox

`docs/00_Inbox/` es el **punto de captura**. Los agentes crean notas nuevas aquí por defecto (`app.json` → `newFileLocation: folder`).

## Regla de oro

> [!tip] Captura rápida, procesado después
> Escribir en el Inbox no significa que la nota esté terminada. Toda nota debe salir del Inbox en el mismo turno o en el siguiente.

## Flujo

1. Capturar idea, bug o hallazgo con [[Plantilla-Nota]] (o `Plantilla-Tarea` si es accionable).
2. Añadir `tags` y `tipo` en el frontmatter.
3. Decidir su destino:
   - Decisión de arquitectura → `Plantilla-ADR` en `06_Decisiones/`.
   - Trabajo pendiente → `Plantilla-Tarea` en `05_Sprints/Tareas/`.
   - Conocimiento estable → MOC padre (`01_Proyecto`, `02_Arquitectura`, `03_Sistemas`, etc.).
4. Enlazar desde [[Home]] y desde el MOC padre. Borrar la nota del Inbox o moverla.

## Chequeo semanal

- [ ] No quedan notas sin `title`, `tags`, `tipo`, `actualizado`.
- [ ] Ninguna nota huérfana (sin backlinks desde un MOC).
- [ ] Las tareas nuevas aparecen en [[Sprints.base]].

Ver también [[Checklist-Verificacion]] y [[Reglas-para-Agentes]].
