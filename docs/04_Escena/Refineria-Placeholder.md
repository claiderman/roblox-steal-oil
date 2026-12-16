---
title: Refinería placeholder
tags:
  - roblox
  - studio
  - escena
tipo: referencia
actualizado: 2026-12-16
---

# Refinería placeholder

Ruta: `Workspace.Bases.PlayerRefinery_Placeholder` · Tipo: `Model` · Rol: plantilla de refinería por jugador.

## Contenido

| Instancia | Clase | Tamaño | Material | Color |
|---|---|---|---|---|
| `TankModule` | Part | `10, 12, 10` | `SmoothPlastic` | Azul brillante `(40,170,255)` |

```text
Name:        StealPrompt
Class:       ProximityPrompt
ObjectText:  Módulo de Tanque
ActionText:  ¡Robar Barriles!
MaxActivationDistance: 12
```

## Comportamiento previsto

Cada jugador tendrá una copia de este modelo bajo `Workspace.Bases`, con su `OwnerUserId` y su stock. Otros jugadores pueden robar; el servidor valida ([[OilRigService]]).

> [!warning] Por hacer
> Falta el spawning por jugador, la propiedad de la base y el cableado del prompt. Ver [[Tarea-001-Cablear-Prompts]] y [[Backlog]].

Los assets definitivos (bidones, trampas, gadgets) irán en `ReplicatedStorage.Assets/{Barrels,Traps,Gadgets}` ([[Jerarquia-Studio]]).
