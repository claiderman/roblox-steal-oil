---
title: Arquitectura (MOC)
tags:
  - roblox
  - moc
  - arquitectura
tipo: moc
actualizado: 2026-12-16
---

# Arquitectura (MOC)

Mapa de la arquitectura actual del Sprint 1.

## Capas

| Capa | Ubicación | Responsabilidad | Detalle |
|---|---|---|---|
| Persistencia | [[DataService]] | Perfiles, session locking, coins | Servidor |
| Simulación de economía | [[OilRigService]] | Producción pasiva, validación de robos | Servidor |
| Configuración | [[OilConfig]] · [[PlayerDataTemplate]] | Constantes y forma de datos | Compartido |
| Presentación | [[DataController]] | Escuchar atributos, alimentar UI | Cliente |
| Escena | [[Jerarquia-Studio]] | Parts, folders y prompts | Studio |
| Build | [[Runbook-Rojo]] | `src/` → DataModel | Tooling |

## Notas de arquitectura

- [[Modelo-de-Servidor]] — qué se ejecuta dónde y por qué.
- [[Flujo-de-Datos]] — secuencia de load, robo y replicación.
- [[Mapa-Arquitectura.canvas]] — vista visual.

```mermaid
graph TB
    subgraph Repo["Repo (Rojo)"]
        S[src/Server]
        C[src/Client]
        SH[src/Shared]
    end
    subgraph Studio["DataModel"]
        RS[ReplicatedStorage/Shared + Client + Packages]
        SS[ServerScriptService/Server]
        W[Workspace: CentralRig + Bases]
    end
    S --> SS
    C --> RS
    SH --> RS
    SS --> W
```

## Decisiones

[[ADR-001-Arquitectura-Servidor]] · [[ADR-003-Rojo-y-Estructura]] · [[ADR-002-ProfileService]]
