# El Dandy · Documento de diseño del juego (GDD) · v0.3

> **Estado: BORRADOR, NO APROBADO.** Pendiente de revisión de Leonardo.
> Autor: subagente jugabilidad. Última actualización: 2026-11-29.
> Reemplaza al GDD v0.2. Es coherente con la biblia narrativa (docs/00-historia.md y docs/historia/ 03, 04, 05, 08).
> **Alcance de esta versión:** solo este archivo. Las cifras de este GDD son **valores provisionales de jugabilidad**. Cuando se cree `docs/balance/` (ver §14), esas tablas pasan a ser la fuente de verdad numérica y este GDD las referencia. **No hay código del juego.**
> Nada de lo que contiene este documento se publica sin aprobación de Leonardo.

## Índice
1. Visión · 2. Pilares · 3. Bucle escena → elección → consecuencia · 4. Sistemas de estado (variables, dinero, tiempo, energía y ánimo, afinidad) · 5. Call center · 6. Celular interactivo · 7. Compras, ropa y regalos · 8. Calendario de 90 días · 9. Desenlaces (22) · 10. Guardado y respaldos · 11. Arte · 12. Motor (Godot) · 13. Versiones · 14. Balance, medición y pruebas · 15. Discrepancias y decisiones pendientes · Anexos.

---

## 1. Visión
**El Dandy** es una novela visual / juego de citas 2D por **elección de respuestas**, ambientada en la Ciudad de México, para **PC y Steam**. El jugador es Carmelo Montes de Oca (nombre provisional), "El Dandy": un joven elegante que atiende quejas en un call center (Línea Directa Servicios, colonia Nápoles) y sostiene durante **90 días** (2 de octubre al 30 de diciembre) su pose, sus amores y la sastrería de su padre.

- **Tono:** tragicomedia. La comedia hace reír antes de que la tragedia duela (00-historia §2).
- **Promesa al jugador:** cada respuesta cuesta algo (dinero, tiempo, energía, confianza) y abre o cierra caminos; con **22 desenlaces** posibles.
- **Reparto:** 5 chicas (Lila, Dalia, Rosy, Valeria, Cami) y la chica castigo (Chela). Nombres provisionales.
- **Público:** adultos jóvenes que disfrutan de novelas visuales con humor y drama; sesión típica de 20 a 40 min; partida completa de 8 a 12 h (meta a medir en v0.4).
- **Rejugabilidad:** una partida cierra en el Día 90 y el epílogo del Día 91. Con 22 finales, se espera de 3 a 5 partidas para ver la mayoría (meta, no promesa).

## 2. Pilares de diseño
1. **Elección significativa.** Toda respuesta cambia al menos una variable o una bandera; ninguna es "decorativa". Las respuestas se escriben para que el jugador dude entre quedar bien, ahorrar y ser sincero.
2. **Comedia y tragedia.** Las consecuencias malas traen un momento de ternura y las buenas una grieta (05-finales). El chiste de Chela recae en la vanidad del Dandy, nunca en el cuerpo ni en la cara de ella.
3. **Consecuencias que se sienten, no que castigan en seco.** Dinero, tiempo, energía y afinidad son recursos escasos pero **no hay game over antes del Día 90** (§3.5).
4. **No se puede con todo.** El deseo total (≈ $33,600 de compras y citas) supera lo disponible (≈ $30,000 discrecionales) y los ≈ 211 bloques libres no alcanzan para cinco chicas. Repartirse es una decisión legítima que lleva a finales Neutro.
5. **Rejugabilidad por rutas, no por grindeo.** Las rutas difieren en decisiones y estado, no en repetir tareas.
6. **Sin pay-to-win.** Ninguna compra con dinero real da dinero del juego, afinidad, energía, tiempo, rutas ni finales (docs/03-monetizacion.md). El contenido cosmético de pago no altera ninguna fórmula (§7.6).
7. **Todo medible.** Cada sistema tiene números en tablas y una meta verificable con un simulador (§14).

---

## 3. Bucle escena → elección → consecuencia

### 3.1 Tres niveles de bucle
| Nivel | Duración | Qué hace el jugador |
|---|---|---|
| **Micro (escena)** | 1 a 5 min | Lee una escena, elige una respuesta (2 a 4 opciones), ve la reacción y pasa a la siguiente acción |
| **Meso (día)** | 8 a 15 min | Trabaja (llamada del call center), ve el reporte del día y gasta sus bloques libres |
| **Macro (partida)** | 8 a 12 h | 90 días con eventos fijos (04 §2), 3 actos, resolución del Día 90 y epílogo del Día 91 |

### 3.2 Bucle de la escena (micro)
1. **Escena:** diálogo o narración (fondo, personaje, texto).
2. **Elección:** aparecen **2 a 4 respuestas**. Sin límite de tiempo real (accesibilidad).
3. **Consecuencia inmediata:** se aplican los efectos de la respuesta (§3.4) y el personaje reacciona.
4. **Siguiente acción:** la respuesta decide a qué escena se salta (la misma escena con otro tono, una escena nueva o el regreso al hub del día).
5. **Registro:** se escribe en el Diario del Dandy (resumen de lo que pasó, sin números ocultos).

### 3.3 Bucle del día (meso)
| Paso | Qué ocurre |
|---|---|
| 1. Amanecer | Autoguardado (§10). Resumen del celular (mensajes nuevos, clima, recordatorios). Cargos automáticos del día (comida, traslado) |
| 2. Jornada laboral (9:00–19:00, solo días laborables) | Una **llamada-escena** con dos decisiones (§5). Mensajes de Barrera opcionales |
| 3. Reporte del día | Resultado Bueno / Regular / Malo, ajuste de energía y de ánimo (§4.4) |
| 4. **Hub de bloques libres** | Cita, mensajes y llamadas, compras, descansar, horas extra, chamba (si está despedido), visitar a papá, evento fijo, caminar (gratis) |
| 5. Cierre | Dormir (recuperación de energía), cargos de fin de día, decaimiento de afinidad (domingos), autoguardado |

**Elegir un bloque descarta los demás de ese momento** (sistema de tiempo, §4.3). Un evento fijo del calendario ocupa los bloques que indica §8.2 y no se mueve (solo se puede faltar a él con consecuencias).

### 3.4 Registro de efectos: cómo una respuesta cambia estado y ruta
Cada respuesta es un registro de datos con estos campos (formato final en v0.1):
| Campo | Contenido |
|---|---|
| `id` | Identificador (p. ej. `D9_LILA_A`) |
| `texto` | Línea que ve el jugador (español de México; tuteo) |
| `condiciones` | Cuándo aparece o se bloquea (p. ej. `DINERO ≥ 3000`, `ACTIVA_ROSY = sí`) |
| `etiqueta` | Tono (Sincero, Galán, Cobarde, Mentira…) y señales de costo |
| `efectos` | Lista ordenada de operaciones: sumar, fijar, tope mínimo/máximo, bandera |
| `salto` | Escena siguiente |
| `guardado` | `★` si dispara autoguardado antes de mostrar las opciones |

Operadores: `suma`, `resta`, `fija`, `min`, `max`, `bandera`, `abre_ruta`, `cierra_ruta`. Los topes (AFI 0–100, ENERGIA 0–100, PAPA_AYUDA 0–5, etc.) se aplican **al final** de cada registro.

**Qué ve el jugador antes de elegir:**
- **Siempre:** iconos de costo determinista (dinero, bloques, energía) cuando existen.
- **Mentiras:** llevan un icono de máscara por defecto (Modo Guía). En Modo Dandy (dificultad alta) la máscara no aparece.
- **Afinidad y consecuencias de ruta:** **no se muestran antes**; se infieren por la reacción del personaje. En Modo Guía el celular muestra ▲/▼ después de elegir.

### 3.5 Reglas anti-callejón (de 04 §5, ampliadas)
1. Todo nodo tiene una respuesta **sin costo** (caminar, quedarse en casa, no responder).
2. **DINERO < 0 no pierde antes del Día 90.** Solo bloquea compras y ofrece actividades gratis (parque, tianguis, llamadas). Se evalúa como condición de Ruina únicamente el Día 90.
3. **DESPEDIDO no es game over:** abre la ruta de empleo temporal (§4.2 y §9).
4. **ENERGIA 0** no es game over: provoca un **colapso** (§4.4).
5. **Ser descubierto no cierra la historia:** hay vías de reparación (D12-A, D13-A, D14-A paso 3).
6. Cada rama converge en la resolución del Día 90 (§9), sin huecos ni solapes.
7. **CAMINO = Abierto no existe el Día 90:** se cierra en la posada (D15b) o en D18.

### 3.6 Mapa de decisiones: qué toca cada una (resumen de 04 §3)
Los valores exactos viven en 04 §3 y, tras la aprobación, en docs/balance/. Esta tabla resume **qué variables toca cada decisión y si cambia la ruta**. ★ = autoguardado.

