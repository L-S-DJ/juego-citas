# 01 · Economía: sueldo, bonos, gastos y flujo de caja · v0.1 BORRADOR, NO APROBADO

> Moneda: pesos mexicanos. Todo lo marcado **(jug.)** es propuesta de jugabilidad. Fuente: GDD §4.2, 04 §3 y §6, docs/mapas/03.

## 1. Ingresos

### 1.1 Sueldo
| Parámetro | Valor | Cuándo |
|---|---|---|
| SUELDO_QUINCENA (neto) | **$6,800** | Días 14, 29, 44, 59, 74 y 89 (6 cobros) |
| Despedido | $0 | No cobra desde el despido |
| CUOTA_TRAJE | −$800 | Cada quincena **cobrada**, solo si se tomó el crédito del traje (baja DINERO y DEUDA) |
| **Neto con cuota** | **$6,000** | Quincena típica sin bonos |

### 1.2 Bonos por desempeño
| Bono | Monto | Condición | Quién lo paga |
|---|---|---|---|
| BONO_DESEMPENO | **$300** | REP ≥ 60 el día del corte (quincena) | Barrera, en el reporte |
| BONO_RACHA (jug.) | **$200** | ≥ 7 días con resultado Bueno dentro de la quincena (ver hallazgo A del README; candidato a subir a 8) | Barrera |
| Máximo por quincena | **$500** | | |
| Máximo en 6 quincenas | **$3,000** | | |
| Bono por delatar a Cami (D9) | $1,500 | Decisión de D9; AFI −25 con Cami, REP +10 | Barrera |
| Horas extra | **$350** por bloque | Máx. 1 por día y 4 por semana; ENERGIA −12; REP +1 por bloque (máx. +3 por semana) | |
| D6-A (horas extra hasta las 11 p. m.) | **$700** (2 bloques) | ENERGIA −25, REP +8 | hist. |
| D4-C (cancelar ambas citas y hacer horas extra) | $600, REP +6 | | hist. |

### 1.3 Otros ingresos
| Fuente | Monto | Cuándo / condición |
|---|---|---|
| DINERO_INICIAL | $3,000 | Día 1 |
| Chamba (solo DESPEDIDO) | ≈ $350 por bloque | ENERGIA −12; cuenta para EMPLEO_TEMP |
| Aguinaldo | ≈ **$6,000** | Día 80, solo con empleo formal |
| Finiquito | ≈ **$2,000** | Día 80, solo si DESPEDIDO |
| Préstamo de Don Chucho (D7-A) | Solo si DINERO < $3,000 | Entra el dinero indicado y suma **+$4,500 de DEUDA** |

## 2. Egresos

### 2.1 Fijos
| Concepto | Monto | Cuándo |
|---|---|---|
| RENTA | **$4,500** | Días 31 (1 nov) y 61 (1 dic). **Octubre está prepagado** (jug.) |
| COMIDA Austero / Normal / Bueno | **$45 / $70 / $110** por día | Cada amanecer; por defecto Normal |
| TRASLADO_TRABAJO (jug.) | **$12 por día laborable** (ida y vuelta, $6 por trayecto). Caminar = $0 y ENERGIA −3 por trayecto | Solo en jornada (59 días); no en fines de semana ni asuetos |
| CUOTA_TRAJE | $800 | Ver 1.1 |
| Pago a Beto | Lotes de $500 | Cuando el jugador quiera |

### 2.2 Variables
| Concepto | Monto | Fuente de detalle |
|---|---|---|
| Cita Gratis / Económica / Media / Alta | $0 / $150–250 / $400–600 / $900–1,500, más traslado | 04-afinidad §3 y docs/mapas/02 |
| Regalos | $100 a $1,500 | 05-ropa-y-regalos |
| Ropa y accesorios | $120 a $4,500 | 05-ropa-y-regalos |
| Envío en línea | $40 por pedido | Regalos al día siguiente; ropa en 2 días |
| Traslados fuera del trabajo | Metro $5, Metrobús $6, camión $8, taxi $70–450 | 09-transporte |
| Ayuda a la sastrería | $3,000 en D7-A y $3,000 en D16-A (típico) | hist. |
| Préstamo a Rosy | $3,000 (opcional, D9) | hist. |
| Traje rentado (D9 Valeria) | ≈ $1,200 | hist. |
| D16 (Día 80), hasta 2 opciones | A sastrería $3,000 · B regalo grande $2,500 · C pagar deuda hasta $3,000 · D ropa $2,000 | jug. |

### 2.3 Traje a crédito
| Concepto | Valor |
|---|---|
| Precio de contado | $4,500 (solo si DINERO ≥ $4,500) |
| Crédito | **$6,000** en total (un solo crédito) |
| Sobreprecio | **$1,500** (se muestra en pantalla; sin interés oculto) |
| Cuota | $800 por quincena cobrada |
| Cuotas necesarias para liquidar | 7.5 (con 6 quincenas en el juego quedan **$1,200** por pagar si no se abona más) |

