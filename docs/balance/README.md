# Balance de El Dandy · índice y hallazgos · v0.1 BORRADOR, NO APROBADO

> Autor: subagente jugabilidad. Fecha: 2026-11-29.
> Fuente de los números: GDD v0.3 (docs/01-diseno-juego.md), docs/historia/04, 05 y 08, y docs/mapas/03.
> **Desde que Leonardo apruebe estas tablas, son la fuente de verdad numérica**; el GDD las referencia. Mientras tanto son **valores provisionales**.
> No hay código. Nada se publica sin aprobación de Leonardo.

## Archivos
| Archivo | Contenido | Estado |
|---|---|---|
| 00-parametros-globales.md | Valores iniciales, topes y bandas | Escrito |
| 01-economia.md | Sueldo, bonos, gastos, deuda, flujo de caja por quincena | Escrito |
| 02-tiempo-y-energia.md | Bloques, costos de acción, energía, ánimo | Escrito |
| 03-call-center.md | Matriz S/R/T, las 36 combinaciones, métricas, REP, bonos | Escrito |
| 04-afinidad.md | Etapas, fuentes, saturación, alcanzabilidad | Escrito |
| 05-ropa-y-regalos.md | Precios y valores por chica, AFI por regalo, atuendos mínimos | Escrito |
| 06-calendario.md | Los 90 días (más el 91), uno por uno | Escrito |
| 09-transporte.md | Tarifas, matrices de trayecto y costos de eventos | Escrito |
| 07-finales-y-umbrales.md | Cascada del Día 90 | **Pendiente** |
| 08-simulaciones.md | Perfiles y resultados del simulador | **Pendiente** (requiere el simulador) |

## Convenciones
- Moneda: pesos mexicanos ($). Sin dinero real en el juego.
- Cada tabla marca con **(jug.)** lo propuesto por jugabilidad y con **(hist.)** lo fijado por historia.
- Todo valor está pensado para vivir en un CSV/JSON externo (GDD §12). Los nombres en `MAYÚSCULAS_CON_GUION` son los identificadores de parámetro.

## Cambios que el GDD debe absorber (decididos en estas tablas)
| # | Tema | GDD v0.3 | Balance v0.1 | Motivo |
|---|---|---|---|---|
| 1 | Traslado al trabajo | $6 por día laborable | **$12 por día laborable** (ida y vuelta, $6 por trayecto) | docs/mapas/03 §5 da $60 por semana de 5 días |
| 2 | Traslado total en 90 días | $540 (90 × $6) | **$708** (59 días laborables × $12). Los fines de semana y asuetos no cuestan | Cálculo del calendario real |
| 3 | Disponible discrecional | ≈ $30,460 | **≈ $29,000 sin bonos** y hasta **≈ $32,000 con todos los bonos** | Flujo de caja de 01 §5 |
| 4 | Bonos | ≈ $1,300 esperados | Un jugador competente puede cobrar **hasta $3,000** (ver hallazgo A) | Cálculo de 03 §6 |
| 5 | Descansos por semana | "≈ 3 por semana" | **2 por semana** bastan para sostener 14 citas (02 §4) | Cálculo de energía |

## Hallazgos que requieren decisión (detectados al construir las tablas)
| # | Hallazgo | Gravedad | Propuesta |
|---|---|---|---|
| A | **El bono de racha es muy fácil.** Con 80 % de días Buenos, ≥ 7 de ~10 días se logra en 88 % de las quincenas | Media | Subir el umbral a **8 de ~10** (68 %) o **9** (38 %). Probar en el simulador. Meta: jugador competente cobra la racha en 40–60 % de las quincenas |
| B | **El Despido casi no ocurre por mala llamada.** Con tonos al azar la REP baja ≈ 0.2 por semana y llega al Día 50 en ≈ 48. Para < 20 hacen falta −31 | **Alta** (la meta de 15–40 % de despidos del GDD §14.3 no se cumple) | Despedirse exige **descuido deliberado** (ignorar a Barrera −3, "Fingir enfermedad" −10, coqueteo −8, Promesa falsa −3). Subir el castigo semanal: **≥ 3 Malos = −3** y añadir **"0 Buenos en la semana = −1"**. Validar en el simulador (03 §7) |
| C | **El bono de $300 es alcanzable desde el Día 1.** D1-A da REP +10 → 60 | Baja | Dejarlo: premia la Empatía. Pero la REP debe poder bajar de 60 después |
| D | **Ambas chicas ≥ 75.** La meta "repartida en 2: ambas ≥ 75 en ≤ 30 %" se cumple casi sola por el castigo de D14 (−15 a la no elegida) | Baja | Medirla **antes** de D14 (Día 60) o redefinirla como "ambas ≥ 75 el Día 90" |

## Pendientes para Leonardo
1. Aprobar los valores de 00–06 y 09, o pedir cambios.
2. Decidir los hallazgos A y B (afectan la dificultad del call center).
3. Confirmar las tarifas de transporte vigentes antes de publicar (mapas las marca por verificar).

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/balance/_indice|balance]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

