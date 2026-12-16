---
title: CentralRig
tags:
  - roblox
  - studio
  - escena
tipo: referencia
actualizado: 2026-12-16
---

# CentralRig

Ruta: `Workspace.CentralRig` · Tipo: `Folder` · Rol: plataforma petrolera neutral central.

## Contenido

| Instancia | Clase | Tamaño | Material | Color |
|---|---|---|---|---|
| `MetalBase` | Part | `40, 2, 40` | `Metal` | Gris oscuro `(55,60,70)` |
| `OilTower` | Part | `8, 30, 8` | `DiamondPlate` | Amarillo cartoon `(255,205,40)` |

`OilTower` está en el centro (`Vector3.new(0,17,0)`) y es el padre de `ExtractPrompt`.

## Prompt

```text
Name:        ExtractPrompt
Class:       ProximityPrompt
ObjectText:  Plataforma Petrolera Neutral
ActionText:  ¡Extraer Petróleo Crudo!
MaxActivationDistance: 12
```

## Comportamiento previsto

El servidor produce 2 barriles/s en `oilStored` ([[OilRigService]]) y el prompt es la intención de extraer. `TrySteal` valida distancia, cooldown y capacidad antes de transferir.

> [!warning] Sin cablear
> El prompt existe pero aún no dispara `TrySteal`. Ver [[Tarea-001-Cablear-Prompts]].

Ver [[Jerarquia-Studio]], [[Refineria-Placeholder]] y [[Gameplay-Loop]].
