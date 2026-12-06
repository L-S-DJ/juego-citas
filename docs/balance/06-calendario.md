# 06 · Calendario de 90 días · v0.1 BORRADOR, NO APROBADO

> Calendario ficticio sin año. **Día 1 = martes 2 de octubre**; Día 90 = domingo 30 de diciembre; Día 91 = lunes 31 de diciembre (epílogo).
> Día de la semana = `DIA mod 7`: 1 mar · 2 mié · 3 jue · 4 vie · 5 sáb · 6 dom · 0 lun.
> Tipo: **L** laborable (2 bloques libres) · **F** fin de semana (3) · **A** asueto del call center (3).
> Fuente de eventos: GDD §8.2 y docs/historia/04. ★ = autoguardado antes de la decisión. "Q#" = quincena.

## 1. Resumen por acto
| Acto | Días | Fechas | F | A | L | **Bloques libres** | Cobros | Gastos fijos grandes |
|---|---|---|---|---|---|---|---|---|
| 1 | 1–30 | 2 oct – 31 oct | 8 | 0 | 22 | **68** | Q1 (Día 14), Q2 (Día 29) | Ninguno (octubre prepagado) |
| 2 | 31–60 | 1 nov – 30 nov | 8 | 2 | 20 | **70** | Q3 (44), Q4 (59) | Renta Día 31 |
| 3 | 61–90 | 1 dic – 30 dic | 10 | 3 | 17 | **73** | Q5 (74), Q6 (89), aguinaldo (80) | Renta Día 61 |
| **Total** | 90 | | 26 | 5 | 59 | **211** | 6 quincenas + aguinaldo | $9,000 de renta |

Epílogo: Día 91 (31 dic), sin bloques.

