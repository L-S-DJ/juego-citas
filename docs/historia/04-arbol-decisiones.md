---
tipo: nota
proyecto: juego-citas
actualizado: 2026-11-30
descripcion: Calendario de 90 días (octubre a diciembre de 2018), variables, árbol de decisiones D1 a D18, DB1 y eventos aleatorios, integrados con deudas, asaltos, Serpiente y romance. Borrador v0.5.
---
# 04 · Calendario, variables y árbol de decisiones · BORRADOR, NO APROBADO (v0.5)

> Cifras = referencia narrativa. Balance real: jugabilidad (docs/balance/). ★ = decisión con autoguardado. **Cada decisión muestra sus variantes de diálogo en [[juego-citas/docs/historia/06-dialogos|06]] (Actos 1–2), [[juego-citas/docs/historia/16-dialogos-acto-3|16]] (Acto 3) y [[juego-citas/docs/historia/15-escenas-pendientes|15]] (escenas sueltas).**
> v0.5: integra 09 a 14 (Beto, deudas, asaltos, call center, Serpiente, romance adulto) y aplica la crítica del 30-nov (C6 a C11, C13, C14, C21, C24, C30, C35, C36, C39, C42).

## 0. Año y fechas
**El juego ocurre en 2018.** Día 1 = **martes 2 de octubre de 2018**; Día 90 = **domingo 30 de diciembre de 2018**; epílogo el 31 de diciembre. Las **quincenas del juego son cada 15 días** (Días 14, 29, 44, 59, 74, 89), no el 15 y el 30 del calendario. La renta se cobra el día 5 de cada mes (Días 35 y 65); **la renta de octubre ya está pagada** (Carmelo empieza con $3,000 libres: no hay sobregiro obligatorio en el inicio). Zafiro corta el día 10 y cobra el día 30 (Días 29, 60 y 90).

