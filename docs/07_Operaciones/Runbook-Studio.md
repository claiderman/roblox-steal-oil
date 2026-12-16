---
title: Runbook — Studio
tags:
  - operaciones
  - roblox
  - studio
tipo: runbook
actualizado: 2026-12-16
---

# Runbook — Studio

## Objetivo

Verificar el place sin convertir Studio en la fuente de verdad. Fuente: [[ADR-003-Rojo-y-Estructura]].

## Flujo

1. Abrir `roblox-steal-oil.rbxl` en modo edición.
2. Conectar Rojo ([[Runbook-Rojo]]).
3. Comprobar la jerarquía de [[Jerarquia-Studio]]:
   - `ReplicatedStorage.Packages.ProfileService` (placeholder).
   - `ReplicatedStorage.Assets.{Barrels,Traps,Gadgets}`.
   - `Workspace.Bases.PlayerRefinery_Placeholder.TankModule.StealPrompt`.
   - `Workspace.CentralRig.OilTower.ExtractPrompt`.
4. Verificar textos de prompts según [[CentralRig]] y [[Refineria-Placeholder]].
5. Compilar/parsear los `ModuleScript`; revisar consola (`get_console_output`).
6. Probar `require` de [[DataService]] y [[OilConfig]]; [[OilRigService]] aún falla por [[Tarea-004-Tipos-y-Rutas]].
7. Si hubo cambios en instancias: `save_place`.
8. No publicar el place ni subir assets sin permiso ([[AGENTS]]).

## Playtest mínimo (cuando esté cableado)

- Producción: 2 barriles/s en `oilStored`.
- Extracción: máximo 50 barriles por prompt.
- Cooldown: segundo intento antes de 2.5 s ⇒ 0.
- Distancia: fuera de 12 studs ⇒ 0.
- Capacidad: lleno ⇒ 0.
- Doble sesión: kick con aviso de seguridad (requiere [[Tarea-002-ProfileService-Real]]).

## Evidencia

Registrar resultado en [[Sprint-1]] o en la tarea correspondiente de [[Sprints]] y completar [[Checklist-Verificacion]].

Volver a [[Operaciones]].