| ID | Día | Variables que toca | Efecto en la ruta |
|---|---|---|---|
| D1 | 1 | REP, ENERGIA, AFI_VAL | Tono del primer encuentro con Valeria (Día 8) |
| D2 | 2 | DEUDA, DINERO, ESTILO | Crédito de $6,000 (riesgo de Ruina por deuda); pista sobre la sastrería |
| D3 | 3–14 | AFI_x, ACTIVA_x, bloques | **Qué chicas quedan activas** (≥ 2 encuentros antes del Día 30) |
| D4 ★ | 12 | MENT, ENERGIA, AFI de 2 chicas, DINERO, REP | Primera prueba de la doble agenda |
| D5 | 18 | DINERO, AFI_x | Regalo (cumpleaños de Lila, vale doble) |
| D6 | 22 | DINERO, REP, ENERGIA, AFI, MENT | Horas extra vs. cita; encuentro con Cami |
| D7 ★ | 30 | DINERO, DEUDA, PAPA_AYUDA, MENT | **Primer paso hacia SASTRERIA** |
| D8 ★ | 31–32 | AFI, PAPA_AYUDA, ENERGIA | Con quién se pasa Día de Muertos |
| D9 ★ ×5 | 40–50 | EV_x, AFI_x, MENT, DINERO, REP | **Define Malo o Bueno** de cada chica |
| D10 | 54 | RIESGO_DESCUBRIR (automático) | Abre o cierra D12 y D13 |
| D11 | 50 | DESPEDIDO, finiquito, EMPLEO_TEMP | **Ruina por despido** |
| D12 ★ | 55 | CONFESADA_x, CONFESO, MENT, AFI | **Reparación** de un descubrimiento |
| D13 ★ | 60 | DESCUBIERTO, DISCULPA_GENERAL, AFI, MENT, GHOST | **Secreto** vs. reparación |
| D14 ★ | 61–72 | CAMINO, AFI de las demás, DISCULPA_x, MENT, CHELA_AFI | **Elige ruta** (chica, Abierto, Solo, Chela) |
| D14b ★ | 62–76 | EV3_x, AFI_x | EV3 = FALLO bloquea el final Bueno |
| D15 | 72 | AFI, ENERGIA | Basílica (Rosy canta si va con él) |
| D15b ★ | 78 | DESCUBIERTO, CONFESO, MENT, CAMINO = Pendiente | Cierra "Abierto" |
| D16 ★ | 80 | DINERO, DEUDA, PAPA_AYUDA, AFI, ESTILO | **Cierre de SASTRERIA** y de Ruina |
| D17 | 84 | AFI, PAPA_AYUDA, recuerdo de epílogo | Cena de Nochebuena |
| D18 ★ | 88–90 | DESTINO | **Elige el final** |

Fuera del calendario fijo, **el día a día** toca REP (call center), ENERGIA, AFI (citas, mensajes, regalos), DINERO, MENT y GHOST.

---

## 4. Sistemas de estado

### 4.1 Variables (tabla maestra)
Incluye las variables de 04 §1 y las que 04 §8 pide incorporar. Lo marcado **(jug.)** es nuevo de jugabilidad.

| Variable | Rango / inicio | Quién la cambia | Se evalúa en |
|---|---|---|---|
| DINERO | MXN; $3,000. Puede quedar < 0 solo por cargos automáticos | §4.2 | Ruina (Día 90); bloqueo de compras |
| DEUDA | $500 (a Beto) | Traje a crédito (+$6,000), Don Chucho (+$4,500), cuotas (−$800), D16-C, pagos a Beto **(jug.)** | Ruina (Día 90) |
| ENERGIA | 0–100 / 80 | §4.4 | Umbrales de ánimo; D4-B y D15b-B exigen ≥ 60 |
| ANIMO | Bajo / Normal / Alto (derivado) **(jug.)** | ENERGIA y resultado del día | Citas y call center |
| REP | 0–100 / 50 | §5 | Revisiones Día 50 y Día 75: REP < 20 = DESPEDIDO; bono si REP ≥ 60 |
| MENT | 0+ / 0 | Mentiras (chicas, papá, Barrera) | Final Bueno (≤ 3), G1/G2 (≤ 1 / ≥ 2), RIESGO |
| MENT_HISTORICO | 0+ / 0, nunca baja | Igual que MENT | Solo epílogos |
| GHOST | 0+ / 0 | Mensajes sin responder (§6.2) | Cita arreglada con Chela (GHOST ≥ 3) |
| ESTILO | 0–100 / 40 | Ropa (§7.3) | REP semanal (§5.5); no da AFI |
| AFI_LILA / DALIA / ROSY / VAL / CAMI | 0–100 / 0; nunca baja de 0 ni pasa de 100 | §4.5 | Etapas, finales |
| CHELA_AFI | 0–100 / 0 | §4.5.8 | D14-D, D18 (≥ 70 = final C) |
| ACTIVA_x | sí/no | ≥ 2 **encuentros** presenciales antes del Día 30 | Rutas, finales |
| EV_x / EV3_x | OK / NEUTRO / FALLO; por defecto NEUTRO | D9 / D14b | Cascada por chica |
| PAPA_AYUDA | 0–5 | D7, D8, D16-A, D17, Chela aliada | SASTRERIA |
| SASTRERIA | derivada: SALVADA (≥ 4), TRASPASADA (2–3), PERDIDA (0–1) | PAPA_AYUDA | G1/G2/G3 y epílogo |
| RIESGO_DESCUBRIR | sí/no | Día 54: MENT ≥ 3 y ≥ 3 chicas con AFI ≥ 40 | D12, D13 |
| CONFESADA_x, CONFESO | sí/no | D12, D15b | Reparación |
| DESCUBIERTO | sí/no | D13, D15b | Secreto |
| DISCULPA_GENERAL, DISCULPA_x | sí/no | D13-A, D14-A paso 3 | Reparación |
| CAMINO | Lila/Dalia/Rosy/Valeria/Cami/Chela/Solo/Abierto/Pendiente | D14, D15b | DESTINO automático |
| DESTINO | chica X / Chela / Solo | D18 | Cascada final |
| DESPEDIDO, EMPLEO_TEMP | sí/no | D11, chambas | Ruina |
| CHAMBAS_HECHAS, ULTIMA_CHAMBA **(jug.)** | contador / día | Chambas (§4.2) | EMPLEO_TEMP |
| DIA, BLOQUES **(jug.)** | 1–91 / bloques libres restantes | Reloj | Todo |
| REGALOS_ACUM_x **(jug.)** | 0–30 por chica | Regalos (§4.5.3) | Tope de AFI por regalos |

### 4.2 Dinero
**Moneda:** pesos mexicanos (MXN, "$"). Sin dinero real en el juego.

**Ingresos (v0.3)**
| Fuente | Monto | Cuándo / condición |
|---|---|---|
| Dinero inicial | $3,000 | Día 1 |
| Sueldo neto | $6,800 | Días 14, 29, 44, 59, 74, 89 (quincena). **Despedido = no cobra** |
| Bono de desempeño | $300 | En cada quincena si REP ≥ 60 en el corte |
| Bono de racha **(jug.)** | $200 | Si en la quincena hubo ≥ 7 días con resultado Bueno |
| Horas extra | $350 por bloque | 1 bloque libre, ENERGIA −12; máx. 1 por día y 4 por semana |
| Chamba (solo DESPEDIDO) | ≈ $350 por bloque | Repartidor, mesero, vendedor en el Metro; ENERGIA −12 |
| Aguinaldo | ≈ $6,000 | Día 80 con empleo formal |
| Finiquito | ≈ $2,000 | Día 80 si DESPEDIDO |
| Préstamo de Don Chucho | Entra el dinero indicado en D7; suma **+$4,500 de deuda** | Solo en D7-A si DINERO < $3,000 |

**Egresos (v0.3)**
| Concepto | Monto | Cuándo |
|---|---|---|
| Renta | $4,500 | Días 31 y 61 (1 nov y 1 dic). **Octubre está prepagado** **(jug.)** |
| Comida | Austero $45 / Normal $70 / Bueno $110 por día | Cada amanecer; el jugador fija el plan en la cartera. Normal por defecto |
| Traslado al trabajo | $6 por día laborable (caminar = $0 y ENERGIA −3) | Cada jornada (mapas 03) |
| Cuota del traje | $800 (baja DINERO y DEUDA) | Cada quincena **cobrada**; si DESPEDIDO no se paga ni baja la DEUDA |
| Citas | Gratis $0 / Económica $150–250 / Media $400–600 / Alta $900–1,500, más traslado | Por cita (lugares: docs/mapas/02) |
| Regalos | $100 a $1,500 (08 §2) | Por compra |
| Ropa y accesorios | $120 a $4,500 (08 §1) | Por compra |
| Traslados fuera del trabajo | Metro $5, Metrobús $6, camión $8, taxi $70–450 | Mapas 03 |
| Ayuda a la sastrería | $3,000 en D7-A y D16-A (típico) | Decisión |
| Préstamo a Rosy | $3,000 (opcional, D9) | Decisión |
| Traje rentado | ≈ $1,200 | Opción de D9 (Valeria) |

**Reglas**
1. Con **DINERO ≤ 0** se bloquean compras, citas de pago y regalos (aparecen en gris); se ofrecen opciones gratis. Los cargos automáticos (renta, cuotas, comida) siguen y pueden dejar DINERO < 0.
2. **Pagar a Beto** (DEUDA inicial $500) se puede hacer desde la cartera en cualquier momento, en lotes de $500.
3. **Traje de contado** ($4,500) solo se ofrece cuando DINERO ≥ $4,500; el Día 2 (DINERO = $3,000) **solo está disponible el crédito** de $6,000. Es una trampa legible, no un error.
4. **Sin interés oculto:** el crédito cuesta $1,500 más que el contado y se dice en pantalla.

**Presupuesto de referencia (perfil medio, ≈ 90 días)**
| Concepto | Monto aprox. |
|---|---|
| Ingresos: $3,000 + 6 × $6,800 + bonos (≈ $1,300) + aguinaldo $6,000 | **≈ $51,100** |
| Fijos: renta $9,000, comida normal $6,300, traslado $540, cuota del traje $4,800 (con crédito) | ≈ $20,640 |
| **Disponible discrecional** | **≈ $30,460** |
| Deseo total aproximado: 35 citas × $300 = $10,500; 8 regalos × $450 = $3,600; ropa $6,000; sastrería D7 + D16 = $6,000; regalo grande D16 $2,500; ropa D16 $2,000; préstamo Rosy $3,000 | ≈ $33,600 |

