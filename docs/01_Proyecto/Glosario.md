---
title: Glosario
tags:
  - roblox
  - referencia
tipo: referencia
actualizado: 2026-12-16
---

# Glosario

| Término | Significado en este proyecto | Nota relacionada |
|---|---|---|
| **CentralRig** | Plataforma petrolera neutral en el centro; produce y expone `ExtractPrompt`. | [[CentralRig]] |
| **Barril** | Unidad de petróleo. 50 por interacción (`StealAmountPerPrompt`). | [[OilConfig]] |
| **Refinería** | Base de cada jugador; tanque con `StealPrompt`. | [[Refineria-Placeholder]] |
| **Profile** | Objeto de ProfileService con `.Data`, `:Release()`, `:ListenToRelease()`. | [[DataService]] |
| **Session Locking** | Un perfil sólo puede estar abierto en un servidor; el segundo recibe release y kick. | [[ADR-002-ProfileService]] |
| **Reconcile** | Añade campos nuevos al perfil sin sobrescribir los existentes. | [[PlayerDataTemplate]] |
| **RTBF** | Right To Be Forgotten; clave `User_{UserId}` permite borrado automático. | [[ADR-002-ProfileService]] |
| **Servidor autoritario** | El servidor decide; el cliente nunca modifica economía ni valida sus propias acciones. | [[Modelo-de-Servidor]] |
| **Server Authority** | Modo de Roblox con predicción/rollback. **No activado**; `AuthorityMode = Automatic`. | [[ADR-001-Arquitectura-Servidor]] |
| **Rojo** | Sincroniza `src/` ↔ DataModel mediante `default.project.json`. | [[Runbook-Rojo]] |
| **Vault** | Carpeta de Obsidian; aquí es la raíz del repo. | [[ADR-004-Obsidian-y-AI]] |
| **MOC** | *Map of Content*: nota índice. [[Home]] es el principal. | [[Home]] |
| **Base** | Archivo `.base` de Obsidian: vistas tipo tabla/kanban sobre frontmatter. | [[Sprints.base]] |
| **Canvas** | Archivo `.canvas` (JSON Canvas 1.0): pizarrra de nodos y flechas. | [[Mapa-Arquitectura.canvas]] |
| **Wikilink** | `[[Nota]]`; Obsidian actualiza el enlace al renombrar. | [[Reglas-para-Agentes]] |

> [!note] Convención
> Los nombres con guiones son estables: no renombrar notas sin `alwaysUpdateLinks: true` (ya configurado).
