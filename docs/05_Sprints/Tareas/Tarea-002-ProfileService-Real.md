---
title: Tarea 002 — ProfileService real
tags:
  - tarea
  - roblox
  - datos
tipo: tarea
estado: Bloqueado
prioridad: Alta
sprint: 2
actualizado: 2026-12-16
---

# Tarea 002 — ProfileService real

## Objetivo

Sustituir el `ModuleScript` temporal en `ReplicatedStorage.Packages.ProfileService` por el paquete real de ProfileService vía Wally/Rojo.

## Criterios de aceptación

- [ ] `wally.toml` incluye `profile-service` y `rojo serve` sincroniza el paquete.
- [ ] [[DataService]] requiere el módulo real sin casts `:: any` innecesarios.
- [ ] `LoadProfileAsync` persiste entre dos sesiones del mismo jugador.
- [ ] `ListenToRelease` expulsa al jugador de la sesión antigua con el aviso de seguridad.
- [ ] Clave `User_{UserId}` y `AddUserId` verificados para RTBF.

## Bloqueo actual

> [!warning] Placeholder
> El módulo actual es un stub sin DataStore y con `ListenToRelease` no-op. Ver [[ADR-002-ProfileService]].

Volver a [[Sprints]].