Meta de balance: **cobertura del deseo ≈ 80–90 %**; el jugador siempre renuncia a algo. Se mide en el simulador (§14). Nota: los $33,600 no suman 100 % de lo posible; es el "menú completo", no una obligación.

**Deuda al Día 90 (alcanzabilidad de la Ruina por deuda, 05 §2)**
| Escenario | DEUDA al Día 90 |
|---|---|
| Sin crédito, sin préstamo, pagó a Beto | $0 |
| Crédito, con empleo, sin préstamo | $500 + $6,000 − 6 × $800 = **$1,700** |
| Crédito, despedido el Día 50 (3 cuotas pagadas) | $500 + $6,000 − 3 × $800 = **$4,100** (≥ $4,000) |
| Crédito + Don Chucho, con empleo | $1,700 + $4,500 = **$6,200** (≥ $4,000) |
| Sin crédito + Don Chucho | $500 + $4,500 = **$5,000** (≥ $4,000) |

Con deuda ≥ $4,000 la Ruina exige además **DINERO < 0** el Día 90. Si el jugador salda lo suficiente (D16-C, pagos a Beto) o conserva efectivo, esquiva la Ruina por deuda.

### 4.3 Tiempo
**Calendario ficticio** (el juego no nombra el año): **Día 1 = martes 2 de octubre**; Día 90 = domingo 30 de diciembre; Día 91 = lunes 31 de diciembre (epílogo). Con esta asignación los eventos de 04 caen en días coherentes (el sábado del Día 12, el miércoles 12 de diciembre, Nochebuena en lunes, la elección final de viernes a domingo). Día de la semana = `DIA mod 7`: 1 = martes, 2 = miércoles, 3 = jueves, 4 = viernes, 5 = sábado, 6 = domingo, 0 = lunes.

**Bloques**
| Tipo de día | Trabajo fijo | Bloques libres |
|---|---|---|
| Laborable | 9:00–19:00 (no es bloque libre) | **2**: Noche 1 (19:30–22:00) y Noche 2 (22:00–00:30) |
| Fin de semana (`DIA mod 7` = 5 o 6) | No | **3**: Mañana (9–13), Tarde (14–19), Noche (19:30–00:30) |
| **Asueto del call center** (Días 31, 32, 72, 84 y 85) **(jug.)** | No | 3 (como fin de semana) |

Totales: 26 días de fin de semana + 5 asuetos = 31 días de 3 bloques; 59 días laborables de 2 bloques → **211 bloques libres** (≈ 16 por semana, igual que 04 §6).

**Acciones del hub y su costo**
| Acción | Bloques | ENERGIA | Dinero | Notas |
|---|---|---|---|---|
| Cita libre | 1 | −10 | según lugar | §4.5.3 |
| Llamada nocturna a una chica (Amiga o más) | 1 | −5 | $0 | AFI +3 base, sin ropa |
| Mensajes | 0 | 0 | $0 | Máx. 1 intercambio útil por chica por día |
| Cambio de turno con Cami (6–7 p. m.) | 0 (dentro de la jornada) | −3 | $0 | Máx. 2 por semana; cuenta como encuentro |
| Compras en tienda física | 1 | 0 | precio | Probador con consejos del dependiente (§7.4) |
| Compras en línea | 0 | 0 | precio + $40 de envío | Regalos llegan al día siguiente; ropa en 2 días |
| Descansar | 1 | **+25** | $0 | Limpia ánimo Bajo por ENERGIA < 30 |
| Horas extra | 1 | −12 | +$350 | Máx. 1 por día, 4 por semana |
| Chamba (solo DESPEDIDO) | 1 | −12 | +≈ $350 | Cuenta para EMPLEO_TEMP |
| Visitar a papá | 1 | −5 | $0 | Escena; PAPA_AYUDA solo cambia en D8, D17 y las decisiones indicadas |
| Cita con Chela | 1 | −10 | según lugar | Disponible en fin de semana (03) |
| Caminar / quedarse en casa | 1 | +5 | $0 | **Opción por defecto sin costo** |

**Reglas de traslado** (docs/mapas/03): un trayecto ≤ 30 min se absorbe en el bloque; un viaje > 50 min ocupa el bloque entero y cuesta ENERGIA −5; el Metro cierra a las 00:00 (regreso en taxi ≈ $150 o camión nocturno); llegar tarde duplica la penalización con Valeria.

### 4.4 Energía y ánimo
**ENERGIA** (0–100, inicia en 80). **ANIMO** es derivado, no se edita directamente.

**Gastos y recuperación (v0.3)**
| Evento | ENERGIA |
|---|---|
| Jornada laboral | **−6** base, más el costo de cada tono usado (Empatía −3, Protocolo −1, Ingenio −2); promedio ≈ −10 |
| Resultado del día **Bueno** | +5 |
| Resultado del día **Malo** | −10 extra "en la noche" (04) |
| Cita libre / cita con Chela | −10 |
| Llamada nocturna | −5 |
| Horas extra / chamba | −12 por bloque (D6-A: −25 por dos bloques) |
| Viaje largo (> 50 min) | −5 |
| Descansar (1 bloque) | +25 |
| Dormir | Austero +17 / Normal +20 / Bueno +23 (según plan de comida) |
| Caminar o quedarse en casa (1 bloque) | +5 |
| Día de Muertos, "quedarse en casa" (D8) | +20 |

**ANIMO** (se recalcula al iniciar cada bloque libre):
| Estado | Condición | Efecto |
|---|---|---|
| **Alto** | Resultado del día Bueno **y** ENERGIA ≥ 60 | Citas +1 AFI; la llamada de mañana muestra una pista extra |
| **Normal** | Cualquier otro caso | Sin efecto |
| **Bajo** | Resultado del día Malo **o** ENERGIA < 30 | Citas −2 AFI; el reporte del día lo dice con humor |

- El ánimo por **mal día** dura hasta dormir (afecta el resto del día, como pide el diseño) y **no se arrastra** a mañana; el de ENERGIA < 30 se corrige descansando. Esto evita la espiral de muerte.
- **Colapso (ENERGIA = 0):** el siguiente bloque se convierte en descanso forzado (+25), una cita pendiente se cancela con AFI −3 y el diario lo cuenta como comedia. No es game over.
- **Referencia de gasto:** una semana de citas a máxima capacidad consume ≈ 70 de energía sin descansar; el jugador necesita ≈ 3 bloques de descanso por semana. Se valida en el simulador.

### 4.5 Afinidad por chica

#### 4.5.1 Etapas y umbrales
AFI va de 0 a 100 por chica. Las etapas se alinean con los umbrales de 04 y 05 (40 = advertencia y Malo "Frío", 60 = reparación, 75 = Bueno).
| Etapa | AFI | Qué desbloquea | Escena de "momento" |
|---|---|---|---|
| **Conocida** | 0–19 | Encuentros, mensajes | — |
| **Amiga** | 20–39 | Llamadas nocturnas; en D18 aparece la **advertencia** si la elige | Sí (al cruzar 20) |
| **Ligue** | 40–74 | Subtrama D14b (AFI ≥ 40); D18 sin advertencia; reparación posible desde 60 | Sí (al cruzar 40) |
| **Novia** | 75–100 | Final Bueno elegible (con las demás condiciones de §9) | Sí (al cruzar 75) |

Cada cruce de etapa dispara una escena breve (0 bloques) que escribe historia. Si AFI baja de una etapa, no se repite la escena pero sí el cartel de aviso.

#### 4.5.2 Encuentros y chicas activas
- **Encuentro** = escena presencial con la chica (cita libre, evento fijo, cambio de turno de Cami). Mensajes y llamadas **no** cuentan.
- ACTIVA_x = sí al Día 30 si hubo **≥ 2 encuentros** antes (el café del Día 8 cuenta para Valeria).
- ACTIVA_x = no: AFI −2 por semana desde el Día 31 y ruta cerrada el Día 45 (queda como amistad; no puede ser DESTINO en D18), según 04 D3.

#### 4.5.3 Fuentes de afinidad
| Fuente | AFI | Reglas |
|---|---|---|
| **Cita libre** | **3 base** + ropa (−2 a +2) + lugar (0 a +2 si coincide con su "cita ideal") + ánimo (−2 a +1) + taxi (+1, solo Valeria y Rosy, citas de noche) | Rango final 0 a +9 (mín. 0). **Saturación:** 2.ª cita con la misma chica en 7 días, base 2; 3.ª o más, base 1 |
| Evento fijo (D3 a D18) | Valores de 04 §3 | No se saturan |
| **Mensajes** | +1 por intercambio atento, máx. 1 al día y +3 por semana por chica | §6.2 |
| **Llamada nocturna** | +3 base (+2 si ANIMO ≥ Normal) | 1 bloque; sin ropa; máx. 2 por semana por chica |
| **Cambio de turno (Cami)** | +2 | Máx. 2 por semana |
| **Regalo** | **valor de 08 × 3** (−9 a +9) | Una vez por chica cada 7 días; cumpleaños ×2 (Lila Día 18; Rosy Día 44 **(jug.)**); **tope acumulado de +30 por chica** con regalos normales (REGALOS_ACUM_x); no cuentan para el tope los regalos de cumpleaños ni D16-B |
| **Descuido** | −1 por semana tras 10 días sin contacto; −2 por semana si ACTIVA_x = no | "Contacto" = encuentro, llamada o mensaje respondido |
| **Mensaje ignorado (GHOST)** | −1 AFI de esa chica; GHOST +1 | A las 24 h sin responder |
| Elección de CAMINO (D14) | Las demás −15 (−8 si avisa en persona; −20 si por mensaje) | 04 D14 |

