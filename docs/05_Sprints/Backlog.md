---
title: Backlog
tags:
  - sprints
  - backlog
tipo: backlog
actualizado: 2026-12-16
---

# Backlog

Trabajo pendiente, ordenado por impacto. La vista operativa está en [[Sprints.base]].

## Prioridad alta — bloquea publicación

1. [[Tarea-001-Cablear-Prompts]] — sin esto no existe el bucle de juego.
2. [[Tarea-002-ProfileService-Real]] — el placeholder no persiste datos.
3. [[Tarea-004-Tipos-y-Rutas]] — `OilRigService` apunta a `Shared.OilConfig` pero el módulo está en `Shared.Modules.OilConfig`; además `PlayerData` dejó de estar exportado.
4. [[Tarea-003-Bootstrap-Cliente]] — la UI futura no recibe datos hasta arrancar `DataController`.

## Prioridad media

- Spawner de refinerías por jugador con `OwnerUserId` y stock independiente.
- Replicar `Inventory` y `GamePassesOwned` al cliente de forma segura.
- Consumir `Pumps` de [[OilConfig]] en [[OilRigService]] (rates, bonus y costes).
- Reemplazar placeholders de `ReplicatedStorage.Assets` por modelos reales.
- Añadir tests de playtest con 2+ jugadores para cooldown y doble sesión.

## Prioridad baja

- Archivo `LICENSE` acorde con la declaración MIT del README.
- Monetización (Game Passes, Developer Products, Premium Payouts).
- Medalhas/logros y leaderboards.
- Publicar el place (requiere permiso explícito; ver [[AGENTS]]).

> [!warning] Fuera de alcance
> No activar Server Authority sin aprobación humana. Detalle en [[ADR-001-Arquitectura-Servidor]].

Volver a [[Sprints]].