## 1. Variables narrativas
| Variable | Rango / inicio | Notas |
|---|---|---|
| EFECTIVO / BANCO | $600 / $2,400 | **DINERO = EFECTIVO + BANCO.** El sueldo ($6,800 por quincena) va al BANCO; las chambas, propinas y préstamos informales llegan en EFECTIVO. El efectivo se pierde en asaltos; el banco, no (ver 10, 11) |
| DINERO | $3,000 | Con DINERO < 0 las compras se bloquean y se ofrecen opciones gratis; solo se evalúa como condición de Ruina el Día 90 |
| ENERGIA | 0–100 / 80 | Trabajo y citas la bajan; descansar la sube |
| ANIMO | 0–100 / 70 | Lo bajan asaltos, cobranza, peleas; lo suben la Serpiente (+5 por ronda), tacos con Beto, pagar deudas (ver 11 §9) |
| REP | 0–100 / 50 | Reputación en el call center. Revisiones **Día 50 y Día 74**: ver DESPEDIDO |
| BARRERA_CONF | 0–100 / 40 | Confianza del jefe. ≥ 50: señal visible; ≥ 60: carta de recomendación el Día 74 y defensa en BA12 (ver 12) |
| BETO_CONF | 0–100 / **50** | Confianza de Beto. ≥ 50: campana y aviso de zonas; ≥ 60: una coartada gratis por semana; ≥ 70: préstamo de emergencia (con ≥ 40 ya hay sofá en Ruina) (ver 09). **Piso 0** |
| BETO_DEUDA | $500 / se ajusta por la apuesta | $300 si ganó la apuesta (D4-B con ENERGIA ≥ 60), $500 sin apuesta, $700 si la perdió. Se paga con DB1 |
| MENT | 0+ / 0 | Mentiras dichas (a chicas, a papá, a Barrera) |
| MENT_HISTORICO | 0+ / 0 | Total acumulado que nunca baja; epílogos y el cierre de la Serpiente |
| GHOST | 0+ / 0 | Mensajes sin responder |
| ESTILO | 0–100 / 40 | +1 por cada $100 en ropa, tope +25 por prenda (ver §7) |
| **DEUDA = DEUDA_TOTAL** | $500 | **Suma de saldos de todos los acreedores, con intereses y moras** (ver 10 §5): Beto, Almacenes Don Baltazar (traje a crédito, $6,000, baja $800 por quincena cobrada), Financiera Zafiro (SALDO_ZAFIRO, crece 4.5 % mensual), Yamero (×1.55), Don Chucho (**+$4,500**, cuota de $750 por quincena) |
| MORA_x | por acreedor | Atraso de ≥ 30 días cuenta como "acreedor en mora" para la Ruina |
| TERMOMETRO | 🟢🟡🟠🔴 | **Verde: DEUDA_TOTAL < $8,000 y sin mora.** Amarillo: $8,000–$11,999 o una cuota atrasada. Naranja: $12,000–$19,999 o mora ≥ 15 días. Rojo: ≥ $20,000 o 2 acreedores en mora ≥ 30 días |
| TANDA / ADELANTO_USADO | sí/no | Tanda de Beto (5 personas, $300 por quincena, cobra $1,500 en su turno); adelanto de Barrera ($1,500 una vez) |
| ASALTOS, SIN_CEL, SIN_TARJETA, SUSTO, RESPALDO_CEL | contador y días | Tope 3 asaltos; ver 11 |
| ACTAS (0–3), ACTA_3 (sí/no), EXTRA_FORZOSO, SERP_RECORD, TORNEO | — | La Serpiente (ver 13) |
| AFI_LILA / AFI_DALIA / AFI_ROSY / AFI_VAL / AFI_CAMI | 0–100 / 0 | Nunca baja de 0 ni pasa de 100 |
| CHELA_AFI | 0–100 / 0 | Afinidad con la chica castigo |
| EV_x, EV3_x | OK / NEUTRO / FALLO | Evento clave (D9) y subtrama (D14b). Por defecto NEUTRO si no se jugó. Una opción **[TRAMPA]** deja EV = NEUTRO |
| EXCL_x | VERDAD / EVASIVA / MENTIRA / NO_PREGUNTADA | Respuesta a "¿hay alguien más?" en ETAPA 3 (06 §11) |
| ETAPA_x (0–5), INTIM_x (NO / CUIDADO / NEUTRA / FRIA / INDISCRETO), PRESION_x, CERRADA_x, INTIM_COUNT, ALCOHOL, EDAD_OK | — | Romance e intimidad (ver 14) |
| ACTIVA_x | sí/no | Activa si hubo ≥ 2 encuentros antes del Día 30 |
| PAPA_AYUDA | **0–5 (piso 0, tope 5)** | Apoyo a la sastrería. Fuentes: D7, D8, D16-A, D17, Chela aliada. Lo restan Don Chucho y las llamadas de cobranza (**piso 0**); puede empeorar después del Día 30 |
| SASTRERIA | derivada | SALVADA si PAPA_AYUDA ≥ 4; TRASPASADA si 2–3; PERDIDA si 0–1 |
| RIESGO_DESCUBRIR | sí/no | Día 54: (MENT ≥ 3 y ≥ 3 chicas con AFI ≥ 40) **o ≥ 2 chicas en ETAPA ≥ 4 (automático)** |
| CONFESADA_x / CONFESO / DESCUBIERTO | sí/no | Confesión parcial, total o descubrimiento |
| DISCULPA_GENERAL / DISCULPA_x | sí/no | Reparación (D13-A, D14-A paso 3) |
| CAMINO | Lila/Dalia/Rosy/Valeria/Cami/Chela/Solo/Abierto/Pendiente | Abierto es temporal: se cierra en la posada (D15b) o en D18 |
| DESPEDIDO | sí/no | REP < 20 en una revisión (**< 15 con la defensa de Barrera, BARRERA_CONF ≥ 60**), **o ACTA_3 = sí antes de la revisión del Día 74**. ACTA_3 **después** del Día 74 = suspensión de 1 quincena, **no** DESPEDIDO |
| EMPLEO_TEMP | sí/no | Despedido que hizo ≥ 4 chambas (≥ 3 con carta de Barrera) y ≥ 1 en los últimos 14 días |

