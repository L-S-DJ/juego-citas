# 00 · Parámetros globales · v0.1 BORRADOR, NO APROBADO

> Valores iniciales, topes y bandas. Fuente: GDD §4.1 y 04 §1.

## 1. Valores iniciales (Día 1)
| Parámetro | Valor | Origen |
|---|---|---|
| DINERO_INICIAL | $3,000 | hist. |
| DEUDA_INICIAL | $500 (a Beto) | hist. |
| ENERGIA_INICIAL | 80 | hist. |
| REP_INICIAL | 50 | hist. |
| ESTILO_INICIAL | 40 | hist. |
| AFI_INICIAL (cada chica) | 0 | hist. |
| CHELA_AFI_INICIAL | 0 | hist. |
| MENT_INICIAL, GHOST_INICIAL, PAPA_AYUDA_INICIAL | 0 | hist. |
| DIAS_JUEGO | 90 (más epílogo Día 91) | hist. |
| DIA_1 | martes 2 de octubre (calendario ficticio, sin año) | jug. |

## 2. Rangos y topes
| Variable | Mínimo | Máximo | Nota |
|---|---|---|---|
| ENERGIA | 0 | 100 | El tope se aplica al final de cada registro |
| REP | 0 | 100 | Solo se evalúa en los Días 50 y 75 |
| ESTILO | 0 | 100 | Con todo el catálogo da 100 (ver 05 §5) |
| AFI_x | 0 | 100 | Nunca baja de 0 ni pasa de 100 |
| CHELA_AFI | 0 | 100 | |
| PAPA_AYUDA | 0 | 5 | |
| MENT | 0 | sin tope | MENT_HISTORICO no baja nunca |
| DINERO | sin mínimo | sin tope | Puede quedar < 0 **solo** por cargos automáticos |
| REGALOS_ACUM_x | 0 | 30 | Tope de AFI por regalos normales |

## 3. Bandas de ENERGIA y ANIMO
| Banda | Valores | Efecto |
|---|---|---|
| Crítica | 0 | Colapso: siguiente bloque = descanso forzado |
| Baja | 1–29 | ANIMO = Bajo (citas −2 AFI) |
| Media | 30–59 | Sin efecto; D4-B y D15b-B no se cumplen (exigen ≥ 60) |
| Alta | 60–100 | Con día Bueno: ANIMO = Alto (citas +1 AFI) |

## 4. Umbrales clave (los demás viven en cada archivo)
| Umbral | Valor | Dónde se usa |
|---|---|---|
| REP para despedir | < 20 | Revisiones Días 50 y 75 |
| REP para bono | ≥ 60 | Cada quincena |
| AFI "Advertencia" / Malo "Frío" | < 40 | Cascada de final |
| AFI reparación | ≥ 60 | REPARADO |
| AFI final Bueno | ≥ 75 | Cascada de final |
| CHELA_AFI aliada | ≥ 40 | +1 PAPA_AYUDA (una vez) |
| CHELA_AFI final C | ≥ 70 | Final "El taco de la justicia" |
| RIESGO_DESCUBRIR | Día 54: MENT ≥ 3 y ≥ 3 chicas con AFI ≥ 40 | D12, D13 |
| Ruina por deuda | DEUDA ≥ $4,000 y DINERO < 0 el Día 90 | Cascada |
| MENT máximo para Bueno | ≤ 3 | Cascada |
| SASTRERIA | SALVADA ≥ 4, TRASPASADA 2–3, PERDIDA 0–1 | Epílogo y G1/G2/G3 |
| EMPLEO_TEMP | ≥ 4 chambas desde el despido y ≥ 1 en los últimos 14 días | Ruina por despido |
| ACTIVA_x | ≥ 2 encuentros antes del Día 30 | Rutas |

## 5. Reglas globales de seguridad (anti-callejón)
1. Toda decisión tiene una opción sin costo.
2. Ninguna condición de pérdida se evalúa antes del Día 90, salvo DESPEDIDO (Días 50 y 75), que **no** es game over.
3. ENERGIA = 0 provoca colapso, no derrota.

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/balance/_indice|balance]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