**Aclaración sobre ropa:** el término de ropa de una cita es el **resultado del atuendo completo** (§7.3), limitado de −2 a +2 como pide 04 §6.

#### 4.5.4 Cómo se llega a 75 (verificación de alcanzabilidad)
Estimación para una **ruta enfocada** (a validar con el simulador; 04 §6 pedía este cálculo). Se suman los valores de 04 §3 cuando **todos** los eventos compartidos (D8, D15, D17) van con la misma chica.

| Fuente | Lila | Cami | Observación |
|---|---|---|---|
| Primer encuentro (D3) | +5 **(jug.)** | +5 | 04 no fijaba este valor |
| Regalo de cumpleaños (D5) | +18 (libro ilustrado, 3 × 3 × 2) | +9 (regalo normal) | Solo Lila cumple el Día 18 |
| Día de Muertos (D8) | +8 | +8 | Una sola chica por evento (las demás −2) |
| Evento clave (D9) OK | +15 | +15 | |
| Subtrama (D14b) OK | +8 | +8 | |
| Basílica (D15) | +8 | +8 | Una sola chica |
| Nochebuena (D17) | +8 | +8 | Una sola chica |
| **Subtotal fijo** | **70** | **61** | |
| Citas libres necesarias para llegar a 75 | **1** (≈ +7) | **2–3** (≈ +5 c/u) | Más mensajes (+1 a +3 por semana) |
| Resultado | ≥ 75 hacia los Días 60–70 | ≥ 75 hacia los Días 70–80 | |

**Metas del simulador para validar o retocar números** (§14):
| Estrategia | Meta |
|---|---|
| Enfocada en una chica (jugador competente) | AFI ≥ 75 al Día 70 en ≥ 90 % de simulaciones |
| Repartida entre 2 chicas | Ambas ≥ 75 en ≤ 30 % |
| Repartida entre 3 o más | Alguna ≥ 75 en ≤ 15 %; todas ≥ 75 en 0 % |
| Solo mensajes y regalos, sin citas | ≥ 75 en ≤ 10 % (el dinero no compra todo) |
| Ninguna interacción | AFI = 0 en todas y final Solo |

Si repartir entre dos resulta demasiado fácil, se ajustan la **saturación de citas** y el **tope de regalos**; si es imposible, se reduce el castigo de D14 (−15).

#### 4.5.5 Cómo se descubren los gustos
Los valores de 08 son **internos y ocultos**. El jugador los descubre así:
1. Diálogos y mensajes con pistas ("me muero por un libro con dibujos").
2. **Reacción al regalo:** 4 niveles ("le encantó" ≥ +2, "le gustó" +1, "indiferente" 0, "no le gustó" ≤ −1). Quedan registradas en la **libreta de gustos** de cada contacto.
3. Reacción a la prenda: la chica comenta el atuendo en la cita.
4. Consejos del dependiente en tienda física (§7.4) y de Beto (cómicos y a veces equivocados).

#### 4.5.6 Reglas anti-abuso
- Un regalo por chica cada 7 días; tope acumulado de +30 por regalos normales.
- Citas con saturación semanal por chica.
- Mensajes con tope diario y semanal.
- El mismo atuendo más de 4 citas seguidas con la misma chica pierde 1 punto de ropa ("ya te vi con eso").

#### 4.5.7 Feedback
Cada cambio de AFI se muestra como **corazón con barra** (sin número en Modo Dandy) y se registra en el Diario con texto. En Modo Guía se muestra el número.

#### 4.5.8 Chela (chica castigo)
- Su afinidad es **CHELA_AFI** (0–100), con las mismas reglas de regalos y citas pero **sin etapas ni encuentros para ACTIVA**.
- **Aparece de dos formas** (03): cita arreglada por la Tía Lupe hacia el Día 40 si MENT ≥ 4 o GHOST ≥ 3; o voluntaria en cualquier fin de semana.
- Tres escenas guionadas (cita a ciegas, segunda cita, cita de rescate). Cada una: tratarla bien +15, mal −5. La segunda se desbloquea con CHELA_AFI ≥ 15 y la tercera con ≥ 30 **(jug.)**.
- **Con CHELA_AFI ≥ 40** es "aliada": consigue clientes para la sastrería (+1 PAPA_AYUDA, una sola vez).
- **D14-D:** CHELA_AFI +10 si la trata bien (−5 si no). CAMINO = Chela si CHELA_AFI ≥ 40 tras la cita.
- **Final C:** DESTINO = Chela con CHELA_AFI ≥ 70, aun con DESCUBIERTO = sí.
- Sus gustos son baratos (tacos +9, café de olla +6, calcetines estampados +2), así que su ruta cuesta poco dinero. **Meta:** llegar a 70 con 3 escenas buenas (45) + D14-D (10) + 2 citas o regalos (≥ 15) en ≥ 70 % de las simulaciones que la buscan.
- Si el jugador la trata mal, **pierde ENERGIA** (03); no es un callejón sin salida: la cita siempre regresa al calendario.

---

## 5. Call center (por elección de respuestas)

### 5.1 Principio
No es un minijuego aparte: es un **escenario más de elección**. Cada día laborable el Dandy atiende **una llamada-escena** de 3 a 5 líneas con **dos decisiones**. Las llamadas guionadas (D1 con Valeria, D6, D9-Cami) son los picos; las demás salen de plantillas. El agente trata al cliente de **"usted"**; el cliente puede tutearlo (única excepción de tratamiento, 00-historia §8).

### 5.2 Tipos de cliente (pista en la primera línea y en un icono del monitor)
| Tipo | Qué necesita | Frase típica (ejemplo) |
|---|---|---|
| **Molesto** | Ser escuchado | "¡Llevo tres días con el cargo duplicado!" |
| **Apurado** | Rapidez | "Tengo cinco minutos, ¿me lo resuelve ya?" |
| **Confundido** | Claridad | "No entiendo qué me cobraron" |
| **Bromista** | Conexión y humor | "¿Y usted también odia las filas?" |

### 5.3 Los tres tonos
| Tono | Qué es | Costo de ENERGIA |
|---|---|---|
| **Empatía** | Escucha, reconoce el sentimiento | −3 |
| **Protocolo** | Sigue el guion, resuelve | −1 |
| **Ingenio** | Atajo creativo o humor | −2 |

En clientes Molesto y Apurado aparece a veces una **4.ª opción "Promesa falsa"**: da un resultado inmediato bueno (S+2, R−2, T+2), pero **MENT +1** y una queja escalada: REP −3 dos días después.

### 5.4 Matriz de efectos (S, R, T) por decisión
Cada decisión suma puntos a tres marcadores del día: **S** (cliente satisfecho), **R** (caso resuelto), **T** (tiempo de atención).
| Tipo | Empatía | Protocolo | Ingenio |
|---|---|---|---|
| Molesto | (+2, +1, −1) | (−1, +2, +1) | (−1, 0, +1) |
| Apurado | (+1, 0, −1) | (0, +2, +1) | (+1, 0, +2) |
| Confundido | (+1, +1, −1) | (0, +2, +1) | (−1, −1, +1) |
| Bromista | (+1, 0, −1) | (−1, +1, +1) | (+2, +1, +1) |

**Marcas del día** (se suman las dos decisiones):
- **S ✓** si S ≥ 1 · **R ✓** si R ≥ 2 · **T ✓** si T ≥ 0.
- **Resultado del día:** **Bueno** = 3 marcas · **Regular** = 2 marcas · **Malo** = 0 o 1 marcas.

**Combinaciones perfectas (3 marcas)** por tipo: Molesto: Empatía + Protocolo. Apurado: Empatía + Protocolo, o Protocolo + Ingenio. Confundido: Empatía + Protocolo. Bromista: Protocolo + Ingenio, o Ingenio + Ingenio. El diseño enseña "escucha y luego resuelve" con excepciones (Bromista). El orden de las dos decisiones no cambia la suma. El simulador revisa que cada tipo tenga al menos una combinación perfecta y que ≥ 40 % de las combinaciones totales den Regular o mejor.

### 5.5 Métricas del call center
| Métrica | Cómo se calcula | Para qué sirve |
|---|---|---|
| **Satisfechos (SAT %)** | % de días de la quincena con S ✓ | Reporte de Barrera |
| **Resueltos (RES %)** | % con R ✓ | Reporte de Barrera |
| **Tiempo medio (TMO, min)** | 7 − T del día (mín. 3, máx. 11); promedio de la quincena | Reporte de Barrera |
| **Resultado del día** | Bueno / Regular / Malo | ENERGIA, ANIMO, REP |
| **Días buenos de la quincena** | Conteo | Bono de racha ($200 si ≥ 7) |

**Reputación (REP, 0–100, inicia en 50)**
| Evento | REP |
|---|---|
| Semana con **≥ 4** días Buenos | +2 (04 §6) |
| Semana con **≥ 3** días Malos | −2 |
| ESTILO ≥ 60 al cierre de la semana **(jug.)** | +1 |
| Ignorar un mensaje de Barrera | −3 |
| Horas extra (cada bloque, máx. +3 por semana) **(jug.)** | +1 |
| Queja escalada por "Promesa falsa" | −3 |
| Eventos guionados (D1, D4-C, D6, D9-Cami, etc.) | Valores de 04 §3 |