## 2. Calendario de eventos fijos
| Día | Fecha (2018) | Evento |
|---|---|---|
| 1 | mar 2 oct | Prólogo (06 §1) y llamada de Valeria (D1) |
| 2 | mié 3 oct | El traje (D2) |
| 3–14 | oct | Primeros encuentros (D3); Valeria el Día 8; **casi-asalto del tutorial** (Días 5–9) |
| 10 | jue 11 oct | BA4 (folleto) |
| 12 | sáb 13 oct | La apuesta de Beto y la doble agenda (D4) ★ |
| 13 | dom 14 oct | **Comida en Granjas México: DB1 ($500 de Beto)** ★ |
| 14, 29, 44, 59, 74, 89 | quincenas | Sueldo y cuota del traje |
| 18 | jue 19 oct | Cumpleaños de Lila · regalo impulsivo (D5) |
| 21 (lun) · 22 (mar) | 22–23 oct | Oferta de Zafiro (SC3, 15 §H1) y de Yamero (22:47, 15 §H2) |
| 22 | mar 23 oct | Horas extra o cita (D6) |
| 25 (vie) | 26 oct | SC1 (don Anselmo "cliente") |
| 30 | mié 31 oct | Llamada de don Anselmo (D7) ★ |
| **31–32** | **1–2 nov** | Día de Muertos (D8) ★ |
| 35 | lun 5 nov | **Primera renta** ($4,500); luego Día 65 |
| 36 | mar 6 nov | BA7 (pedir aumento) |
| 37 | mié 7 nov | Micrófono abierto de Beto (B9) |
| 39 | vie 9 nov | **Torneo de la Serpiente** (SP5) |
| 40 | sáb 10 nov | Xochimilco con Lila (D9) ★ |
| 41 | dom 11 nov | **Cita arreglada con Chela** (solo si MENT ≥ 4 o GHOST ≥ 3) |
| 42 | lun 12 nov | Expo de Dalia (D9) ★ |
| 44 | mié 14 nov | Estudio de Rosy (D9) ★ · cumpleaños de Rosy |
| **45** | jue 15 nov | **Consulta de don Reyes (B8, siempre ocurre)** |
| 48 | dom 18 nov | Cena en Lomas con Valeria (D9) ★ · escenas íntimas posibles desde el Día 45 |
| 50 | mar 20 nov | Rumor de despidos con Cami (D9 ★) + **revisión de REP #1** (D11) |
| 54 | sáb 24 nov | Chequeo de riesgo de ser descubierto (D10) |
| 55 | dom 25 nov | Oportunidad de confesar (D12) ★ |
| 60 | vie 30 nov | Crisis "Capturas de pantalla" (D13) ★ (si RIESGO = sí) |
| 61–72 | 1–12 dic | Ultimátum y elección de camino (D14) ★ |
| 62–76 | 2–16 dic | Subtramas del Acto 3 (D14b) ★ |
| 65 | mié 5 dic | Segunda renta |
| 66 | jue 6 dic | BA11 (Barrera humano) |
| 69 | sáb 8 dic | Cumpleaños de Dieguito (prueba de Beto, 15 §G2) |
| 72 | mié 12 dic | Basílica de Guadalupe (D15) |
| **74** | **vie 14 dic** | **Revisión de REP #2** (BA12), quincena |
| 78 | mar 18 dic | La posada (D15b) ★ (solo si CAMINO = Abierto) |
| 80 | jue 20 dic | Aguinaldo o finiquito (D16) ★ |
| 81 | vie 21 dic | Convivio navideño y récord de Barrera (SP6) |
| 84 | lun 24 dic | Nochebuena (D17) |
| 88–90 | 28–30 dic | Elección final (D18) ★ |
| 91 | 31 dic | Epílogo |
> Ritmo: la crítica (C39) pedía descongestionar los Días 40–60; por eso el torneo está en el 39, el micrófono de Beto en el 37, BA7 en el 36 y Chela en el 41.

## 3. Decisiones y ramas

### D1 · Día 1 · La llamada de Valeria  *(diálogos: 06 §2)*
Una clienta furiosa por un cargo duplicado. El tercer tono es el **Ingenio en su forma coqueta**.
| Opción | Efecto | Después (cafetería de Polanco, Día 8) |
|---|---|---|
| Empatía total [OK] | REP +10, ENERGIA −10, AFI_VAL +8 | "El que habló como persona." Encuentro cálido |
| Protocolo frío [NEUTRO] | REP +3, AFI_VAL −5 (piso 0) | "El robot": si se disculpa con sinceridad, +4 |
| Ingenio coqueto [FALLO] | REP −8, AFI_VAL +3, Barrera le llama la atención | "El coqueto": serio +4; insiste −3 |

### D2 · Día 2 · El traje  *(06 §4)*
Precio único del traje: **$4,500 de contado**; a crédito **$6,000** (cuota de $800 por quincena).
| Opción | Efecto |
|---|---|
| A. Traje a crédito | ESTILO +25, DEUDA +$6,000 |
| B. Arreglar el saco viejo con su papá | ESTILO +10, −$200; pista de la sastrería (sin cambio de PAPA_AYUDA) |
| C. Quedarse igual | Sin cambios |

### D3 · Días 3–14 · Primeros encuentros  *(06 §3; Valeria en §2b)*
Cada encuentro tiene 3 respuestas ([OK] +4/+5, [NEUTRO] +1, [FALLO leve] −1 a −4).
| Lugar | Chica |
|---|---|
| Jardín Centenario / Tianguis del Chopo | Lila |
| Plaza Río de Janeiro (Roma) | Dalia |
| Plaza Garibaldi | Rosy |
| Cafetería de Polanco (Día 8) | Valeria |
| Cena de cambio de turno (6 a 7 p. m.) | Cami |
**Regla:** con ≥ 2 encuentros antes del Día 30, ACTIVA_x = sí. Si no, su AFI baja 2 por semana y su ruta se cierra el Día 45 (queda solo "amistad").

