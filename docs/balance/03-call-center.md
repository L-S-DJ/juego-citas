# 03 · Call center: métricas, matriz y bonos · v0.1 BORRADOR, NO APROBADO

> Fuente: GDD §5 y 04 §3 y §6. Cada día laborable es **una llamada** con **dos decisiones**. El agente trata de "usted".

## 1. Tonos y costo de energía
| Tono | ENERGIA |
|---|---|
| Empatía | −3 |
| Protocolo | −1 |
| Ingenio | −2 |
| Jornada base | −6 |
| Responder mensaje de Barrera | −2 |

## 2. Matriz de efectos (S, R, T) por decisión
S = cliente satisfecho · R = caso resuelto · T = tiempo de atención (más alto = más rápido).
| Tipo | Empatía | Protocolo | Ingenio |
|---|---|---|---|
| Molesto | (+2, +1, −1) | (−1, +2, +1) | (−1, 0, +1) |
| Apurado | (+1, 0, −1) | (0, +2, +1) | (+1, 0, +2) |
| Confundido | (+1, +1, −1) | (0, +2, +1) | (−1, −1, +1) |
| Bromista | (+1, 0, −1) | (−1, +1, +1) | (+2, +1, +1) |
| **Promesa falsa** (4.ª opción, solo Molesto y Apurado) | (+2, −2, +2) | — | — |

Promesa falsa: MENT +1; queja escalada que baja REP −3 dos días después.

## 3. Marcas del día (se suman las dos decisiones)
| Marca | Condición |
|---|---|
| **S ✓** | S total ≥ 1 |
| **R ✓** | R total ≥ 2 |
| **T ✓** | T total ≥ 0 |

| Resultado | Marcas | ENERGIA | ANIMO (resto del día) |
|---|---|---|---|
| **Bueno** | 3 | +5 | Alto si ENERGIA ≥ 60 |
| **Regular** | 2 | 0 | Normal |
| **Malo** | 0 o 1 | −10 extra | Bajo |

## 4. Las 24 parejas (el orden no importa) y su resultado
Se listan las 6 parejas por tipo (4 tipos = 24) con su peso entre las 9 parejas ordenadas de cada tipo (36 en total).

### Molesto
| Pareja | S | R | T | Marcas | Resultado | Pesos (de 9) |
|---|---|---|---|---|---|---|
| Empatía + Empatía | +4 | +2 | −2 | S R | Regular | 1 |
| **Empatía + Protocolo** | +1 | +3 | 0 | S R T | **Bueno** | 2 |
| Empatía + Ingenio | +1 | +1 | 0 | S T | Regular | 2 |
| Protocolo + Protocolo | −2 | +4 | +2 | R T | Regular | 1 |
| Protocolo + Ingenio | −2 | +2 | +2 | R T | Regular | 2 |
| Ingenio + Ingenio | −2 | 0 | +2 | T | Malo | 1 |

### Apurado
| Pareja | S | R | T | Marcas | Resultado | Pesos |
|---|---|---|---|---|---|---|
| Empatía + Empatía | +2 | 0 | −2 | S | Malo | 1 |
| **Empatía + Protocolo** | +1 | +2 | 0 | S R T | **Bueno** | 2 |
| Empatía + Ingenio | +2 | 0 | +1 | S T | Regular | 2 |
| Protocolo + Protocolo | 0 | +4 | +2 | R T | Regular | 1 |
| **Protocolo + Ingenio** | +1 | +2 | +3 | S R T | **Bueno** | 2 |
| Ingenio + Ingenio | +2 | 0 | +4 | S T | Regular | 1 |

### Confundido
| Pareja | S | R | T | Marcas | Resultado | Pesos |
|---|---|---|---|---|---|---|
| Empatía + Empatía | +2 | +2 | −2 | S R | Regular | 1 |
| **Empatía + Protocolo** | +1 | +3 | 0 | S R T | **Bueno** | 2 |
| Empatía + Ingenio | 0 | 0 | 0 | T | Malo | 2 |
| Protocolo + Protocolo | 0 | +4 | +2 | R T | Regular | 1 |
| Protocolo + Ingenio | −1 | +1 | +2 | T | Malo | 2 |
| Ingenio + Ingenio | −2 | −2 | +2 | T | Malo | 1 |

### Bromista
| Pareja | S | R | T | Marcas | Resultado | Pesos |
|---|---|---|---|---|---|---|
| Empatía + Empatía | +2 | 0 | −2 | S | Malo | 1 |
| Empatía + Protocolo | 0 | +1 | 0 | T | Malo | 2 |
| Empatía + Ingenio | +3 | +1 | 0 | S T | Regular | 2 |
| Protocolo + Protocolo | −2 | +2 | +2 | R T | Regular | 1 |
| **Protocolo + Ingenio** | +1 | +2 | +2 | S R T | **Bueno** | 2 |
| **Ingenio + Ingenio** | +4 | +2 | +2 | S R T | **Bueno** | 1 |

### Resumen (36 parejas ordenadas, sin Promesa falsa)
| Tipo | Bueno | Regular | Malo | Regular o mejor |
|---|---|---|---|---|
| Molesto | 2 | 6 | 1 | 89 % |
| Apurado | 4 | 4 | 1 | 89 % |
| Confundido | 2 | 2 | 5 | 44 % |
| Bromista | 3 | 3 | 3 | 67 % |
| **Total (de 36)** | **11 (30.6 %)** | **15 (41.7 %)** | **10 (27.8 %)** | **26 (72.2 %)** |