## 3. Deuda al Día 90 (alcanzabilidad de la Ruina)
| Escenario | Cálculo | DEUDA día 90 | ¿Ruina por deuda? (≥ $4,000 **y** DINERO < 0) |
|---|---|---|---|
| Sin crédito, sin préstamo, pagó a Beto | — | $0 | No |
| Sin crédito, sin préstamo, sin pagar a Beto | — | $500 | No |
| Crédito, con empleo, sin préstamo | 500 + 6,000 − 6 × 800 | **$1,700** | No |
| Crédito, despedido el Día 50 (3 cuotas) | 500 + 6,000 − 3 × 800 | **$4,100** | Sí, si DINERO < 0 |
| Crédito + Don Chucho, con empleo | 1,700 + 4,500 | **$6,200** | Sí, si DINERO < 0 |
| Sin crédito + Don Chucho | 500 + 4,500 | **$5,000** | Sí, si DINERO < 0 |
| Crédito + Don Chucho + D16-C ($3,000) | 6,200 − 3,000 | $3,200 | No |

## 4. Costos recurrentes por periodo (calculados del calendario real, ver 06)
| Periodo | Días | Laborables | Comida Normal | Traslado ($12) | Renta | Total fijo |
|---|---|---|---|---|---|---|
| P1 | 1–14 | 10 | $980 | $120 | — | **$1,100** |
| P2 | 15–29 | 11 | $1,050 | $132 | — | **$1,182** |
| P3 | 30–44 | 9 | $1,050 | $108 | $4,500 | **$5,658** |
| P4 | 45–59 | 11 | $1,050 | $132 | — | **$1,182** |
| P5 | 60–74 | 10 | $1,050 | $120 | $4,500 | **$5,670** |
| P6 | 75–89 | 8 | $1,050 | $96 | — | **$1,146** |
| Día 90 | 90 | 0 | $70 | $0 | — | $70 |
| **Total** | 90 | **59** | **$6,300** | **$708** | **$9,000** | **$16,008** |

## 5. Flujo de caja base (sin gastar nada discrecional, crédito del traje, comida Normal, con empleo, **sin bonos**)
| Corte | Cálculo | DINERO |
|---|---|---|
| Día 1 | inicio | $3,000 |
| Día 14 (cobro #1) | 3,000 − 1,100 + 6,800 − 800 | **$7,900** |
| Día 29 (cobro #2) | 7,900 − 1,182 + 6,000 | **$12,718** |
| Día 44 (cobro #3) | 12,718 − 5,658 + 6,000 | **$13,060** |
| Día 59 (cobro #4) | 13,060 − 1,182 + 6,000 | **$17,878** |
| Día 74 (cobro #5) | 17,878 − 5,670 + 6,000 | **$18,208** |
| Día 80 (aguinaldo) | + 6,000 | $24,208 (antes del cobro #6) |
| Día 89 (cobro #6) | 18,208 − 1,146 + 6,000 + 6,000 | **$29,062** |
| Día 90 | − 70 | **$28,992** |

**Lectura:** el **disponible discrecional base es ≈ $29,000** (sin bonos). Con los 6 bonos de $500 sube a ≈ $32,000. El GDD estimaba $30,460.
**Punto de presión:** en el Día 31 la renta ($4,500) cae con ≈ $9,000–12,000 acumulados: quien gastó casi todo en octubre queda cerca de $0 (sin penalización, solo se bloquean compras).

## 6. Presupuesto de referencia (perfil medio, con bonos de un jugador normal ≈ $1,500)
| Concepto | Monto |
|---|---|
| Disponible discrecional (base $29,000 + bonos $1,500) | **≈ $30,500** |
| Deseo: 35 citas × $300 | $10,500 |
| Deseo: 8 regalos × $450 | $3,600 |
| Deseo: ropa | $6,000 |
| Deseo: sastrería D7 + D16 | $6,000 |
| Deseo: regalo grande D16 | $2,500 |
| Deseo: ropa D16 | $2,000 |
| Deseo: préstamo a Rosy | $3,000 |
| **Deseo total** | **$33,600** |
| **Cobertura** | **≈ 91 %** (meta 80–90 %; ligeramente alta, ver nota) |

Nota: con los bonos máximos ($32,000) la cobertura sube a ≈ 95 %. Si el simulador confirma > 90 %, se sube el costo de la renta de diciembre a $5,000 o se reduce el aguinaldo a $5,000 **(candidatos, no aplicados)**.

## 7. Parámetros exportables (CSV)
`SUELDO_QUINCENA=6800; CUOTA_TRAJE=800; BONO_DESEMPENO=300; BONO_RACHA=200; RACHA_DIAS=7; REP_BONO=60; RENTA=4500; COMIDA_AUSTERO=45; COMIDA_NORMAL=70; COMIDA_BUENO=110; TRASLADO_TRABAJO=12; HORA_EXTRA=350; AGUINALDO=6000; FINIQUITO=2000; CREDITO_TRAJE=6000; TRAJE_CONTADO=4500; ENVIO=40`

## Enlaces
- [[juego-citas/docs/balance/03-call-center|Call center]]

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/balance/_indice|balance]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

