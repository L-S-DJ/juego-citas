# 02 · Tiempo, energía y ánimo · v0.1 BORRADOR, NO APROBADO

> Fuente: GDD §4.3 y §4.4. El transporte vive en 09-transporte.md.

## 1. Bloques por día
| Tipo de día | Cuáles | Trabajo fijo | Bloques libres | Horario |
|---|---|---|---|---|
| Laborable (L) | `DIA mod 7` = 1, 2, 3, 4, 0 (mar–lun), salvo asuetos | 9:00–19:00 | **2** | Noche 1 19:30–22:00 · Noche 2 22:00–00:30 |
| Fin de semana (F) | `DIA mod 7` = 5 (sáb) o 6 (dom) | No | **3** | Mañana 9–13 · Tarde 14–19 · Noche 19:30–00:30 |
| Asueto (A) | Días 31, 32, 72, 84, 85 | No | **3** | Igual que fin de semana |

Nota: el calendario ficticio empieza en martes, así que lunes = `DIA mod 7` 0.

### Totales
| Acto | Días | Días de 3 bloques | Días de 2 bloques | **Bloques libres** |
|---|---|---|---|---|
| 1 | 1–30 | 8 | 22 | **68** |
| 2 | 31–60 | 10 (8 F + 2 A) | 20 | **70** |
| 3 | 61–90 | 13 (10 F + 3 A) | 17 | **73** |
| **Total** | 90 | **31** | **59** | **211** |

Verificación: 31 × 3 + 59 × 2 = 93 + 118 = **211**. ≈ 16 por semana.

## 2. Acciones del hub
| Acción | Bloques | ENERGIA | Dinero | AFI | Límite |
|---|---|---|---|---|---|
| Cita libre | 1 | −10 | según lugar | 0 a +9 | Saturación semanal (04 §3) |
| Cita con Chela | 1 | −10 | según lugar | CHELA_AFI | Solo fin de semana |
| Llamada nocturna (Amiga o más) | 1 | −5 | $0 | +3 (+2 con ANIMO ≥ Normal) | Máx. 2 por semana por chica |
| Llamada entrante contestada | 0 | −3 | $0 | +2 | |
| Mensajes | 0 | 0 | $0 | +1 | 1 al día, +3 por semana por chica |
| Responder a Barrera | 0 | −2 | $0 | — | |
| Cambio de turno con Cami (6–7 p. m.) | 0 | −3 | $0 | +2 | Máx. 2 por semana; cuenta como encuentro |
| Compra en tienda física | 1 | 0 | precio | — | Probador con consejo |
| Compra en línea | 0 | 0 | precio + $40 | — | Regalos: 1 día; ropa: 2 días |
| Descansar | 1 | **+25** | $0 | — | |
| Horas extra | 1 | −12 | **+$350** | — | Máx. 1 por día y 4 por semana |
| Chamba (solo DESPEDIDO) | 1 | −12 | +≈ $350 | — | Cuenta para EMPLEO_TEMP |
| Visitar a papá | 1 | −5 | $0 | — | |
| Caminar o quedarse en casa | 1 | **+5** | $0 | — | Opción por defecto sin costo |

## 3. Energía
| Evento | ENERGIA |
|---|---|
| Jornada laboral (base) | −6 |
| Tono Empatía / Protocolo / Ingenio (por decisión) | −3 / −1 / −2 |
| Jornada promedio (6 + 2 decisiones de promedio 2) | **≈ −10** |
| Día Bueno | +5 |
| Día Malo | −10 extra (en la noche) |
| Dormir (plan de comida Austero / Normal / Bueno) | +17 / +20 / +23 |
| Viaje largo (> 50 min) | −5 |
| Trayecto de 31–50 min | −3 |
| Caminar al trabajo (por trayecto de > 25 min) | −3 |
| Día de Muertos, quedarse en casa (D8) | +20 |
| D4 (doble agenda) | −30 total (hist.) |
| D6-A (horas extra hasta las 11) | −25 |
| Colapso (ENERGIA = 0) | Siguiente bloque = descanso forzado (+25); cita pendiente cancelada, AFI −3 |

## 4. Equilibrio energético semanal
Fórmula (semana de 7 días, 16 bloques libres):
`Δ semanal = 7 × sueño(+20) − 5 × jornada(10) − 10 × citas − 5 × llamadas − 12 × horas extra + 25 × descansos + 5 × caminatas`
Es decir: `Δ = +90 + (efecto de los 16 bloques)`. No incluye ±5 / −10 por resultado del día.

| Plan semanal (16 bloques) | Efecto de los bloques | Δ semanal | Lectura |
|---|---|---|---|
| **Enfocado:** 4 citas, 2 llamadas, 1 descanso, 9 caminatas | −40 −10 +25 +45 = +20 | **+110** (sube al tope 100) | Sobra energía |
| **Repartido:** 8 citas, 3 llamadas, 2 descansos, 3 compras | −80 −15 +50 = −45 | **+45** | Cómodo |
| **Ocupado con extras:** 8 citas, 4 horas extra, 2 descansos, 2 compras | −80 −48 +50 = −78 | **+12** | Equilibrado |
| **Máximo con 2 descansos:** 14 citas, 2 descansos | −140 +50 = −90 | **0** | Punto de equilibrio |
| **Máximo sin descanso:** 16 citas | −160 | **−70** | Cae a ENERGIA < 30 en ≈ 4 días |

**Decisión:** bastan **2 descansos por semana** para sostener la agenda llena (el GDD decía ≈ 3). El colapso solo aparece en planes de ≥ 15 citas sin descanso o si hay varios días Malos seguidos.
**Meta del simulador:** colapso (ENERGIA = 0) < 1 por partida en jugador normal; ENERGIA < 30 (ánimo Bajo por cansancio) en < 10 % de los bloques de citas.

## 5. Ánimo (se recalcula al iniciar cada bloque libre)
| Estado | Condición | Efecto en citas | Otro efecto |
|---|---|---|---|
| **Alto** | Día Bueno **y** ENERGIA ≥ 60 | AFI **+1** | La llamada de mañana muestra una pista extra |
| **Normal** | Cualquier otro caso | 0 | — |
| **Bajo** | Día Malo **o** ENERGIA < 30 | AFI **−2** | El reporte lo dice con humor |

- El ánimo por **día Malo** dura hasta dormir y no se arrastra al día siguiente.
- El ánimo por ENERGIA < 30 se corrige descansando.

## 6. Distribución estimada de los 211 bloques (meta de validación)
| Uso | Bloques | % |
|---|---|---|
| Eventos fijos | ≈ 28 | 13 % |
| Descanso | ≈ 36 | 17 % |
| Citas libres | ≈ 40 | 19 % |
| Horas extra | ≈ 10 | 5 % |
| Compras | ≈ 10 | 5 % |
| Mensajes y llamadas nocturnas | ≈ 15 | 7 % |
| Resto (caminar, casa, visitar a papá) | ≈ 72 | 34 % |
| **Total** | **211** | 100 % |

Nota (jug.): ≈ 36 descansos es el doble de lo que exige §4 (≈ 26 con 2 por semana). El simulador debe confirmar si los jugadores usan el descanso por comodidad; si no, el excedente pasa a "resto".

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/balance/_indice|balance]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

