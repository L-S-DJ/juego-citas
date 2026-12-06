# 04 · Afinidad (AFI): etapas, fuentes y alcanzabilidad · v0.1 BORRADOR, NO APROBADO

> Fuente: GDD §4.5, 04 §3 y 05. AFI va de 0 a 100 por chica y nunca baja de 0.

## 1. Etapas y umbrales
| Etapa | AFI | Qué desbloquea | Escena de "momento" |
|---|---|---|---|
| **Conocida** | 0–19 | Encuentros y mensajes | — |
| **Amiga** | **20**–39 | Llamadas nocturnas; en D18 aparece la **advertencia** si se elige a esta chica | Al cruzar 20 |
| **Ligue** | **40**–74 | Subtrama D14b; D18 sin advertencia | Al cruzar 40 |
| **Novia** | **75**–100 | Final Bueno elegible (con EV = OK, EV3 ≠ FALLO, MENT ≤ 3 y no REPARADO) | Al cruzar 75 |

Umbrales que **no** son etapas:
| AFI | Qué significa |
|---|---|
| < 40 | Final Malo "Frío" (si EV ≠ FALLO) |
| ≥ 40 | Cuenta para RIESGO_DESCUBRIR (≥ 3 chicas, Día 54) |
| ≥ 60 | La reparación (DISCULPA, CONFESADA) vale; con < 60 y descubierto va a S |
| ≥ 75 | Final Bueno elegible; R2 exige AFI ≥ 75 y EV = OK |

Cada cruce de etapa dispara una escena breve (0 bloques). Si la AFI baja, no se repite la escena pero sí el cartel de aviso.

## 2. Encuentros y chicas activas
| Regla | Valor |
|---|---|
| Encuentro | Escena presencial (cita libre, evento fijo, cambio de turno de Cami). Mensajes y llamadas **no** cuentan |
| ACTIVA_x = sí | ≥ **2 encuentros** antes del Día 30 (el café del Día 8 cuenta para Valeria) |
| ACTIVA_x = no | AFI −2 por semana desde el Día 31; ruta cerrada el Día 45; solo amistad |

## 3. Fuentes de afinidad

### 3.1 Cita libre
`AFI = base + ropa + lugar + ánimo + taxi` (mínimo 0, máximo 9)
| Componente | Valor |
|---|---|
| **Base** (1.ª cita con la chica en 7 días) | **+3** |
| Base (2.ª cita en 7 días) | +2 |
| Base (3.ª o más en 7 días) | +1 |
| Ropa (atuendo completo, ver 05 §4) | −2 a +2 |
| Lugar (coincide con su "cita ideal") | 0 a +2 |
| Ánimo | Alto +1 · Normal 0 · Bajo −2 |
| Taxi (solo Valeria y Rosy, cita de noche) | +1 |
| **Máximo** | 3 + 2 + 2 + 1 + 1 = **9** |
| Atuendo repetido más de 4 citas seguidas con la misma chica | −1 de ropa |

**Cita típica:** 3 + 1 + 1 + 0 = **≈ 5** (con ropa y lugar medianos). Una cita enfocada bien armada llega a ≈ 7.