### D4 · Día 12 ★ · La apuesta de Beto (doble agenda)  *(06 §5)*
Beto apostó $200 a que no aguanta dos citas. **Las horas extra valen $350 por bloque** (C21).
| Opción | Efecto |
|---|---|
| A. Elegir una y avisar a la otra | MENT 0; la otra AFI −5 |
| B. Ir a ambas corriendo en Metro | MENT +1, ENERGIA −30. Si ENERGIA ≥ 60: ambas +4 y **gana la apuesta** (BETO_DEUDA −$200). Si no: ambas −6 y **pierde** (+$200) |
| C. Cancelar ambas y hacer horas extra | DINERO +$700 (2 bloques), REP +6, ambas −3 |

### DB1 · Día 13 ★ · Los $500 de Beto  *(06 §6; escena B4 en 09)*
Todas las opciones pagan **BETO_DEUDA** (variable: $300, $500 o $700).
| Opción | Efecto |
|---|---|
| A. Pagar todo | BETO_DEUDA = 0, BETO_CONF +20, ANIMO +5 |
| B. Pagar la mitad y el resto el Día 14 | BETO_CONF +10 (+10 si cumple; −15 si no) |
| C. Hacerse el desentendido | BETO_CONF −15, MENT +1 |
| D. Acompañar a don Reyes a la consulta del Día 45 | BETO_CONF +10 al ofrecer, +15 si cumple, −25 si falla; la deuda se cancela el Día 45; 2 bloques |
| E. Ofrecer el reloj en garantía | Comedia; sin cambio; vuelve al menú (ANIMO −3) |
*(El préstamo de Yamero como forma de pago solo existe desde el Día 20: BETO_CONF −5.)* **Si BETO_DEUDA > 0 el Día 45, Beto cubre la consulta con una tanda adelantada** (BETO_CONF −10 si Carmelo no se enteró).

### D5 · Día 18 · Regalo impulsivo  *(06 §7)*
| Opción | Efecto |
|---|---|
| A. Regalo caro (≈ $800) | AFI = valor 08 × 3, DINERO −800 |
| B. Detalle barato y personal (≈ $150) | AFI = valor 08 × 3 si acierta + 3 por la atención |
| C. Nada | Sin cambios |

### D6 · Día 22 · Horas extra o cita  *(06 §8)*
| Opción | Efecto |
|---|---|
| A. Horas extra (2 bloques) | DINERO +$700, REP +8, ENERGIA −25, la chica programada AFI −3; Cami activa: +2 |
| B. Cita | AFI +6, ENERGIA −10 (BA5 en 15 §E) |
| C. Fingir enfermedad | MENT +1; si Barrera se entera, REP −10 |

### D7 · Día 30 ★ · La llamada de don Anselmo  *(06 §9)*
| Opción | Efecto |
|---|---|
| A. Te mando lo que tengo | PAPA_AYUDA +2 si ≥ $3,000, +1 si menos. Sub-pregunta si DINERO < $3,000: **Don Chucho**: DEUDA +$4,500 y PAPA_AYUDA +2 |
| B. Te mando mil | PAPA_AYUDA +1 |
| C. Estoy en el trabajo | MENT +1, PAPA_AYUDA 0, culpa persistente (tras esto, G3 de 15) |
| D. *(fallback con DINERO < $1,000)* Voy para allá | PAPA_AYUDA +1, 2 bloques |
**Don Chucho:** entrega $3,000; **DEUDA +$4,500** (el rédito ya está incluido), **cuota de $750 por quincena** desde el Día 44. Quien no paga recibe la visita de don Chucho a don Anselmo (PAPA_AYUDA −1, escena dolorosa; piso 0).

### D8 · Días 31–32 ★ · Día de Muertos  *(06 §10)*
| Opción | Efecto |
|---|---|
| Ofrenda y Zócalo con una chica (no Lila) | AFI +8 con ella; las otras −2 |
| Mixquic con Dalia | AFI +10 |
| Ofrenda íntima en Coyoacán con Lila | AFI +8 |
| Visitar a papá en la sastrería | Todas −3; PAPA_AYUDA +1 |
| Quedarse en casa | ENERGIA +20; ninguna sube |

