---
title: Herramientas MCP y skills
tags:
  - ia
  - mcp
  - roblox
tipo: referencia
actualizado: 2026-12-16
---

# Herramientas MCP y skills

## Roblox Studio

Antes de cualquier tarea de Roblox: `list_roblox_skills` → cargar la skill que aplique → `get_best_practices`. Regla 7 de [[Reglas-para-Agentes]].

| Herramienta | Uso |
|---|---|
| `list_roblox_skills` / `get_roblox_skill` | Descubrir guías vigentes (server authority, docs) |
| `get_best_practices` | Comprobar lo nuevo y lo que reemplaza |
| `inspect_instance` / `query` | Verificar jerarquía y propiedades |
| `execute_luau` | Probar `require`, defaults y textos de prompts |
| `get_console_output` | Confirmar consola limpia ([[Runbook-Studio]]) |
| `save_place` | Guardar `roblox-steal-oil.rbxl` tras cambios en Studio |

> [!warning] Modo actual
> `AuthorityMode = Automatic`. No cambiar a `Enum.AuthorityMode.Server` sin aprobación. Ver [[Modelo-de-Servidor]].

## Obsidian

Usar los skills de formato (`obsidian-markdown`, `obsidian-bases`, `json-canvas`) directamente sobre archivos. `obsidian-cli` sólo con confirmación porque puede borrar archivos, instalar plugins y ejecutar JS. Detalle en [[Conectores-Obsidian]].

## OpenCode / edición local

- Editar `src/` con herramientas de archivos; Studio se sincroniza con Rojo ([[Runbook-Rojo]]).
- No subir el place ni assets a Creator Store sin permiso.
- Registrar decisiones como notas, no sólo en el chat.

## Relación con Server Authority

Si algún día se activa el modo de Roblox, revisar: entry module `ReplicatedStorage/Simulation`, `BindToSimulation`, estado en instancias predecidas, InputActions y renderers. Hoy eso está **fuera de alcance** ([[ADR-001-Arquitectura-Servidor]]).

Ver [[Prompt-Pack]], [[Agentes-y-Obsidian]], [[Enlaces-Oficiales]].