Cumple las metas del GDD: cada tipo tiene al menos una pareja perfecta y ≥ 40 % de las parejas dan Regular o mejor.
**Alerta de diseño:** Confundido es el tipo más duro (solo 44 % Regular o mejor) y Apurado el más indulgente. Es intencional (Confundido exige claridad), pero se vigila con jugadores.

## 5. Métricas del reporte de Barrera (al cobrar)
| Métrica | Cálculo | Bandas (jug.) |
|---|---|---|
| **SAT %** (satisfechos) | % de días de la quincena con S ✓ | ≥ 80 Excelente · 60–79 Bien · 40–59 Regular · < 40 Mal |
| **RES %** (resueltos) | % de días con R ✓ | ≥ 80 Excelente · 60–79 Bien · 40–59 Regular · < 40 Mal |
| **TMO** (min) | Promedio de `7 − T del día`, acotado a 3–11 | ≤ 5 Excelente · 6–7 Bien · 8–9 Regular · ≥ 10 Mal |
| Días buenos de la quincena | Conteo | Bono de racha si ≥ 7 (candidato 8) |
| Resultado del día | Bueno / Regular / Malo | ENERGIA, ANIMO, REP |

Ejemplos de TMO: T del día +4 → 3 min; T 0 → 7 min; T −2 → 9 min.

## 6. Bonos y sueldo (resumen; detalle en 01-economia.md)
| Concepto | Valor | Condición |
|---|---|---|
| BONO_DESEMPENO | $300 | REP ≥ 60 en el corte |
| BONO_RACHA | $200 | ≥ 7 días Buenos en la quincena |
| Máximo | $500 por quincena · $3,000 en 90 días | |

**Probabilidad de la racha** (quincena de 10 días laborables; p = probabilidad de día Bueno):
| p (jugador) | ≥ 7 de 10 | ≥ 8 de 10 | ≥ 9 de 10 |
|---|---|---|---|
| 0.31 (tonos al azar) | 1 % | 0.2 % | 0 % |
| 0.60 | 38 % | 17 % | 5 % |
| 0.80 (competente) | **88 %** | **68 %** | **38 %** |

(Distribución binomial.) **Propuesta:** subir a **8** para que el competente cobre la racha ≈ 2 de cada 3 quincenas.
Nota: las quincenas tienen de 8 a 11 días laborables (por fines de semana y asuetos). Con 8 días laborables (P6) exigir 7 es casi perfecto: **la racha debe medirse como porcentaje (≥ 70 % de los días laborables de la quincena)**, no como cifra fija. (jug.)

## 7. Reputación (REP)
| Evento | REP |
|---|---|
| Semana con ≥ 4 días Buenos | **+2** |
| Semana con ≥ 3 días Malos | **−2** (propuesta: **−3**, ver README hallazgo B) |
| Semana con 0 días Buenos | 0 (propuesta: **−1**) |
| ESTILO ≥ 60 al cierre de la semana (jug.) | +1 |
| Horas extra, por bloque (máx. +3 por semana) (jug.) | +1 |
| Ignorar mensaje de Barrera | −3 |
| Queja escalada por Promesa falsa | −3 |
| D1-A (Empatía total) / D1-B / D1-C | +10 / +3 / −8 (hist.) |
| D4-C (cancelar ambas, horas extra) | +6 (hist.) |
| D6-A (horas extra) | +8 (hist.) |
| D6 fingir enfermedad, si Barrera se entera | −10 (hist.) |
| D9 Cami: no delata / calla / delata | −10 / 0 / +10 (hist.) |

**Revisiones:** Día 50 y Día 75. **REP < 20 = DESPEDIDO.** Entre revisiones solo se acumula.

### Cálculo de alcanzabilidad de REP
| Perfil | REP al Día 50 | Lectura |
|---|---|---|
| Tonos al azar (p(≥4 Buenos) = 3.3 %, p(≥3 Malos) = 13.5 % por semana) | ≈ 48 | **No se despide** (hallazgo B) |
| Competente, D1-A (p(≥4 Buenos) ≈ 74 % por semana) | ≈ 60 + 7 × 1.5 ≈ **70** | Bono de $300 casi siempre |
| Descuidado deliberado: ignora a Barrera (1 por semana × 7 = −21), tonos al azar (−0.2 por semana), D1-C (−8) | 50 − 8 − 21 − 1 ≈ **20** | Límite: con una semana Mala más, **despedido** |
| Fingir enfermedad (−10) + 3 mensajes ignorados (−9) + D1-C (−8) | **23**; con 2 semanas Malas (−4) queda en **19** | Posible |

### Reglas de calibración para el simulador
1. Despidos: 5–15 % de jugadores competentes · 15–40 % de descuidados (meta GDD §14.3).
2. Si los tonos al azar no llegan a 15 %, aplicar las dos propuestas de README B.
3. REP ≥ 60 debe poder perderse: si el competente nunca baja de 60 después del Día 14, subir el castigo de día Malo.

## 8. Contenido necesario
| Elemento | Cantidad |
|---|---|
| Tipos de cliente | 4 |
| Motivos (cargo duplicado, falla de servicio, tarjeta bloqueada, paquete perdido, cobro de seguro, cancelación) | 6 |
| **Plantillas** | **24** (4 × 6) |
| Puntos de decisión por plantilla | 2 |
| Respuestas por punto | 3 (4 con Promesa falsa) |
| Líneas de reacción por plantilla | ≈ 9 |
| Regla de repetición | El mismo motivo no sale tres días seguidos |
| Días laborables que las usan | 59 (menos las llamadas guionadas: D1, D6, D9-Cami) |
| Rotación media | 59 ÷ 24 ≈ 2.5 usos por plantilla |

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/balance/_indice|balance]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