**Revisiones de REP (fijas):** Día 50 y Día 75. **REP < 20 = DESPEDIDO.** Entre revisiones REP sube y baja, pero solo se evalúa en esas fechas.
**Bono quincenal:** $300 si REP ≥ 60 en el corte; $200 extra por racha. **Reporte de Barrera** al cobrar (SAT, RES, TMO, REP y bono).

### 5.6 Qué decide el desempeño
| Resultado del día | ENERGIA | ANIMO (resto del día) | REP / dinero |
|---|---|---|---|
| Bueno | +5 | Alto si ENERGIA ≥ 60 | Cuenta para la semana y para la racha |
| Regular | 0 | Normal | Sin cambio |
| Malo | −10 extra | Bajo | Cuenta para la semana |

### 5.7 Contenido necesario (para v0.2)
- **24 plantillas** (4 tipos × 6 motivos: cargo duplicado, falla de servicio, tarjeta bloqueada, paquete perdido, cobro de seguro, cancelación). Sin repetir el mismo motivo tres días seguidos.
- Cada plantilla trae 2 puntos de decisión, 3 respuestas por punto y una línea de reacción por combinación (≈ 9).
- Algunas llamadas con gancho (un cliente que luego reaparece en la historia): a definir por historia.

### 5.8 Eventos de trabajo (fuera de la llamada)
- **Mensajes de Barrera** (turnos, regaños, bonos): responder cuesta ENERGIA −2; ignorar REP −3.
- **Horas extra** (oferta de Barrera): §4.2 y D6.
- **Despidos:** D11 (Día 50) y revisión del Día 75.
- **Cami y el cambio de turno:** §4.5.3.

---

## 6. Celular interactivo

### 6.1 Aplicaciones
| App | Función |
|---|---|
| **Mensajes** | Chats con las chicas, Beto, papá, Barrera, Tía Lupe. Responder, ignorar o mentir |
| **Llamadas** | Llamar a una chica (Amiga o más; consume bloque) o contestar una que entra (§6.3) |
| **Contactos** | Ficha de cada chica: etapa, **libreta de gustos**, última interacción. **Selector de D14 y D18** (solo chicas con ACTIVA_x = sí; Chela si la conoció) |
| **Tienda** | Regalos y ropa en línea (§7) |
| **Cartera** | DINERO, DEUDA, plan de comida, pagos a Beto, historial de gastos |
| **Calendario** | Días, quincenas, eventos fijos, cumpleaños, bloques libres |
| **Trabajo** | Reporte de Barrera, métricas del call center |
| **Diario del Dandy** | Resumen narrativo y galería de finales |

### 6.2 Mensajes
- Un mensaje entrante espera **24 horas de juego** (hasta el amanecer siguiente). Si no se responde: **GHOST +1** y AFI −1 de esa chica.
- **Opciones de respuesta (hasta 3):**
| Opción | AFI | MENT | Notas |
|---|---|---|---|
| **Atento** | +1 (máx. 1 al día, +3 por semana) | 0 | Cuenta como contacto |
| **Breve / casual** | 0 | 0 | Cuenta como contacto; evita GHOST |
| **Mentira cómoda** | +1 | **+1** | Sale de un compromiso; deja una "mina" para la crisis del Día 60 |
- **Ignorar** a Barrera: REP −3. **Ignorar** a papá: PAPA_AYUDA no cambia, pero acumula culpa para D7 (solo sabor narrativo).
- **Mensajes cruzados (RIESGO_DESCUBRIR = sí):** el celular empieza a recibir mensajes en el chat equivocado; es comedia nerviosa y anuncia D12/D13.

### 6.3 Llamadas
- **Entrantes:** una chica llama (Amiga o más). Contestar: +2 AFI, ENERGIA −3, sin bloque. No contestar: GHOST +1 si es la 2.ª perdida seguida.
- **Salientes (nocturnas):** 1 bloque; +3 base (+2 con ANIMO ≥ Normal); máx. 2 por semana por chica.
- **Llamada de don Anselmo (D7)** y **nota de voz de Rosy (D15)** son escenas guionadas.

### 6.4 Grupo "Los Archivos del Dandy"
Aparece únicamente en el final S (§9). No es mecánica jugable: es la pantalla de cierre.

---

## 7. Compras: regalos, ropa y accesorios

### 7.1 Catálogo
Catálogos completos en docs/historia/08-gustos-ropa-regalos.md (15 prendas y 13 regalos, con valores por chica). Los precios de 08 son la referencia; los definitivos irán a docs/balance/.
- **Ropa** (escala −2 a +2): traje, saco de cuadros, chaleco, corbata de moño, pañuelo, mancuernillas, sombrero, zapatos bicolor, reloj, cárdigan, hoodie, tenis, calcetines, pin, gabardina.
- **Regalos** (escala −3 a +3): libreta, suculenta, peluche, figura de arte-juguete, rosas, perfume, joyería, entradas, videojuego, tacos, serenata, libro ilustrado, café de olla.

### 7.2 Regalos
- AFI = **valor × 3** (−9 a +9), una vez por chica cada 7 días, tope de +30 por chica con regalos normales (§4.5.3).
- **Cumpleaños:** ×2 (Lila, Día 18, "regalo impulsivo" D5; Rosy, Día 44 **(jug.)**).
- Un regalo caro a quien no lo valora **resta** (p. ej. joyería a Cami: −6). Es comedia y un costo real.
- **Fechas con oportunidad de regalo** (08 §4): Día 18, Día 44, Días 31–32 (ofrenda; 08 dice "32–33", ver §15), Día 72, Día 80 (aguinaldo), Día 84.
- **Entrega:** en tienda, inmediata (1 bloque); en línea, al día siguiente ($40 de envío).

### 7.3 Ropa, atuendo y ESTILO
**Atuendo por ranuras** (7): Principal (traje, saco, cárdigan, hoodie) · Capa (chaleco, gabardina) · Cuello (corbata de moño o pañuelo) · Cabeza (sombrero) · Calzado (zapatos o tenis) · Detalle (calcetines o pin) · Fino (mancuernillas o reloj).

**Término de ropa de una cita** = `redondear( suma de valores de las prendas puestas ÷ 3 )`, **limitado de −2 a +2**. Con tres prendas buenas ya se llega a +1 o +2: no hace falta comprar todo.
- Ejemplo Lila: cárdigan +2, corbata de moño +2, pin +2, tenis +1 = 7 ÷ 3 ≈ 2,33 → **+2** (costo ≈ $2,170).
- Ejemplo Valeria: traje +2, mancuernillas +2, zapatos bicolor +2, pañuelo +1 = 7 ÷ 3 → **+2** (costo ≈ $6,850).
- Las mismas prendas con Cami: traje −1, mancuernillas −2, zapatos −1, pañuelo −1 = −5 ÷ 3 → **−2**. **Un atuendo no sirve para todas** (diseño intencional).
- **El jugador elige el atuendo antes de cada cita** (pantalla "¿Qué te pones?"). La prenda cuenta solo en citas donde la usa (08 §3.1).
- Regla anti-abuso: el mismo atuendo más de 4 citas seguidas con la misma chica pierde 1 punto de ropa.

**ESTILO (global)** = `mín(100, 40 + Σ mín(25, ⌊precio ÷ 100⌋))` sobre las prendas **poseídas**. El traje de $4,500 aporta +25 (tope), un saco de $1,800 aporta +18. No da AFI; sirve para REP (§5.5) y como indicador de "qué tan arreglado se ve". Otras fuentes: D2-B +10, D14-C +5, D16-D +20.

### 7.4 Tienda física y probador
- La tienda física cuesta 1 bloque. Ofrece **probador**: el dependiente da un consejo sobre una chica elegida (etapa Amiga o más): "para esa señorita yo me iría por algo más…". Revela **un** gusto (en Modo Dandy, 25 % de consejos equivocados y cómicos).
- Los textos de venta de la tienda del juego (ficticia, sin marcas) usan tono de tienda.

### 7.5 Compras y recursos
- Comprar compite con renta, comida, cuota del traje y la sastrería (PAPA_AYUDA).
- Con DINERO ≤ 0 se bloquea el catálogo y se ofrecen opciones gratis (tacos baratos, café de olla de $100, caminata, mensaje sincero).
- **Traje a crédito** = un solo crédito de $6,000 (no dos deudas).

### 7.6 Regla de DLC cosmético (sin pay-to-win)
Las prendas de pago (docs/03-monetizacion.md) **reutilizan** los valores de una prenda base equivalente y **no añaden ranuras ni superan** el valor máximo de su categoría. No hay regalos de pago ni dinero ni energía vendidos. Toda prenda de pago se puede igualar sin pagar.

---

## 8. Calendario de 90 días

### 8.1 Estructura (de 00-historia §5)
| Acto | Días | Fechas | Bloques libres | Qué pasa |
|---|---|---|---|---|
| 1 | 1–30 | 2 oct – 31 oct | **68** (8 días de fin de semana × 3 + 22 laborables × 2) | Presentación, primeras citas, doble agenda, llamada del padre |
| 2 | 31–60 | 1 nov – 30 nov | **70** (8 de fin de semana + 2 asuetos = 10 días × 3 + 20 laborables × 2) | Día de Muertos, eventos clave, despidos, confesión, crisis |
| 3 | 61–90 | 1 dic – 30 dic | **73** (10 de fin de semana + 3 asuetos = 13 días × 3 + 17 laborables × 2) | Ultimátum, subtramas, aguinaldo, Nochebuena, elección final |
| Epílogo | 91 | 31 dic | — | Escena de cada final |

Total: 68 + 70 + 73 = **211 bloques libres**, calculados con la regla `DIA mod 7` y los asuetos de §4.3. La tabla oficial por día irá en docs/balance/06-calendario.