### Pregunta de exclusividad (ETAPA 3) · primer beso  *(06 §11)*
Cada chica pregunta "¿hay alguien más?". La respuesta fija **EXCL_x**: VERDAD (AFI −6 ahora, sin extra en D13), EVASIVA (AFI 0; D13 −3 extra), MENTIRA (MENT +1, AFI +2; D13 −8 extra; es la frase que ella repite en el Final S).

### D9 · Días 40–50 ★ · Eventos clave por chica  *(06 §12)*
Solo si ACTIVA_x = sí; si no, EV_x = NEUTRO. **El orden de las opciones se baraja**; Lila y Rosy tienen además una **[TRAMPA]** (buena intención, mal método).
| Chica | OK | NEUTRO | FALLO | TRAMPA (EV = NEUTRO) |
|---|---|---|---|---|
| **Lila** (Xochimilco, D40) | Sacarla del bullicio, silencio: AFI +15 | Música y chistes: +3 | Presumir con otra trajinera: −15 | Pagar un "atajo" ruidoso al lanchero: AFI +3 |
| **Dalia** (expo, D42) | Confiesa el call center (en D3-A o ahora): +15 | "Consultor": MENT +1, +3 | Miente inflado: MENT +2; con MENT ≥ 3 lo descubre (−20); si no, −5 | — |
| **Rosy** (estudio, D44) | **A (préstamo $3,000)**: +12, EV = OK (no cumple la llave de intimidad) · **B (ayuda presente)**: AFI ≥ 40: +10, EV = OK; si no, EV = NEUTRO +5 | (B con AFI < 40) | Excusa falsa: MENT +1, −10 | Pagar el estudio a escondidas: DINERO −3,000, AFI −5 |
| **Valeria** (cena, D48) | Dice la verdad: +15 | **Traje rentado (≈ $1,200) y "asesor financiero"**: MENT +2, +3 | **"Fondo con tres ceros"**: MENT +2 | — |
| **Cami** (despidos, D50) | Se niega a delatar: REP −10, AFI +15 | Calla: AFI 0 | Delata por $1,500: AFI −25, REP +10 | — |
**Regla de descubrimiento de Valeria (única):** si eligió B o C y **MENT ≥ 3 tras sumar**, lo descubren: B descubierto AFI −10, C descubierto AFI −20. Con MENT < 3: B +3, C −5.
**Tentación de Cami:** si hay mora o termómetro Naranja/Rojo, el monólogo de Carmelo nombra el bono contra la cuota de Yamero o la visita de Soto.

### D10 · Día 54 · Chequeo de riesgo  *(06 §13)*
**RIESGO_DESCUBRIR = sí** si (MENT ≥ 3 y ≥ 3 chicas con AFI ≥ 40) **o** si hay **≥ 2 chicas en ETAPA ≥ 4** (automático). El celular empieza a recibir mensajes cruzados. Si no, se omiten D12 y D13.

### D11 · Día 50 / Día 74 · Despidos y revisión de REP  *(15 §B)*
Barrera anuncia recortes (BA8). **DESPEDIDO = REP < 20 (o < 15 con la defensa de Barrera, BARRERA_CONF ≥ 60) o ACTA_3 = sí.** **La defensa de Barrera NO anula ACTA_3.** Si ACTA_3 se activa después de la revisión del Día 74: **suspensión sin sueldo de 1 quincena** (no despido).
- **Si DESPEDIDO:** escena del despido en tres variantes (15 §B: BARRERA_CONF baja / media / ≥ 60). No hay sueldo; las cuotas del traje no se pagan y la DEUDA crece (mora); se abre la ruta "empleo temporal" (chambas ≈ $350 en efectivo; cada una consume 1 bloque). Con **carta de Barrera**, EMPLEO_TEMP requiere ≥ 3 chambas.
- Si ya fue despedido el Día 50, la revisión del Día 74 no cambia nada.
- **Aguinaldo:** solo con empleo formal; si DESPEDIDO, finiquito ≈ $2,000.

### D12 · Día 55 ★ · Confesar (solo si RIESGO_DESCUBRIR = sí)  *(06 §14)*
| Opción | Efecto |
|---|---|
| A. Confesar a una chica (la de AFI más alta) | CONFESADA_x = sí: AFI +10, **no cuenta como traicionada** en D13 (−5, o −10 con intimidad); las otras −5 |
| B. Confesar a todas | AFI de todas −10, RIESGO = no, MENT = min(MENT, 1), CONFESO = sí |
| C. Negarlo todo | MENT +1, RIESGO se mantiene |

