---
title: ADR 002 — ProfileService
tags:
  - decisiones
  - roblox
  - datos
tipo: adr
estado: Aceptada con deuda
actualizado: 2026-12-16
---

# ADR 002 — ProfileService

## Contexto

El juego necesita persistir inventario, coins y progreso de refinería sin pérdida ni clonación por doble sesión, además de soportar RTBF.

## Decisión

==Usar ProfileService con store `PlayerData_v1.0`, clave `User_{UserId}`, `ForceLoad`, `AddUserId`, `Reconcile` y `ListenToRelease`.== Si la carga falla, el jugador es expulsado.

## Implementación

- [[DataService]] carga perfiles en `PlayerAdded` y libera en `PlayerRemoving`.
- `ListenToRelease` ejecuta `onProfileReleased`, limpia la tabla local y expulsa con:
  `Security notice: your session was opened on another server. Reload the experience to continue with your progress.`
- [[PlayerDataTemplate]] define la forma canónica y `Create()` devuelve copias nuevas.
- `Reconcile` permite añadir campos sin borrar progreso existente.

## Consecuencias

- Positivo: session locking y RTBF desde el primer día.
- Negativo: dependencia de un paquete externo no instalado aún.
- Deuda: `ReplicatedStorage.Packages.ProfileService` es un **placeholder**; no persiste. Ver [[Tarea-002-ProfileService-Real]].

## Seguimiento

[[DataService]] · [[Flujo-de-Datos]] · [[Glosario]]

Volver a [[Decisiones]].