### 8.2 Eventos fijos y bloques que ocupan
`DIA mod 7` da el día de la semana (1 = mar, 2 = mié, 3 = jue, 4 = vie, 5 = sáb, 6 = dom, 0 = lun).
| Día | Fecha / día | Evento | Bloques ocupados | Notas |
|---|---|---|---|---|
| 1 | 2 oct, mar | D1 Llamada de Valeria | 0 (dentro de la jornada) | |
| 2 | 3 oct, mié | D2 El traje | 1 | Solo crédito (§4.2) |
| 3–14 | oct | D3 Primeros encuentros | 1 por encuentro | Valeria reaparece el Día 8 |
| 12 | 13 oct, sáb | **D4 ★ Doble agenda** | 2 (Tarde y Noche) | |
| 14 | 15 oct, lun | Quincena #1 | 0 | $6,800 − cuota |
| 18 | 19 oct, vie | D5 Regalo / cumpleaños de Lila | 1 | |
| 22 | 23 oct, mar | D6 Horas extra o cita | 1–2 | |
| 29 | 30 oct, mar | Quincena #2 | 0 | |
| 30 | 31 oct, mié | **D7 ★ Don Anselmo** | 1 (llamada); 2 si "Voy para allá" | |
| 31–32 | 1–2 nov, jue-vie | **D8 ★ Día de Muertos** (asueto) | 1–3 (por elección) | Renta el Día 31 |
| 40 | 10 nov, sáb | D9 ★ Xochimilco (Lila) | 2 (viaje largo) | |
| ~40 | 10 nov | Cita arreglada con Chela (si MENT ≥ 4 o GHOST ≥ 3) | 1 | |
| 42 | 12 nov, lun | D9 ★ Expo de Dalia | 1 (Noche 1) | |
| 44 | 14 nov, mié | D9 ★ Estudio de Rosy (cumpleaños) | 2 | Quincena #3 |
| 48 | 18 nov, dom | D9 ★ Cena en Lomas (Valeria) | 2 (Tarde y Noche) | Taxi (mapas 03) |
| 50 | 20 nov, mar | D9 ★ Cami + D11 + **revisión de REP #1** | 1 | |
| 54 | 24 nov, sáb | D10 Chequeo de riesgo | 0 (automático) | |
| 55 | 25 nov, dom | **D12 ★ Confesar** (si RIESGO) | 1 | |
| 59 | 29 nov, jue | Quincena #4 | 0 | |
| 60 | 30 nov, vie | **D13 ★ Capturas** (si RIESGO) | 2 | |
| 61 | 1 dic, sáb | **D14 ★ Ultimátum** + renta | 1 | Paso 3: hasta el Día 72 |
| 62–76 | 2–16 dic | **D14b ★ Subtramas** | 2 por chica activa con AFI ≥ 40 | La de CAMINO queda garantizada |
| 72 | 12 dic, mié | D15 Basílica (asueto) | 2 | Rosy canta si es ACTIVA y va con él |
| 74 | 14 dic, vie | Quincena #5 | 0 | |
| 75 | 15 dic, sáb | **Revisión de REP #2** | 0 (automático) | |
| 78 | 18 dic, mar | **D15b ★ Posada** (CAMINO = Abierto) | 2 | |
| 80 | 20 dic, jue | **D16 ★ Aguinaldo o finiquito** | 1 | Hasta 2 opciones (§8.3) |
| 84 | 24 dic, lun | D17 Nochebuena (asueto) | 1 | |
| 88–90 | 28–30 dic, vie-dom | **D18 ★ Elección final** | 1 | |
| 89 | 29 dic, sáb | Quincena #6 | 0 | Cobra y cuota |
| 90 | 30 dic, dom | **Resolución** (§9) | — | |
| 91 | 31 dic, lun | Epílogo | — | |

**Verificación contra el reloj:** el Día 12 es sábado; el Día 40, sábado; el Día 48, domingo (cena familiar); el Día 72, miércoles; el Día 84, lunes. Todos coherentes.

### 8.3 Reglas de ventana (límite de tiempo para cerrar rutas)
| Ventana | Regla |
|---|---|
| **Días 1–30** | Cada chica necesita ≥ 2 encuentros para ser ACTIVA. Quien no lo logre baja 2 por semana desde el Día 31 |
| **Día 45** | Se cierra la ruta de las chicas inactivas (solo amistad) |
| **Día 54** | Chequeo de riesgo (MENT ≥ 3 y ≥ 3 chicas con AFI ≥ 40) |
| **Días 61–72** | **D14** se dispara obligatoriamente el Día 61 en el primer bloque libre. El paso 3 ("avisar a las otras") se puede posponer hasta el Día 72; si llega el Día 72 sin avisar, se aplica "avisar por mensaje" automáticamente **(jug.)** |
| **Días 62–76** | Subtramas D14b (límite para EV3) |
| **Día 78** | La posada resuelve CAMINO = Abierto |
| **Día 80** | D16: último momento para ayudar a la sastrería. Las opciones que cuestan más que el dinero disponible aparecen bloqueadas y se ofrece una gratis. El jugador elige **hasta 2** opciones: A sastrería $3,000, B regalo grande $2,500, C pagar deuda (hasta $3,000), D ropa $2,000 **(jug.)** |
| **Días 88–90** | Elección final (hasta 3 intentos con Chela) |
| **Día 90** | Resolución en cascada. Tiempo agotado sin responder: DESTINO automático (04 D18) |

### 8.4 Distribución estimada del tiempo (para validar en el simulador)
De 211 bloques libres: eventos fijos ≈ 28 · descanso ≈ 36 · citas libres ≈ 40 · horas extra ≈ 10 · compras ≈ 10 · mensajes y llamadas nocturnas ≈ 15 · resto (caminar, casa, visitar a papá) ≈ 72.

---

## 9. Desenlaces (22)

Referencia canónica: docs/historia/05-finales.md. Este GDD fija la **forma numérica** de evaluarlos.

### 9.1 Los 22 finales
| # | ID | Título (05) | Condición clave |
|---|---|---|---|
| 1 | LIL-B | Tinta compartida | DESTINO = Lila, cascada Bueno |
| 2 | LIL-N | Amigos de tinta | DESTINO = Lila, Neutro |
| 3 | LIL-M | Borrón | DESTINO = Lila, Malo |
| 4 | DAL-B | Tinta y aguja | DESTINO = Dalia, Bueno |
| 5 | DAL-N | Cómplices | DESTINO = Dalia, Neutro |
| 6 | DAL-M | Cuenta saldada | DESTINO = Dalia, Malo |
| 7 | ROS-B | Dueto | DESTINO = Rosy, Bueno |
| 8 | ROS-N | Pista de baile | DESTINO = Rosy, Neutro |
| 9 | ROS-M | Telón | DESTINO = Rosy, Malo |
| 10 | VAL-B | Sin máscaras | DESTINO = Valeria, Bueno |
| 11 | VAL-N | Contactos | DESTINO = Valeria, Neutro |
| 12 | VAL-M | Cuenta cancelada | DESTINO = Valeria, Malo |
| 13 | CAM-B | Turno compartido | DESTINO = Cami, Bueno |
| 14 | CAM-N | Compañeros | DESTINO = Cami, Neutro |
| 15 | CAM-M | Renuncia | DESTINO = Cami, Malo |
| 16 | **R1** | Ruina en soledad | Ruina y no R2 |
| 17 | **R2** | Ruina con compañía | Ruina y hay chica con ACTIVA, AFI ≥ 75, EV = OK y (no descubierto, o DISCULPA_x, DISCULPA_GENERAL o CONFESADA_x) |
| 18 | **S** | Capturas de pantalla | DESCUBIERTO sin reparar (y DESTINO ≠ Chela) |
| 19 | **C** | El taco de la justicia | DESTINO = Chela con CHELA_AFI ≥ 70 |
| 20 | **G1** | El Sastre (verdadero) | Solo, SALVADA, MENT ≤ 1 |
| 21 | **G2** | Sastre a medias | Solo, TRASPASADA, o SALVADA con MENT ≥ 2 |
| 22 | **G3** | El último botón | Solo, PERDIDA |

Cada final Malo de una chica tiene **dos variantes**: FALLO (el evento salió mal) y Frío (AFI < 40 con EV ≠ FALLO). Son 5 variantes extra de texto, no finales nuevos (el conteo oficial sigue en 22).

### 9.2 Cascada global (se evalúa el Día 90; el primero que se cumple gana)
| Paso | Final | Condición exacta |
|---|---|---|
| 1 | **Ruina** (R1 o R2) | (DESPEDIDO = sí **y** EMPLEO_TEMP = no) **o** (DINERO < 0 **y** DEUDA ≥ $4,000) |
| 2 | **Chela (C)** | DESTINO = Chela (con CHELA_AFI ≥ 70); aplica aunque DESCUBIERTO = sí |
| 3 | **Secreto (S)** | DESCUBIERTO = sí **y no** REPARADO **y no** "Solo asumido" |
| 4 | **Final de una chica** | DESTINO = X; cascada por chica (§9.3) |
| 5 | **Solo con crecimiento** (G1/G2/G3) | DESTINO = Solo (si DESCUBIERTO = sí, DISCULPA_GENERAL = sí) |

