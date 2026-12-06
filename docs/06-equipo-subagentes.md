# Equipo de subagentes y flujo de trabajo

> Subagentes definidos en .claude/agents/. Gea (OpenClaw) los orquesta con opc-claude. Cada uno trabaja en sus propios archivos; no se pisan.
> Nombres de sesión y modelo por subagente: ver docs/07-sesiones-modelos.md.

## Tabla de roles

| Subagente | Archivo principal | Carpeta | Qué produce |
|---|---|---|---|
| historia | docs/00-historia.md | docs/historia/ | Biblia narrativa: premisa, personajes, ramas, diálogos, finales |
| juez-historia | (solo revisa) | docs/revisiones/ | Veredicto y correcciones de la historia |
| jugabilidad | docs/01-diseno-juego.md | docs/balance/ | GDD y tablas de balance |
| diseno | (nuevos) | docs/diseno/ | Dirección de arte, UI/UX, fichas visuales |
| mapas | (nuevos) | docs/mapas/ | Escenarios y ubicaciones de la CDMX |
| marketing | docs/02-marketing.md | docs/marketing/ | Plan de marketing y ficha de Steam |

## Flujo de trabajo

1. **historia** escribe la biblia narrativa (docs/00-historia.md y docs/historia/).
2. **juez-historia** la revisa y escribe el veredicto en docs/revisiones/. Si pide cambios, historia los aplica y se repite el paso 2.
3. Con la historia aprobada, avanzan en paralelo (una tarea a la vez por subagente):
   - **jugabilidad** escribe el GDD y el balance.
   - **diseno** define arte y UI.
   - **mapas** define escenarios y rutas de la CDMX.
4. **marketing** trabaja el plan y la ficha de Steam cuando haya material visible (prototipo, arte).
5. Gea verifica el resultado de cada tarea y reporta a Leonardo.

## Cómo despachar (ejemplos)

Todas las llamadas van por el wrapper opc-claude, que ya reporta al panel cerebros y usa la sesión de Claude Code con el harness.

- Historia:
  opc-claude juego-citas --write -- "Usa el subagente historia para escribir la biblia narrativa a partir de docs/00-historia.md"
- Juez:
  opc-claude juego-citas --write -- "Usa el subagente juez-historia para revisar docs/00-historia.md y escribir el veredicto"
- Jugabilidad:
  opc-claude juego-citas --write -- "Usa el subagente jugabilidad para desarrollar docs/01-diseno-juego.md y las tablas de balance"
- Diseño:
  opc-claude juego-citas --write -- "Usa el subagente diseno para definir la dirección de arte y la UI"
- Mapas:
  opc-claude juego-citas --write -- "Usa el subagente mapas para diseñar los escenarios y rutas de la CDMX"
- Marketing:
  opc-claude juego-citas --write -- "Usa el subagente marketing para desarrollar docs/02-marketing.md"

## Reglas
- Sin --write, el subagente trabaja en modo plan (solo lectura); con --write puede editar.
- Una tarea a la vez por subagente.
- Modelo sonnet por defecto; para pasadas difíciles (historia o juicio) se puede despachar con opus.
- Nada se publica ni se sube a Steam sin aprobación de Leonardo.
- No guardar secretos ni tokens en ningún archivo.

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/_indice|docs]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

