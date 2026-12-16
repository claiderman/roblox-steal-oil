---
title: Runbook — Rojo
tags:
  - operaciones
  - rojo
tipo: runbook
actualizado: 2026-12-16
---

# Runbook — Rojo

## Objetivo

Mantener `src/` como fuente de verdad y el DataModel como proyección. Configuración en [[ADR-003-Rojo-y-Estructura]].

## Pasos

1. Instalar Rojo y el plugin del Studio.
2. En la raíz del repo: `rojo serve`.
3. En Studio: abrir el plugin Rojo → **Connect**.
4. Confirmar que aparecen:
   - `ServerScriptService.Server.Services`
   - `ReplicatedStorage.Shared.Modules`
   - `ReplicatedStorage.Client.Controllers`
5. Editar archivos `.luau` en disco. Nunca reescribir el módulo desde Studio como fuente primaria.
6. Verificar en Studio que el contenido del `ModuleScript` coincida con el archivo.
7. Si hay conflicto: decidir en disco y volver a sincronizar; no duplicar instancias.

## Mapa vigente

```json
{
  "ServerScriptService.Server": "src/Server",
  "ReplicatedStorage.Shared": "src/Shared",
  "ReplicatedStorage.Client": "src/Client"
}
```

## Problemas comunes

| Síntoma | Causa | Acción |
|---|---|---|
| No aparece `Shared.Modules.OilConfig` | Plugin desconectado | Reconectar y revisar `default.project.json` |
| `require` falla | Ruta distinta a la montada | Ver [[Tarea-004-Tipos-y-Rutas]] |
| Cambios no llegan | `rojo serve` detenido | Reiniciar servicio |

Después de sincronizar, seguir [[Runbook-Studio]] y [[Checklist-Verificacion]].

Volver a [[Operaciones]].