## 2. Tabla día por día
| Día | Fecha | Sem | Tipo | Libres | Evento fijo (bloques que ocupa) | Dinero |
|---|---|---|---|---|---|---|
| 1 | 2 oct | mar | L | 2 | D1 llamada de Valeria (0) | +$3,000 inicial |
| 2 | 3 oct | mié | L | 2 | D2 El traje (1) | Crédito $6,000 |
| 3 | 4 oct | jue | L | 2 | Abre D3 (primeros encuentros) | |
| 4 | 5 oct | vie | L | 2 | | |
| 5 | 6 oct | sáb | F | 3 | | |
| 6 | 7 oct | dom | F | 3 | | |
| 7 | 8 oct | lun | L | 2 | | |
| 8 | 9 oct | mar | L | 2 | Café con Valeria (1; cuenta como encuentro) | |
| 9 | 10 oct | mié | L | 2 | | |
| 10 | 11 oct | jue | L | 2 | | |
| 11 | 12 oct | vie | L | 2 | | |
| 12 | 13 oct | sáb | F | 3 | **D4 ★ Doble agenda (2: Tarde y Noche)** | −$10 traslado |
| 13 | 14 oct | dom | F | 3 | | |
| 14 | 15 oct | lun | L | 2 | **Q1** (0) · cierra D3 el Día 14 | +$6,800 −$800 cuota |
| 15 | 16 oct | mar | L | 2 | | |
| 16 | 17 oct | mié | L | 2 | | |
| 17 | 18 oct | jue | L | 2 | | |
| 18 | 19 oct | vie | L | 2 | **D5 Cumpleaños de Lila (1)** | Regalo ×2 |
| 19 | 20 oct | sáb | F | 3 | | |
| 20 | 21 oct | dom | F | 3 | | |
| 21 | 22 oct | lun | L | 2 | | |
| 22 | 23 oct | mar | L | 2 | **D6 Horas extra o cita (1–2)** | +$700 si horas extra |
| 23 | 24 oct | mié | L | 2 | | |
| 24 | 25 oct | jue | L | 2 | | |
| 25 | 26 oct | vie | L | 2 | | |
| 26 | 27 oct | sáb | F | 3 | | |
| 27 | 28 oct | dom | F | 3 | | |
| 28 | 29 oct | lun | L | 2 | | |
| 29 | 30 oct | mar | L | 2 | **Q2** (0) | +$6,800 −$800 |
| 30 | 31 oct | mié | L | 2 | **D7 ★ Don Anselmo** (1; 2 si "Voy para allá") · **cierra ventana ACTIVA** | Sastrería $3,000 (opc.) |
| 31 | 1 nov | jue | **A** | 3 | **D8 ★ Día de Muertos (1–3)** | **−$4,500 renta** |
| 32 | 2 nov | vie | **A** | 3 | D8 ★ (continúa) | |
| 33 | 3 nov | sáb | F | 3 | | |
| 34 | 4 nov | dom | F | 3 | | |
| 35 | 5 nov | lun | L | 2 | | |
| 36 | 6 nov | mar | L | 2 | | |
| 37 | 7 nov | mié | L | 2 | | |
| 38 | 8 nov | jue | L | 2 | | |
| 39 | 9 nov | vie | L | 2 | | |
| 40 | 10 nov | sáb | F | 3 | **D9 ★ Xochimilco con Lila (2, viaje largo)** · cita arreglada con Chela (1) si MENT ≥ 4 o GHOST ≥ 3 | ≈ −$640 |
| 41 | 11 nov | dom | F | 3 | | |
| 42 | 12 nov | lun | L | 2 | **D9 ★ Expo de Dalia (1: Noche 1)** | |
| 43 | 13 nov | mar | L | 2 | | |
| 44 | 14 nov | mié | L | 2 | **D9 ★ Estudio de Rosy, cumpleaños (2)** · **Q3** | +$6,800 −$800 · serenata ×2 |
| 45 | 15 nov | jue | L | 2 | **Se cierra la ruta de las chicas inactivas** | |
| 46 | 16 nov | vie | L | 2 | | |
| 47 | 17 nov | sáb | F | 3 | | |
| 48 | 18 nov | dom | F | 3 | **D9 ★ Cena en Lomas con Valeria (2: Tarde y Noche)** | ≈ −$1,400 (taxi + traje rentado) |
| 49 | 19 nov | lun | L | 2 | | |
| 50 | 20 nov | mar | L | 2 | **D9 ★ Cami + D11 Despidos (1) · Revisión de REP #1** | Si despedido: sin sueldo |
| 51 | 21 nov | mié | L | 2 | | |
| 52 | 22 nov | jue | L | 2 | | |
| 53 | 23 nov | vie | L | 2 | | |
| 54 | 24 nov | sáb | F | 3 | **D10 Chequeo de riesgo (0, automático)** | |
| 55 | 25 nov | dom | F | 3 | **D12 ★ Confesar (1)** si RIESGO = sí | |
| 56 | 26 nov | lun | L | 2 | | |
| 57 | 27 nov | mar | L | 2 | | |
| 58 | 28 nov | mié | L | 2 | | |
| 59 | 29 nov | jue | L | 2 | **Q4** (0) | +$6,800 −$800 |
| 60 | 30 nov | vie | L | 2 | **D13 ★ Capturas (2)** si RIESGO = sí | |
| 61 | 1 dic | sáb | F | 3 | **D14 ★ Ultimátum (1)** · abre D14b (62–76) | **−$4,500 renta** |
| 62 | 2 dic | dom | F | 3 | D14b ★ (2 por chica activa con AFI ≥ 40) | |
| 63 | 3 dic | lun | L | 2 | D14b | |
| 64 | 4 dic | mar | L | 2 | D14b | |
| 65 | 5 dic | mié | L | 2 | D14b | |
| 66 | 6 dic | jue | L | 2 | D14b | |
| 67 | 7 dic | vie | L | 2 | D14b | |
| 68 | 8 dic | sáb | F | 3 | D14b | |
| 69 | 9 dic | dom | F | 3 | D14b | |
| 70 | 10 dic | lun | L | 2 | D14b · **meta: AFI ≥ 75 (enfocada)** | |
| 71 | 11 dic | mar | L | 2 | D14b | |
| 72 | 12 dic | mié | **A** | 3 | **D15 Basílica (2)** · **límite del paso 3 de D14** (avisar por mensaje automático) | |
| 73 | 13 dic | jue | L | 2 | D14b | |
| 74 | 14 dic | vie | L | 2 | **Q5** (0) · D14b | +$6,800 −$800 |
| 75 | 15 dic | sáb | F | 3 | **Revisión de REP #2 (0, automático)** | |
| 76 | 16 dic | dom | F | 3 | **Último día de D14b** | |
| 77 | 17 dic | lun | L | 2 | | |
| 78 | 18 dic | mar | L | 2 | **D15b ★ Posada (2)** si CAMINO = Abierto | |
| 79 | 19 dic | mié | L | 2 | | |
| 80 | 20 dic | jue | L | 2 | **D16 ★ Aguinaldo o finiquito (1)** · hasta 2 opciones | **+$6,000** (o +$2,000 finiquito) |
| 81 | 21 dic | vie | L | 2 | | |
| 82 | 22 dic | sáb | F | 3 | | |
| 83 | 23 dic | dom | F | 3 | | |
| 84 | 24 dic | lun | **A** | 3 | **D17 Nochebuena (1)** | |
| 85 | 25 dic | mar | **A** | 3 | Navidad (asueto) | |
| 86 | 26 dic | mié | L | 2 | | |
| 87 | 27 dic | jue | L | 2 | | |
| 88 | 28 dic | vie | L | 2 | **D18 ★ Elección final (1)**, ventana Días 88–90 | |
| 89 | 29 dic | sáb | F | 3 | **Q6** (0) · D18 (ventana) | +$6,800 −$800 |
| 90 | 30 dic | dom | F | 3 | **Resolución** (cascada del Día 90) · D18 (ventana) | |
| 91 | 31 dic | lun | — | — | **Epílogo** | |