- **EMPLEO_TEMP = sí** si hizo ≥ 4 chambas desde el despido y ≥ 1 en los últimos 14 días. Con EMPLEO_TEMP = sí no cae en Ruina **por despido**; la Ruina por deuda se evalúa aparte.
- **REPARADO** (DESTINO = X) = (DISCULPA_GENERAL **o** DISCULPA_x **o** CONFESADA_x) **y** AFI_X ≥ 60. Rebaja el final a **máximo Neutro**. Con AFI_X < 60 y descubierto sin reparar, va a S.
- **"Solo asumido"** (DESTINO = Solo) = DISCULPA_GENERAL = sí.
- Si DESTINO = Chela con CHELA_AFI < 70 (no debería ocurrir), pasa a Solo (paso 5).

### 9.3 Cascada por chica (paso 4; de arriba hacia abajo)
| Orden | Final | Condición |
|---|---|---|
| 1 | **Malo** | AFI_X < 40 **o** EV_X = FALLO |
| 2 | **Bueno** | AFI_X ≥ 75 **y** EV_X = OK **y** EV3_X ≠ FALLO **y** MENT ≤ 3 **y** no REPARADO |
| 3 | **Neutro** | Todos los demás casos |

**Neutro "rebajado"** (línea extra de epílogo): MENT > 3, EV3 = FALLO, REPARADO, EV = NEUTRO con AFI ≥ 75, o AFI 40–74 con EV = OK (05 §4).

### 9.4 Epílogo variable de la sastrería
Se añade a cualquier final (chica, Chela, S, Solo): SALVADA, TRASPASADA o PERDIDA (05 §4, tabla de epílogos).
**Cómo se llega a SALVADA (PAPA_AYUDA ≥ 4):** ejemplo típico = D7-A (+2, ≈ $3,000) + D16-A (+2, $3,000) = 4. Costo ≈ $6,000 de los ≈ $30,000 discrecionales (20 %). Otras fuentes: D8 (+1), D17 (+1), Chela aliada (+1), "Voy para allá" (+1). El tope es 5.

### 9.5 Cobertura y pruebas de resolución
- La cascada cubre **todas las combinaciones** de DESTINO × DESCUBIERTO × REPARADO × Ruina × SASTRERIA × MENT × AFI × EV (05 §5).
- **Prueba automática (v0.4):** el simulador enumera ≥ 5,000 estados sintéticos y comprueba que **exactamente un final** se asigna a cada uno (sin huecos ni solapes). Meta: 100 %.
- **Prueba de alcance:** existe al menos **una trayectoria de prueba** para cada uno de los 22 finales y las 5 variantes de Malo (Anexo B).

### 9.6 Galería y rejugabilidad
- Galería de finales (x / 22 más variantes), desbloqueada al verlos y guardada en el perfil global (no en la partida).
- **Rejugar desde un punto ★:** cargar un autoguardado ★ para cambiar una decisión (§10).
- Sin "Nueva Partida+" con ventajas: no se heredan dinero, afinidad ni tiempo.

---

## 10. Guardado y respaldos (backups)

### 10.1 Objetivo
**No perder el avance** por un cierre, un error o una reinstalación. Los respaldos pertenecen al jugador: archivos suyos, sin cuenta ni servidor propio.

### 10.2 Tipos de guardado
| Tipo | Cuándo | Cantidad |
|---|---|---|
| **Manual** | En cualquier momento desde la pausa (guarda también la posición exacta en la escena) | **10 ranuras** con nombre, miniatura, Día, fecha del juego, chica de CAMINO, tiempo jugado |
| **Autoguardado diario** | Al amanecer y al cerrar el día | 3 ranuras rotativas "Auto 1–3" |
| **Autoguardado ★** | **Antes** de mostrar las opciones de cada decisión ★ de 04 | Últimos 10 puntos ★ ("Puntos de decisión") |
| **Respaldo automático al salir** | Al cerrar el juego | Copia de las 10 ranuras manuales a `backups/` (5 últimas) |

### 10.3 Contenido de un guardado
- Estado completo: todas las variables de §4.1, inventario y ropa, atuendo actual, libreta de gustos, historial de mensajes, calendario de bloques usados, posición de la escena y semilla aleatoria (si hay plantillas aleatorias).
- Metadatos: versión del juego, **versión de esquema**, fecha real y huella de integridad (suma de verificación **SHA-256**; no es un secreto ni un token).
- Formato: JSON comprimido (decisión final en v0.1). Ubicación: carpeta de usuario del juego (`user://` de Godot).
- **Escritura atómica:** se escribe a un archivo temporal, se verifica y se renombra; se conserva el `.bak` de la ranura anterior.
- **No se guardan** contraseñas, tokens, cuentas de Steam ni datos de pago.

### 10.4 Exportar e importar (backups)
| Función | Comportamiento |
|---|---|
| **Exportar respaldo** | Genera un archivo `.dandybak` (paquete con las ranuras elegidas, el perfil/galería opcional y metadatos) en la carpeta que elija el jugador |
| **Importar respaldo** | Valida versión y huella; muestra vista previa (Día, chica, fecha) y deja elegir qué ranuras restaurar |
| **Seguridad al importar** | Antes de sobrescribir hace un respaldo automático de las ranuras actuales; nunca sobrescribe sin confirmación |
| **Compatibilidad** | Migra esquemas **viejos** a la versión actual; rechaza esquemas **más nuevos** con un mensaje claro |
| **Corrupción** | Si la huella no coincide, intenta el `.bak`; si falla, avisa y no borra nada |

### 10.5 Steam Cloud
- Sincronización de las 10 ranuras manuales y del perfil con **Steam Cloud** (configuración en Steamworks; cuotas por verificar).
- Conflicto entre nube y local: pantalla "¿Cuál conservar?" con Día y tiempo jugado de cada una; **nunca se descarta una sin avisar**.
- Es opcional: sin Steam o con la nube desactivada, el juego funciona con archivos locales y el exportar/importar manual.

### 10.6 Interfaz
- Pantalla "Guardar / Cargar" con miniaturas y campo de nota.
- Menú "Respaldos": exportar, importar, abrir carpeta, ver respaldos automáticos.
- Aviso discreto al autoguardar ("Guardado ★").
- **Perfil global** separado de la partida: galería de finales, ajustes, modo de dificultad.

### 10.7 Criterios de aceptación
1. Cerrar el juego a la fuerza durante un autoguardado **no corrompe** la ranura anterior.
2. Un respaldo exportado en una PC se importa en otra con el mismo estado (prueba de ida y vuelta, 100 %).
3. Un guardado de la v0.N carga en la v0.N+1 tras la migración.
4. Cargar un punto ★ y elegir otra opción cambia el resultado según las reglas de §3.4.

---

## 11. Arte (objetivo)
- **Estilo:** **hiperrealista con inspiración de anime**, fiel a las imágenes de referencia de Leonardo (docs/00-referencias-visuales.md) como **rediseño estilizado**: conserva paleta, peinado y actitud, no es un retrato. Los personajes son ficticios.
- **No usar** la marca de agua de la imagen 03. **No copiar** material con derechos. Sin marcas registradas ni personas reales (00-historia §8).
- **Chela:** ficha de arte sin adjetivos físicos negativos; el humor recae en sus modales y en la vanidad del Dandy (03).
- **Fuentes de arte:** docs/diseno/ (dirección de arte, identidad visual, fichas, protagonista, escenarios, UI/UX, iconografía) y docs/mapas/ (escenarios ESC-nn).
- **Requisitos de jugabilidad para el arte:**
  - **Sprites por capas** (base, expresiones, atuendo) para soportar las 7 ranuras de ropa de §7.3.
  - **Iconografía** de costo (dinero, bloque, energía), ánimo (3 estados), etapa de afinidad (4) y máscara de mentira.
  - **Resolución base** 1920 × 1080, escalado 16:9 y 16:10.
  - **Accesibilidad:** tamaño de texto ajustable, alto contraste, modo daltónico (los estados no dependen solo del color).
- Cualquier cambio de arte que afecte al sistema de ropa se coordina con diseno antes de producir.

---

## 12. Motor y plataforma
- **Propuesto: Godot 4** (gratuito, sin regalías). **Aún no confirmado**; se confirma con un prototipo (spike) al inicio de v0.1.
- **Plataforma:** PC (Windows x64), distribución en Steam. Sin versión móvil. Steam Deck y Linux, como mejora opcional.
- **Criterios de viabilidad de Godot 4 (se verifican en el spike):**

| Criterio | Prueba |
|---|---|
| Diálogos con elecciones y flujo ramificado | Escena con 3 opciones y 3 saltos, datos externos, 60 FPS |
| Datos de balance externos (CSV/JSON) | Cambiar un valor sin recompilar |
| Guardado atómico y respaldos | §10.7 |
| Integración Steam (nube, logros) | Extensión de la comunidad (p. ej. GodotSteam); verificar versión compatible |
| Simulador de balance en modo headless | Ejecutar ≥ 1,000 partidas simuladas en < 5 min |
| Localización | Textos en tablas (CSV/PO); ES-MX primero, EN después |

- **Arquitectura propuesta (sin código):**
  - **Guion y decisiones como datos** (registros de §3.4), no embebidos en el código.
  - **Balance como datos** (los CSV de docs/balance/).
  - Núcleo de estado (variables de §4.1) independiente de la interfaz, para poder simularlo.
  - Pruebas automatizadas con un framework de pruebas de Godot (GUT o GdUnit4).
- **Decisión pendiente:** sistema de diálogos propio o complemento (p. ej. Dialogic 2) → se decide en el spike.
- **Sin telemetría remota por defecto**; las métricas de balance salen del simulador y de pruebas con jugadores voluntarios.

---

