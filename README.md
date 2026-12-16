# 🛢️ Steal The Oil! [Rig Raid]

[![Luau](https://img.shields.io/badge/Luau-%21strict-blue)](https://luau-lang.org/)
[![Rojo](https://img.shields.io/badge/Rojo-sync-orange)](https://rojo.space/)
[![ProfileService](https://img.shields.io/badge/ProfileService-session%20lock-green)](https://github.com/MadStudioRoblox/ProfileService)
[![Obsidian](https://img.shields.io/badge/second%20brain-Obsidian%201.16-purple)](https://obsidian.md/changelog)

Juego competitivo de simulación industrial para **Roblox Studio**, con código modular en **Luau estricto**, servidor autoritario y persistencia con ProfileService. Estética cartoon/slapstick: trampas, cajas de cartón, bombas y bidones dorados.

> **Segundo cerebro:** la documentación vive en [docs/Home.md](docs/Home.md) y se abre como vault Obsidian apuntando a la raíz del repo. Las reglas para agentes de IA están en [AGENTS.md](AGENTS.md).

---

## Estado actual

**Sprint 1 completado con deuda técnica** — ver [resumen del Sprint 1](docs/05_Sprints/Sprint-1.md) y [backlog](docs/05_Sprints/Backlog.md).

- [x] `default.project.json` + `src/` mapeados para Rojo
- [x] 5 módulos Luau con `--!strict` (validados con parser)
- [x] Jerarquía 3D y prompts creados en `roblox-steal-oil.rbxl`
- [x] Vault Obsidian con Bases, Canvas y contrato para agentes
- [ ] Cablear los `ProximityPrompt` a `OilRigService.TrySteal`
- [ ] Reemplazar el placeholder de ProfileService por el paquete real

---

## Características

- 🛡️ **Persistencia blindada**: ProfileService con *Session Locking*, clave `User_{UserId}` (RTBF) y expulsión por doble sesión.
- 🛢️ **Bucle autoritario**: la plataforma central produce barriles; el robo se valida en servidor (distancia, cooldown, capacidad y stock).
- 🏗️ **Arquitectura modular**: `src/Server`, `src/Client` y `src/Shared` separados y sincronizados por Rojo.
- 💰 **Economía escalable**: preparada para Game Passes, Developer Products y Premium Payouts.
- 🧠 **Documentación agnástica para IA**: wikilinks, Bases y Canvas en texto plano; funciona con OpenCode, Claude, Codex y los conectores oficiales de Obsidian (sin IA integrada en la app).

---

## Estructura

```text
roblox-steal-oil/
├── AGENTS.md                 # Contrato para agentes de IA
├── default.project.json      # Mapeo Rojo → DataModel
├── README.md                 # Este archivo
├── roblox-steal-oil.rbxl     # Place de Studio (guardado)
├── docs/                     # Vault Obsidian (segundo cerebro)
│   ├── Home.md               # MOC principal
│   ├── 01_Proyecto/          # Visión, bucle, glosario
│   ├── 02_Arquitectura/      # Modelo de servidor, flujo de datos, Canvas
│   ├── 03_Sistemas/          # Los 5 módulos documentados
│   ├── 04_Escena/            # Jerarquía y placeholders 3D
│   ├── 05_Sprints/           # Sprint 1, backlog, tareas, Sprints.base
│   ├── 06_Decisiones/        # ADRs
│   ├── 07_Operaciones/       # Runbooks y checklist
│   ├── 08_AI/                # Conectores, reglas, prompts, MCP
│   ├── 09_Referencias/       # Enlaces oficiales
│   └── Plantillas/           # ADR, sprint, nota, tarea
└── src/
    ├── Server/Services/{DataService,OilRigService}.luau
    ├── Client/Controllers/DataController.luau
    └── Shared/Modules/{PlayerDataTemplate,OilConfig}.luau
```

---

## Puesta en marcha

1. Abrir Roblox Studio con `roblox-steal-oil.rbxl`.
2. `rojo serve` en la raíz y conectar el plugin Rojo (sync bidireccional).
3. Editar siempre en `src/`; Studio recibe los cambios por Rojo.
4. Antes de publicar: instalar el ProfileService real en `ReplicatedStorage/Packages` y completar [Tarea-001-Cablear-Prompts](docs/05_Sprints/Tareas/Tarea-001-Cablear-Prompts.md).
5. Abrir Obsidian → *Open folder as vault* → raíz del repo → abrir `docs/Home.md`.

> [!warning] No publicar aún
> El `ProfileService` presente en Studio es un placeholder que **no persiste datos**. Ver [ADR-002-ProfileService](docs/06_Decisiones/ADR-002-ProfileService.md).

---

## Licencia

MIT (según declaración original del proyecto). Falta el archivo `LICENSE`; registrado en [Backlog](docs/05_Sprints/Backlog.md).