## 3. Ventanas (límite de tiempo para cerrar rutas)
| Ventana | Días | Regla |
|---|---|---|
| D3 primeros encuentros | 3–14 | Abre las rutas; mínimo 1 encuentro por chica deseada |
| ACTIVA_x | 1–30 | ≥ 2 encuentros para ser activa; si no, AFI −2 por semana desde el Día 31 |
| Cierre de rutas inactivas | 45 | La chica inactiva queda como amistad y no puede ser DESTINO |
| Cita arreglada con Chela | ≈ 40 | Si MENT ≥ 4 o GHOST ≥ 3 |
| Chequeo de riesgo | 54 | MENT ≥ 3 y ≥ 3 chicas con AFI ≥ 40 |
| D14 Ultimátum | 61 (obligatorio) | Primer bloque libre del Día 61. Paso 3 ("avisar a las otras") hasta el Día 72 |
| D14b subtramas | 62–76 | Límite para EV3 (EV3 = FALLO bloquea el final Bueno) |
| D15b Posada | 78 | Cierra CAMINO = Abierto |
| D16 Aguinaldo | 80 | Último momento para ayudar a la sastrería; hasta 2 opciones |
| D18 Elección final | 88–90 | Hasta 3 intentos con Chela. Sin respuesta: DESTINO automático |
| Resolución | 90 | Cascada global (Ruina → C → S → chica → Solo) |

## 4. Revisiones y cobros
| Evento | Día | Efecto |
|---|---|---|
| Q1 / Q2 / Q3 / Q4 / Q5 / Q6 | 14 / 29 / 44 / 59 / 74 / 89 | +$6,800 −$800 cuota (solo con empleo; bonos si REP ≥ 60 y racha) |
| Revisión de REP #1 | 50 | REP < 20 = DESPEDIDO; sin sueldo desde entonces (pierde Q4, Q5 y Q6) |
| Revisión de REP #2 | 75 | Igual; pierde Q6 (y Q5 ya cobrada el Día 74) |
| Aguinaldo | 80 | ≈ $6,000 con empleo formal; finiquito ≈ $2,000 si despedido |
| Renta | 31 y 61 | $4,500 cada una |

**Consecuencia de ser despedido el Día 50:** cobra Q1–Q3 (3 × $6,800 = $20,400), pierde Q4–Q6 (−$20,400) y el aguinaldo (−$4,000 netos vs. finiquito), pero deja de pagar la cuota ($2,400 menos). La DEUDA queda en $4,100 (con crédito): ver 01 §3.

## 5. Verificaciones del calendario
| Comprobación | Resultado |
|---|---|
| Sábados | Días 5, 12, 19, 26, 33, 40, 47, 54, 61, 68, 75, 82, 89 (13) |
| Domingos | Días 6, 13, 20, 27, 34, 41, 48, 55, 62, 69, 76, 83, 90 (13) |
| Asuetos (5) | 31 jue, 32 vie, 72 mié, 84 lun, 85 mar |
| Total de días de 3 bloques | 26 + 5 = **31** |
| Total de días de 2 bloques | 90 − 31 = **59** |
| Bloques libres | 31 × 3 + 59 × 2 = **211** |
| Día 12 es sábado (D4) | 12 mod 7 = 5 ✓ |
| Día 40 es sábado (Xochimilco) | 40 mod 7 = 5 ✓ |
| Día 48 es domingo (cena familiar) | 48 mod 7 = 6 ✓ |
| Día 72 es miércoles (12 dic) | 72 mod 7 = 2 ✓ |
| Día 84 es lunes (Nochebuena) | 84 mod 7 = 0 ✓ |
| Las 6 quincenas caen en día laborable (L) | 14 lun, 29 mar, 44 mié, 59 jue, 74 vie ✓; **89 sáb (F)** (se cobra igual) |
| D18 (88–90) cubre vie, sáb y dom | ✓ |

## 6. Bloques fijos vs. libres (estimación)
| Acto | Bloques libres | Ocupados por eventos fijos (aprox.) | Disponibles para decisiones |
|---|---|---|---|
| 1 | 68 | ≈ 9 (D2, D3 ×3, D4 ×2, D5, D6, D7) | ≈ 59 |
| 2 | 70 | ≈ 14 (D8 ×2, D9 ×9, D12, D13 ×2) | ≈ 56 |
| 3 | 73 | ≈ 14 (D14, D14b ×4, D15 ×2, D15b ×2, D16, D17, D18 ×2) | ≈ 59 |
| **Total** | **211** | **≈ 37** | **≈ 174** |

Nota: el GDD §8.4 estimaba ≈ 28 bloques de eventos fijos. Esta cuenta, más detallada (con D14b de 4 chicas), da ≈ 37. Si el simulador confirma la diferencia, se ajusta §8.4 del GDD y el reparto de 02 §6.

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/balance/_indice|balance]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