### 3.2 Todas las fuentes
| Fuente | AFI | Límite |
|---|---|---|
| Cita libre | 0 a +9 | Saturación de 3.1 |
| Evento fijo (D3–D18) | Ver §4 | No se satura |
| Mensaje atento | +1 | Máx. 1 al día y **+3 por semana** por chica |
| Mensaje breve | 0 | Evita GHOST |
| Mentira cómoda (mensaje) | +1 y MENT +1 | |
| Llamada nocturna (saliente) | **+3** (+2 más si ANIMO ≥ Normal = **5**) | 1 bloque; máx. 2 por semana por chica |
| Llamada entrante contestada | +2 | 0 bloques; ENERGIA −3 |
| Cambio de turno (Cami) | +2 | Máx. 2 por semana |
| **Regalo** | `valor × 3` (−9 a +9) | 1 por chica cada 7 días; **tope acumulado +30** (REGALOS_ACUM_x) |
| Regalo de cumpleaños (Lila Día 18; Rosy Día 44) | `valor × 3 × 2` (hasta +18) | No cuenta para el tope |
| Regalo grande D16-B | `valor × 3` | No cuenta para el tope |
| Descuido (10 días sin contacto) | **−1 por semana** | "Contacto" = encuentro, llamada o mensaje respondido |
| Descuido si ACTIVA_x = no | **−2 por semana** | Desde el Día 31 |
| Mensaje ignorado (24 h) | −1 y GHOST +1 | |
| Colapso de energía (cita cancelada) | −3 | |
| Elección de CAMINO (D14) a las demás | **−15** (−8 si avisa en persona; −20 si por mensaje) | |

## 4. Eventos fijos: valores conocidos (hist. y jug.)
| Evento | Día | AFI | Nota |
|---|---|---|---|
| D1 Valeria (llamada) | 1 | A: **+8** · B: **−5** · C: **+3** | AFI_VAL, piso 0 |
| D3 Primer encuentro | 3–14 | **+5** (jug.) | Con cada chica activa |
| D5 Regalo de cumpleaños (Lila) | 18 | `valor × 3 × 2` | Libro ilustrado = **+18** |
| D8 Día de Muertos | 31–32 | **+8** a la elegida, **−2** a las demás | Una sola chica |
| D9 Evento clave OK | 40–50 | **+15** | FALLO y NEUTRO: ver 04 §3 de historia |
| D9 Cami (despidos) | 50 | No delata: AFI +15 · calla: 0 · delata: **−25** | |
| D14b Subtrama OK | 62–76 | **+8** | |
| D15 Basílica | 72 | **+8** a una sola chica | Rosy canta si va con él |
| D17 Nochebuena | 84 | **+8** a una sola chica | |

## 5. Alcanzabilidad de AFI = 75 (verificación)
### 5.1 Ruta enfocada: D8, D15 y D17 van con la **misma** chica
| Fuente | Lila | Rosy (jug.) | Dalia / Valeria / Cami |
|---|---|---|---|
| D3 primer encuentro | 5 | 5 | 5 |
| Regalo de cumpleaños o regalo normal | **18** (Día 18) | **18** (Día 44, serenata ×2) | 9 (regalo normal) |
| D8 Día de Muertos | 8 | 8 | 8 |
| D9 evento clave OK | 15 | 15 | 15 |
| D14b subtrama OK | 8 | 8 | 8 |
| D15 Basílica | 8 | 8 | 8 |
| D17 Nochebuena | 8 | 8 | 8 |
| **Subtotal fijo** | **70** | **70** | **61** |
| Faltan para 75 | 5 | 5 | 14 |
| Citas libres necesarias (≈ 5 por cita) | **1** | **1** | **3** |

### 5.2 Ruta dividida: D8, D15 y D17 van con otra chica (−24)
| Chica | Subtotal fijo propio | Faltan | Citas libres (≈ 5 c/u) | Dinero (≈ $300 por cita) |
|---|---|---|---|---|
| Lila | 46 | 29 | 6 | ≈ $1,800 |
| Rosy | 46 | 29 | 6 | ≈ $1,800 |
| Dalia / Valeria / Cami | 37 (5 + 9 + 15 + 8) | 38 | 8 | ≈ $2,400 |

Esto responde a 04 §6 ("3 a 8 citas libres para llegar a 75"): el rango real es **1 a 8** según cuántos eventos compartidos gane la chica.

