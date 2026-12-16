---
title: Tarea 003 — Bootstrap del cliente
tags:
  - tarea
  - roblox
  - cliente
tipo: tarea
estado: Pendiente
prioridad: Alta
sprint: 2
actualizado: 2026-12-16
---

# Tarea 003 — Bootstrap del cliente

## Objetivo

Arrancar [[DataController]] desde un `LocalScript` y dejar el camino libre para la UI.

## Criterios de aceptación

- [ ] `LocalScript` (por ejemplo en `StarterPlayerScripts`) hace `require(ReplicatedStorage.Client.Controllers.DataController)` y llama a `Start()`.
- [ ] Los atributos `Coins`, `OilStorageBarrels`, `MaxStorageCapacity`, `RefineryLevel` y `SecurityTurretsEnabled` se reflejan en `DataController.Data`.
- [ ] `OnChanged` se usa sólo para UI; el cliente no escribe atributos ni economía.
- [ ] Sin errores en la consola del cliente.

## Notas

El servidor debe ser quien publique los atributos; hoy [[DataService]] no lo hace todavía, así que esta tarea puede quedar preparada pero sin evidencia visual hasta que se defina la replicación.

Ver [[Flujo-de-Datos]] y [[Modelo-de-Servidor]].

Volver a [[Sprints]].