### D13 · Día 60 ★ · Crisis "Capturas de pantalla"  *(06 §15–16)*
Si RIESGO_DESCUBRIR = sí (no hubo D12-B): **DESCUBIERTO = sí**. Las ACTIVAS comparan los mensajes. **Penalización base: AFI −20; −30 si INTIM_x ≠ NO; CONFESADA_x: −5 (−10 con intimidad).** Más el extra de EXCL_x (MENTIRA −8; EVASIVA −3; VERDAD 0). Si no hay riesgo, la escena se omite.
| Opción | Efecto |
|---|---|
| A. Pedir perdón a todas | ENERGIA −20, AFI +8 a cada activa, DISCULPA_GENERAL = sí |
| B. Defenderse | MENT +1, AFI −5 más |
| C. Huir | GHOST +2, AFI −5 más |
*DESCUBIERTO = sí no es automáticamente el final Secreto: hay una vía de reparación (05 §3).*

### D14 · Días 61–72 ★ · El ultimátum  *(16 §1)*
| Opción | Efecto |
|---|---|
| A. Comprometerse con una | Abre el selector (paso 2); CAMINO = X; las otras AFI −15 |
| B. Seguir con todas (Abierto) | MENT +2; activa la posada |
| C. Ninguna (Solo) | Todas AFI −10; ESTILO +5 |
| D. Cita con Chela (solo si la conoció) | CHELA_AFI +10 si la trata bien (−5 si no); con ≥ 40: CAMINO = Chela y las otras −15; si no, D14 se repite sin penalización |
**Paso 3 de A:** avisar en persona (ENERGIA −10, AFI −8 en vez de −15); por mensaje (MENT +1, AFI −20); **disculparse en persona con X (solo si DESCUBIERTO = sí)**: ENERGIA −15, AFI_X +10, DISCULPA_x = sí.

### D14b · Días 62–76 ★ · Subtrama del Acto 3  *(16 §2)*
Cada chica activa con AFI ≥ 40 ofrece su escena; EV3 = FALLO impide el Bueno; EV3 = OK suma AFI +8. **El orden de las opciones se baraja; hay una [TRAMPA] por chica (EV3 = NEUTRO).**
| Chica | Situación | OK | NEUTRO | FALLO | TRAMPA |
|---|---|---|---|---|---|
| **Lila** | Feria de ilustración en Coyoacán | Se queda sin cámara, sostiene el cárdigan (+8) | Presión: "hazlo, ya" (+2) | Sube su foto a escondidas (−15) | Contrata un fotógrafo (0) |
| **Dalia** | Taller de su madre (la carta sin enviar) | Ayuda a vaciar el taller y cuenta su deuda (+8) | "Haz lo que sientas" (0) | Fotos de artista en el taller (−15) | Paga la deuda con Zafiro (0) |
| **Rosy** | Contrato del mecenas (el licenciado Ledesma) o gira | Lee el contrato con ella y la lleva a la central (+8) | "Déjame pensarlo yo también" (+2) | "Quédate por mí" o negocia con el manager (−15) | Le ofrece un préstamo de Yamero (0) |
| **Valeria** | El padre cae: venden la casa | Va con el abogado, calla las apariencias (+8) | "Lo que decidas" (+2) | Cena de fachada (−15) | Le paga una deuda a escondidas (−3) |
| **Cami** | Graduación en CU; oferta de **Querétaro** | Llega con tenis y hoodie y le cubre un turno (+8) | Llega tarde, al fondo (+2) | Falta por horas extra (−15) | Le regala un traje formal (0) |

### D15 · Día 72 · Basílica de Guadalupe  *(16 §3)*
Va con una chica (AFI +8) o solo (ENERGIA +10; reconciliación con papá). Rosy canta "Las Mañanitas" solo si es activa y va con él; si no, le deja una nota de voz. **Riesgo de asalto 8 % de día.**

### D15b · Día 78 ★ · La posada (solo si CAMINO = Abierto)  *(16 §4)*
| Opción | Efecto |
|---|---|
| A. Confesar antes | DESCUBIERTO = no, CONFESO = sí, MENT = min(MENT, 1), AFI todas −10, CAMINO = Pendiente |
| B. Esquivar | Si ENERGIA ≥ 60 y MENT ≤ 5: se salva (MENT +1, ENERGIA −30, CAMINO = Pendiente). Si no: DESCUBIERTO = sí, AFI −20 y reacción de D13 |
| C. Dejar que pase | DESCUBIERTO = sí, AFI −20 y reacción de D13 |
Abierto no pasa al Día 90. Si DESCUBIERTO ya era sí por D13, la posada no se activa.