### 5.3 Metas del simulador
| Estrategia | Meta |
|---|---|
| Enfocada en una chica (jugador competente) | AFI ≥ 75 al Día 70 en **≥ 90 %** de las simulaciones |
| Repartida entre 2 chicas | Ambas ≥ 75 **antes de D14 (Día 60)** en ≤ 30 % (ver README hallazgo D) |
| Repartida entre 3 o más | Alguna ≥ 75 en ≤ 15 %; todas ≥ 75 en 0 % |
| Solo mensajes y regalos, sin citas | ≥ 75 en ≤ 10 % |
| Ninguna interacción | AFI = 0 en todas y final Solo |

### 5.4 Hitos de AFI esperados (jugador enfocado; para el simulador)
| Día | AFI mínima esperada | Etapa |
|---|---|---|
| 30 | ≥ 20 | Amiga |
| 45 | ≥ 40 | Ligue |
| 60 | ≥ 60 | Ligue (reparación posible) |
| 70 | ≥ 75 | Novia |

## 6. Costo por punto de AFI (para balancear el dinero)
| Vía | Costo típico | AFI | $ por punto |
|---|---|---|---|
| Mensaje atento | $0 | +1 | $0 |
| Llamada nocturna | $0 (1 bloque) | +3 a +5 | $0 |
| Cita media | ≈ $300 + traslado ≈ $10 | ≈ 5 | ≈ $60 |
| Regalo "mejor receptora" barato (ver 05 §3) | $100–350 | +6 a +9 | **$17–39** |
| Regalo "mejor receptora" caro | $600–1,200 | +9 | $67–133 |
| Regalo errado caro (p. ej. joyería a Cami) | $1,500 | −6 | **pierde dinero y AFI** |

Conclusión: lo más barato por punto son los **regalos baratos bien elegidos** y las **llamadas**; el tope de +30 por regalos impide "comprar el cariño" (coherente con la herida de Rosy). El tiempo (bloques) es el recurso que más limita.

## 7. Chela (chica castigo)
| Elemento | Valor |
|---|---|
| Variable | CHELA_AFI, 0–100, sin etapas ni ACTIVA |
| Aparición | Cita arreglada hacia el Día 40 si MENT ≥ 4 o GHOST ≥ 3; voluntaria cualquier fin de semana |
| Escena 1 (cita a ciegas) | Bien **+15** · mal **−5** |
| Escena 2 (segunda cita) | Se desbloquea con CHELA_AFI ≥ **15** (jug.); bien +15 · mal −5 |
| Escena 3 (cita de rescate) | Se desbloquea con CHELA_AFI ≥ **30** (jug.); bien +15 · mal −5 |
| D14-D | +10 (−5 si la trata mal); CAMINO = Chela si CHELA_AFI ≥ 40 |
| Aliada | CHELA_AFI ≥ **40**: +1 PAPA_AYUDA (una vez) |
| Final C | CHELA_AFI ≥ **70** |
| Regalos baratos | Tacos +9 · café de olla +6 · calcetines estampados (ropa) +2 |

**Cálculo de ruta:** 3 escenas buenas = 45; D14-D = 10; subtotal 55. Faltan 15: **2 tacos (+9 c/u, $300 en total)** → **73 ≥ 70**. La ruta de Chela es la más barata del juego (≈ $300). **Meta:** llegar a 70 en ≥ 70 % de las simulaciones que la buscan.
Si la trata mal pierde ENERGIA, no se cierra la ruta: la cita siempre regresa al calendario.

## 8. Parámetros exportables
`AFI_ETAPA_AMIGA=20; AFI_ETAPA_LIGUE=40; AFI_ETAPA_NOVIA=75; AFI_REPARACION=60; CITA_BASE=3,2,1; CITA_MAX=9; GIFT_MULT=3; GIFT_TOPE=30; GIFT_CUMPLE_MULT=2; MSG_DIA=1; MSG_SEMANA=3; LLAMADA_SEMANA=2; DESCUIDO_DIAS=10; DESCUIDO_SEMANA=1; INACTIVA_SEMANA=2; D14_PENAL=15; ENCUENTROS_ACTIVA=2; CHELA_ALIADA=40; CHELA_FINAL=70`

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/balance/_indice|balance]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

