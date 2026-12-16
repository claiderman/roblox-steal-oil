---
title: Jerarquía en Studio
tags:
  - roblox
  - studio
  - escena
tipo: referencia
actualizado: 2026-12-16
---

# Jerarquía en Studio

Estado verificado en `roblox-steal-oil.rbxl` tras el Sprint 1 (guardado con `save_place`).

```text
ReplicatedStorage
├── Packages
│   └── ProfileService            [ModuleScript]  ⚠️ placeholder
├── Assets
│   ├── Barrels                   [Folder]
│   ├── Traps                     [Folder]
│   └── Gadgets                   [Folder]
├── Shared
│   └── Modules
│       ├── PlayerDataTemplate    [ModuleScript]
│       └── OilConfig             [ModuleScript]
└── Client
    └── Controllers
        └── DataController        [ModuleScript]

ServerScriptService
└── Server
    └── Services
        ├── DataService           [ModuleScript]
        └── OilRigService         [ModuleScript]

Workspace
├── Bases
│   └── PlayerRefinery_Placeholder [Model]
│       └── TankModule            [Part 10,12,10 SmoothPlastic, azul]
│           └── StealPrompt       [ProximityPrompt]
└── CentralRig                    [Folder]
    ├── MetalBase                 [Part 40,2,40 Metal, gris oscuro]
    └── OilTower                  [Part 8,30,8 DiamondPlate, amarillo]
        └── ExtractPrompt         [ProximityPrompt]
```

## Verificación de prompts

| Prompt | Padre | ObjectText | ActionText |
|---|---|---|---|
| `ExtractPrompt` | `OilTower` | `Plataforma Petrolera Neutral` | `¡Extraer Petróleo Crudo!` |
| `StealPrompt` | `TankModule` | `Módulo de Tanque` | `¡Robar Barriles!` |

## Notas

- `Workspace.AuthorityMode = Enum.AuthorityMode.Automatic`.
- Los módulos en Studio son copia de `src/`; Rojo es la fuente de verdad ([[Runbook-Rojo]]).
- Parts ancladas y colores cartoon; aún sin assets reales en `ReplicatedStorage.Assets`.

Ver [[CentralRig]], [[Refineria-Placeholder]] y [[Sprint-1]].