### D16 · Día 80 ★ · Aguinaldo (o finiquito)  *(16 §5)*
≈ $6,000 con empleo formal; $2,000 si DESPEDIDO.
| Opción | Efecto |
|---|---|
| A. A la sastrería | PAPA_AYUDA +2 |
| B. Regalo grande a la favorita | AFI = valor 08 × 3 (≈ +10), DINERO −$2,500 |
| C. Saldar deuda | DEUDA baja (Yamero → Zafiro → Baltazar → Chucho, de la más cara a la más barata); aleja la Ruina |
| D. Ropa nueva | ESTILO +20, DINERO −$2,000 |

### D17 · Día 84 · Nochebuena  *(16 §6)*
Cena con una chica (AFI +8), con papá (PAPA_AYUDA +1) o con Beto y los compañeros (comedia, tamales de Barrera; variantes del pañuelo). Cada opción deja un recuerdo para el epílogo.

### D18 · Días 88–90 ★ · Elección final  *(16 §7)*
**Paso 1:** A. Con alguien (abre el selector) / B. Quedarse solo (DESTINO = Solo).
**Paso 2 (selector):** chicas con ACTIVA_x = sí y Chela si la conoció.
- **Chica con AFI < 40:** advertencia en pantalla; si confirma, DESTINO = X y final Malo (Frío).
- **Chela con CHELA_AFI ≥ 70:** DESTINO = Chela. **< 70:** rechazo con humor, hasta 3 intentos; no lleva a Solo por sí sola.
- **Declararse a otra distinta de CAMINO:** permitido; AFI −5.
- **CERRADA_x = sí:** no puede ser DESTINO; si el jugador la elige, final Malo (Frío).
**Sin responder (tiempo agotado):** DESTINO = CAMINO si ACTIVA y AFI ≥ 40; Chela si CAMINO = Chela y CHELA_AFI ≥ 70; en cualquier otro caso, Solo.

### Eventos aleatorios y recurrentes
| Evento | Dónde |
|---|---|
| Asalto (tope 3, enfriamiento de 7 días) y casi-asalto del tutorial | 11, 15 §C |
| Cobranza de Soto (a los 15, 30, 45 y 60 días de mora) | 10 §9, 15 §A |
| Serpiente: riesgo por ronda, actas y tiempo extra forzoso | 13, 15 §D |
| Llamadas del call center (3 tonos, 24 plantillas) | 12 |
| Beto: DB1, consulta, micrófono, cumpleaños de Dieguito | 09, 15 §G |

## 4. Diagrama (Mermaid)
```mermaid
flowchart TD
    A[Día 1: Valeria llama] --> B[Día 2: Traje]
    B --> C[Días 3-14: Encuentros y casi-asalto]
    C --> D[Día 12: Doble agenda ★]
    D --> DB[Día 13: Los 500 de Beto DB1 ★]
    DB --> E[Día 18: Regalo, cumple de Lila]
    E --> F[Día 22: Horas extra o cita]
    F --> G[Día 30: Llamada de papá ★]
    G --> H[Días 31-32: Día de Muertos ★]
    H --> I[Días 36-39: Aumento, micrófono, torneo]
    I --> I2[Días 40-50: Eventos clave por chica ★]
    I2 --> L[Día 50: Despidos y revisión REP 1]
    L --> J{Día 54: RIESGO?}
    J -- no --> N[Días 61-72: Ultimátum ★]
    J -- sí --> K[Día 55: Confesar ★]
    K --> M[Día 60: Capturas ★ + reacción]
    M --> N
    L -- REP bajo o ACTA_3 --> EMP[Despido y ruta de empleo temporal]
    EMP --> J
    N -- Abierto --> P2[Día 78: Posada ★]
    N -- chica / Solo / Chela --> Q0[Días 62-76: Subtramas ★]
    P2 --> Q0
    Q0 --> O[Día 72: Basílica]
    O --> R0[Día 74: revisión REP 2]
    R0 --> P[Día 80: Aguinaldo o finiquito ★]
    P --> Q[Día 84: Nochebuena]
    Q --> R[Días 88-90: Elección final ★]
    R --> S{Resolución Día 90}
    S --> T[Ruina R1/R2]
    S --> V[Chela]
    S --> U[Secreto]
    S --> W[Final de una chica]
    S --> X[Solo con crecimiento G1/G2/G3]
    AS[Asaltos aleatorios] -.-> I2
    SE[Serpiente y actas] -.-> L
    DE[Deudas y cobranza] -.-> S
```
*Orden de fechas: 50 → 54 → 55 → 60 → 61–72 → 62–76 (subtramas, intercaladas con la Basílica del 72) → 74 → 78 → 80. La flecha J-no salta D12 y D13.*