## 13. Versiones (roadmap funcional)
| Versión | Contenido | Criterio de salida (medible) |
|---|---|---|
| **v0.1** | Spike de Godot; motor de escenas + elección de respuestas; variables de §4.1; **guardado** (manual, auto, ★) | Spike pasa los criterios de §12; ida y vuelta de guardado 100 % |
| **v0.2** | Celular (mensajes, llamadas, contactos, cartera); **call center** (24 plantillas); Valeria con su ruta corta (D1, D8) | 59 días laborables jugables; REP y bonos funcionan |
| **v0.3** | Las 5 chicas + Chela; afinidad por etapas; compras y ropa; atuendo; calendario completo con eventos fijos | AFI alcanzable según §4.5.4; presupuesto de §4.2 validado |
| **v0.4** | Ramas, desenlaces (22), reparación, ruina, posada; **respaldos** (exportar/importar, Steam Cloud) | Prueba de cobertura 100 % (§9.5); §10.7 completa |
| **v0.5** | Arte final, audio, **balance** (todas las metas de §14) | Metas del simulador cumplidas; 5 jugadores externos completan una partida |
| **v1.0** | Build para Steam | Checklist de lanzamiento (docs/04-plan-desarrollo.md); aprobación de Leonardo |

*Alinear fechas e hitos con docs/04-plan-desarrollo.md (no modificado aquí).*

---

## 14. Balance, medición y pruebas

### 14.1 Archivos de balance (por crear: docs/balance/)
Esta sesión solo escribió el GDD. Los números provisionales de las secciones anteriores deben migrar a:
| Archivo | Contenido |
|---|---|
| 00-parametros-globales | Valores iniciales, límites, topes, bandas de ENERGIA y ANIMO |
| 01-economia | Ingresos, egresos, deudas, aguinaldo, ruina, presupuesto de referencia |
| 02-tiempo-y-energia | Bloques por día, asuetos, costos de acción, recuperación |
| 03-call-center | Tipos de cliente, matriz S/R/T, umbrales, REP, bonos, plantillas |
| 04-afinidad | Etapas, fuentes, saturación, decaimiento, tope de regalos, cita base |
| 05-ropa-y-regalos | Catálogo con precios finales y valores por chica (de 08) |
| 06-calendario | Tabla de §8.2 con bloques exactos y conteo por acto |
| 07-finales-y-umbrales | Cascada del Día 90 con todos los umbrales |
| 08-simulaciones | Perfiles de jugador, metas y resultados de cada corrida |

### 14.2 Perfiles del simulador (para validar las metas)
| Perfil | Comportamiento | Resultado esperado |
|---|---|---|
| Enfocado | Una chica, citas y regalos al gusto, call center competente | Final Bueno de esa chica en ≥ 60 % (si EV = OK) |
| Repartido en 2 | Dos chicas, paridad | Neutro o Bueno de una; ambas ≥ 75 en ≤ 30 % |
| Repartido en 3+ | Todas | Neutro mayoritario; posible S |
| Mentiroso | Mentiras para evitar conflictos | RIESGO = sí en ≥ 70 %; S o reparación |
| Gastador | Compra sin freno | Ruina en ≥ 30 % de las corridas con crédito y préstamo |
| Ahorrador | Gasto mínimo | Sin Ruina; AFI bajo; Neutro o Solo |
| Descuidado en el trabajo | Tonos al azar | DESPEDIDO en 15–40 % |
| Solitario | Ninguna chica | G1/G2/G3 según SASTRERIA |

### 14.3 Métricas objetivo
| Métrica | Meta | Cómo se mide |
|---|---|---|
| Cobertura del deseo (dinero) | 80–90 % | Simulador |
| Despidos | 5–15 % de jugadores competentes; 15–40 % de descuidados | Simulador |
| Ruina | 5–10 % en partidas normales | Simulador |
| Finales vistos en 5 partidas de un jugador nuevo | ≥ 8 de 22 | Pruebas con jugadores |
| Duración de una partida completa | 8–12 h | Pruebas con jugadores |
| Colapso (ENERGIA = 0) | < 1 por partida (jugador normal) | Simulador |

### 14.4 Pruebas de aceptación de reglas
1. Exactamente un final por estado (§9.5).
2. Una trayectoria de prueba por final (Anexo B).
3. Ninguna ruta sin salida (§3.5).
4. Los topes (dinero, AFI, ENERGIA, PAPA_AYUDA) se aplican siempre (§3.4).
5. Guardar y cargar conserva todas las variables (§10.7).

---

## 15. Discrepancias y decisiones pendientes

### 15.1 Decisiones de jugabilidad que historia o Leonardo deben confirmar
| # | Tema | Decisión de este GDD | A quién |
|---|---|---|---|
| 1 | **Día de la semana** | Día 1 = martes (calendario ficticio) para que el sábado del Día 12 y el domingo del Día 48 cuadren | historia / Leonardo |
| 2 | **Asuetos** | Los Días 31, 32, 72, 84 y 85 el call center no opera (3 bloques libres) | historia |
| 3 | **Renta** | Se cobra en los Días 31 y 61; octubre ya está pagado | historia |
| 4 | **Traje de contado** | No se ofrece el Día 2 (DINERO < $4,500); solo crédito | historia |
| 5 | **Primer encuentro (D3)** | +5 AFI (04 no lo fijaba) | historia |
| 6 | **Cumpleaños de Rosy** | El regalo ×2 también para Rosy (04 solo lo decía de Lila) | historia |
| 7 | **D14 sin avisar** | El Día 72 se aplica "avisar por mensaje" automáticamente | historia |
| 8 | **D16 (aguinaldo)** | Hasta 2 opciones; montos A $3,000, B $2,500, C hasta $3,000, D $2,000 | historia |
| 9 | **Tope de regalos** | +30 AFI por chica (anti "comprar el cariño", coherente con la herida de Rosy) | historia |
| 10 | **Bono de racha $200** y **REP +1 por ESTILO ≥ 60** | Propuestas de jugabilidad; 04 solo fijaba $300 y el REP semanal | Leonardo |
| 11 | **Promesa falsa** (4.ª opción en llamadas) | MENT +1 y REP −3 dos días después | historia |
| 12 | **Cambio de turno con Cami** | 0 bloques, +2 AFI, máx. 2 por semana | historia |
| 13 | **Escenas de Chela** | Desbloqueo por CHELA_AFI 15 y 30 | historia |

### 15.2 Errores o dudas detectados en los documentos de historia
| # | Dónde | Observación |
|---|---|---|
| 1 | 08 §4 | Dice "Día de Muertos 32–33". Según 04 son los **Días 31–32** (1 y 2 de nov). Este GDD usa 31–32 |
| 2 | 04 D16-C | "DEUDA baja hasta $6,000" no aclara cuánto dinero cuesta; este GDD usa "hasta $3,000" por pago |
| 3 | 04 D6-A | Dice "hasta las 11 p. m." y $700; este GDD lo trata como 2 bloques (Noche 1 y parte de Noche 2) |
| 4 | 04 §6 | "3 a 8 citas libres para llegar a 75": §4.5.4 lo confirma para Lila (1 cita) y Cami (2–3), suponiendo que D8, D15 y D17 van con la **misma** chica. Repartiendo esos eventos se necesitan más citas |
| 5 | 05 | "REPARADO con AFI_X < 60" cae en S (Secreto). Es coherente, pero conviene que el Diario lo avise antes del Día 90 |
| 6 | 00-historia | Aún se marca "BORRADOR, NO APROBADO" aunque CLAUDE.md dice que juez-historia la aprobó (2.ª revisión) |

### 15.3 Pendientes para Leonardo
1. Confirmar los nombres definitivos y el nombre real del Dandy.
2. Confirmar el tono de Chela (final cálido; el "castigo" se vuelve recompensa) y el concepto "AIM3P".
3. Aprobar este GDD y los valores provisionales; luego crear docs/balance/.
4. Confirmar la viabilidad de Godot 4 tras el spike.
5. Confirmar que las empresas ficticias ("Línea Directa Servicios", "Sastrería Montes") no existen.

---

## Anexo A · Glosario de IDs
| ID | Significado |
|---|---|
| D1–D18 | Decisiones del árbol (04) |
| ★ | Autoguardado antes de la decisión |
| EV / EV3 | Resultado del evento clave / de la subtrama del Acto 3 |
| S, R, T | Marcadores de llamada: satisfecho, resuelto, tiempo |
| SAT, RES, TMO | Métricas del call center por quincena |
| (jug.) | Valor propuesto por jugabilidad, no fijado en historia |

## Anexo B · Trayectorias mínimas de prueba (una por final)
| Final | Estado mínimo el Día 90 |
|---|---|
| X-B (cada chica) | DESTINO = X; AFI ≥ 75; EV = OK; EV3 ≠ FALLO; MENT ≤ 3; no descubierto |
| X-N | DESTINO = X; AFI 40–74; EV = OK o NEUTRO |
| X-M (FALLO) | DESTINO = X; EV = FALLO |
| X-M (Frío) | DESTINO = X; AFI < 40; EV ≠ FALLO (con advertencia confirmada) |
| R1 | DESPEDIDO = sí, EMPLEO_TEMP = no; sin chica con AFI ≥ 75 y EV = OK |
| R2 | Igual a R1, más una chica con ACTIVA, AFI ≥ 75, EV = OK y sin descubrimiento |
| S | DESCUBIERTO = sí; sin disculpas ni confesión; DESTINO = X o Solo |
| C | DESTINO = Chela; CHELA_AFI ≥ 70 |
| G1 | DESTINO = Solo; PAPA_AYUDA ≥ 4; MENT ≤ 1; no descubierto |
| G2 | DESTINO = Solo; PAPA_AYUDA 2–3, o (≥ 4 y MENT ≥ 2) |
| G3 | DESTINO = Solo; PAPA_AYUDA 0–1 |

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/_indice|docs]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

