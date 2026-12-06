# Sesiones de Claude Code y modelos · El Dandy

> Convención de Leonardo: cada sesión se llama **OPC-CITAS-<SUBAGENTE>-<LO QUE SE ENCARGA>**.
> Modelo: **Sonnet** (el más ligero disponible). El alias "haiku" ya no existe en esta versión; "fable" (Fable 5.2, aún más ligero) requiere créditos de uso que la cuenta no tiene activados (error 429). Si Leonardo los activa, se cambia a fable.

## Convención de nombre
OPC-CITAS-<SUBAGENTE>-<TAREA>

- OPC-CITAS-HISTORIA-BIBLIA
- OPC-CITAS-JUEZ-HISTORIA-REVISION
- OPC-CITAS-JUGABILIDAD-GDD
- OPC-CITAS-DISENO-ARTE
- OPC-CITAS-MAPAS-ESCENARIOS
- OPC-CITAS-MARKETING-PLAN

## Sesiones creadas (ya aparecen en /resume)

| Sesión | ID | Modelo usado |
|---|---|---|
| OPC-CITAS-HISTORIA-BIBLIA | 85bda271 | claude-sonnet-5-5 |
| OPC-CITAS-JUEZ-HISTORIA-REVISION | 7509601d | claude-sonnet-5-5 |
| OPC-CITAS-JUGABILIDAD-GDD | 1949d4ca | claude-sonnet-5-5 |
| OPC-CITAS-DISENO-ARTE | ae25b6ce | claude-sonnet-5-5 |
| OPC-CITAS-MAPAS-ESCENARIOS | f6f07d0d | claude-sonnet-5-5 |
| OPC-CITAS-MARKETING-PLAN | 29e7dcdb | claude-sonnet-5-5 |

Costo total de la creación: ~USD 0.87 (6 sesiones, 1 turno cada una).

## Cómo se fija
- El modelo queda en cada archivo .claude/agents/<subagente>.md (campo model: sonnet).
- La sesión se crea con: claude.exe --print --output-format json --model sonnet --name "OPC-CITAS-..." --permission-mode plan -- "<prompt>".
- Para continuar la misma tarea: --resume <session_id>.
- Sin --write (plan) es solo lectura; para editar, usar acceptEdits + allowedTools.

## Reglas
- No se publica, paga ni sube nada a Steam sin aprobación de Leonardo.
- Una tarea a la vez por subagente.
- Aún no se escribe código del juego.

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/_indice|docs]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