## 5. Reglas anti-callejón
1. Todo nodo tiene una opción por defecto sin costo (caminar, quedarse en casa, no responder).
2. DINERO < 0 **no pierde en ningún momento antes del Día 90**: solo bloquea compras. Solo se evalúa como parte de la Ruina el Día 90.
3. DESPEDIDO no es game over: abre la ruta "empleo temporal".
4. El termómetro de ruina **nunca bloquea el avance**; solo cambia las escenas.
5. Cada rama termina en la resolución del Día 90 con la cascada de 05.
6. CAMINO = Abierto no existe el Día 90: se cierra en la posada o en D18.
7. Ser descubierto no cierra la historia: hay reparación (D12-A, D13-A, D14-A paso 3).
8. Los asaltos nunca tocan el BANCO; el tope es de 3 por partida.
9. Las noches de castigo de la Serpiente **nunca caen sobre eventos ★**.
10. Una ruta cerrada (CERRADA_x) sigue teniendo final (Malo Frío si se la elige).

## 6. Tiempo, citas libres y call center recurrente (propuesta de historia para jugabilidad)
**Bloques por día:** laborable = trabajo fijo 9:00–19:00 + **2 bloques libres**; fin de semana = **3 bloques libres**. Horas extra voluntarias = 1 bloque libre y **$350**. Cada evento fijo ocupa los bloques indicados.
**Cita libre** (1 bloque, ENERGIA −10): AFI = +3 base + ropa (−2 a +2, tabla 08) + lugar (0 a +2) ≈ +1 a +7. **Regalo:** valor 08 × 3 (−9 a +9), una vez por chica cada 7 días. **Mensajes** bien respondidos: +1 (sin bloque). Sin contacto: −1 por semana tras 10 días (−2 si ACTIVA = no).
**Presupuesto de AFI (estimación a confirmar por jugabilidad):** una chica obtiene ≈ 45–67 de sus eventos fijos. Para llegar a 75 faltan ≈ 10–30 → 3 a 8 citas libres en 12 semanas. **Aviso (C62):** las nuevas penalizaciones (−30 en la crisis con intimidad, −2 por promesas tras SIN_CEL, citas canceladas por tiempo extra) obligan a repetir este cálculo; jugabilidad debe verificar que AFI ≥ 60 sea alcanzable hacia el Día 45–48 en cada ruta.
**Call center recurrente:** cada día laborable una llamada-escena con tres tonos (Empatía / Protocolo / Ingenio). Semana: ≥ 4 días buenos → REP +2; ≥ 3 malos → REP −2; un día malo baja ENERGIA −10 en la noche. **Bono de $300** si REP ≥ 60 en el corte. Mensajes de Barrera "ignorar": REP −3.

## 7. Ropa, ESTILO y regalos
- **ESTILO** = 40 base + 1 por cada $100 en prendas, tope +25 por prenda. No da AFI; sirve para REP y como indicador de imagen. **ESTILO ≥ 70 sube el riesgo de asalto +3** (11 §4).
- **AFI por ropa** = valor de la prenda por chica (08, −2 a +2). **AFI por regalo** = valor (−3 a +3) × 3.
- Traje entallado: **precio único $4,500** (contado) o $6,000 a crédito.

## 8. Pedido a jugabilidad (variables que el GDD §4 aún no recoge)
REP, MENT, MENT_HISTORICO, GHOST, ESTILO, DEUDA_TOTAL, PAPA_AYUDA, SASTRERIA, EV_x, EV3_x, EXCL_x, ACTIVA_x, RIESGO_DESCUBRIR, CONFESADA_x, CONFESO, DESCUBIERTO, DISCULPA_GENERAL, DISCULPA_x, CAMINO, DESPEDIDO, EMPLEO_TEMP, CHELA_AFI, **EFECTIVO, BANCO, ANIMO, ASALTOS, SIN_CEL, SIN_TARJETA, SUSTO, RESPALDO_CEL, MORA_x, TERMOMETRO, BETO_CONF, BETO_DEUDA, BARRERA_CONF, ACTAS, ACTA_3, EXTRA_FORZOSO, SERP_RECORD, ETAPA_x, INTIM_x, PRESION_x, CERRADA_x, ALCOHOL, EDAD_OK**; el minijuego de la Serpiente; el selector de contenido (Completo / Atenuado / Omitir); el respaldo semanal del teléfono; y corregir el GDD (renta de $9,000 vs. $4,500 de esta biblia).

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/historia/_indice|historia]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

