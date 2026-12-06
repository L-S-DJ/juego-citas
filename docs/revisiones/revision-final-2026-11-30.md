---
tipo: revision
proyecto: juego-citas
actualizado: 2026-11-30
descripcion: Re-revisión final de juez-historia a la biblia (00 y 01 a 16): estado de los bloqueantes C1 a C11, verificación del nombre viejo, cascada de finales de 05 contra 10, 13 y 14, cobertura de variantes de diálogo y lista numerada de correcciones. Veredicto aprobado con cambios.
---
# Re-revisión final de la biblia · 2026-11-30

**Revisor:** juez-historia · **Alcance:** `docs/00-historia.md` y `docs/historia/01` a `16`, contrastados con la [[juego-citas/docs/revisiones/critica-2026-11-30|crítica del 30-nov]] y con el GDD ([[juego-citas/docs/01-diseno-juego|diseño de juego]]).
**Limitaciones:** no comparé las descripciones físicas con las imágenes (queda para diseno). Las cifras de balance son referencia; revisé coherencia, no balance. No reescribí nada: cada hallazgo trae su corrección propuesta para que `historia` la aplique.

## Veredicto: APROBADO CON CAMBIOS

La biblia vuelve a ser **una sola biblia**: `00` y `01` a `16` comparten año (2018), calendario, variables y cascada, y los diálogos de las decisiones del árbol están escritos con todas sus opciones. **No hay ramas muertas ni finales inalcanzables en el árbol principal**, con una excepción: el final de Chela no se sostiene con lo escrito (R4). Los bloqueantes de la crítica están **8 resueltos y 3 parciales** (C4, C6, C8). Los parciales no impiden pasar a jugabilidad, pero **conviene cerrarlos antes de enseñarle la biblia a Leonardo**, porque R1 y R3 cambian cómo se resuelve un final.

Dos avisos de contexto:
- La orquestación llamó a esta pasada "v0.7", pero **todos los archivos siguen rotulados v0.5** (ver R12).
- El GDD sigue sin las variables nuevas (C74, responsabilidad de jugabilidad). Hasta que las tenga, la historia **todavía no es realizable** tal como está escrita (R27).

Leyenda: ✓ resuelto · ◐ parcial · ✗ no resuelto.

---

## 1. Bloqueantes C1 a C11

| # | Tema | Estado | Evidencia y lo que falta |
|---|---|---|---|
| C1 | Nombre viejo | ✓ | Cero etiquetas `LEAN:` en `06`; la nota de `01` ya no está. Única coincidencia fuera de `revisiones/`: `00` §9, pendiente 1, que cita la expresión de búsqueda (ver §2 y R13) |
| C2 | `00` a v0.5 | ✓ | `00` incluye `09` a `16` en la tabla, las mecánicas en §1 y §6, el año en §5, "usted" con mayores en §8 y pendientes actualizados |
| C3 | Frontmatter | ✓ | Los 16 archivos de `historia/` y `00` traen `tipo/proyecto/actualizado/descripcion` |
| C4 | Variantes de diálogo | ◐ | Escritas casi todas (ver §4). Siguen sin texto: la ruta de Chela, SC3 y la oferta de Yamero, la tanda, 18 de las 24 plantillas, y el despido solo por REP (R4, R8, R9, R10) |
| C5 | Variantes condicionales | ✓ | Grupo de chicas por EXCL (`06` §16), pañuelo en tres estados (`16` §6), B6 y Escena C fusionadas (`15` §C7), Valeria según D1 (`06` §12.4). Quedan líneas desalineadas (R11) y texto duplicado (R20) |
| C6 | Ruina de 05 vs 10 | ◐ | Las cuatro condiciones ya están en `05` §2 y `DEUDA = DEUDA_TOTAL` está declarado. **Falta rehacer la tabla de verificación (§5 de 05) y el ejemplo de la condición (d) es aritméticamente falso** (R2, R3) |
| C7 | Bueno con INTIM_x | ✓ | `05` §3 (REPARADO con AFI ≥ 70), §4 (Bueno), R2 y la línea "Esa mañana me dolió más de lo que te dije"; `04` D13 (−30 / −10) y D10 (≥ 2 chicas en etapa 4). Observación: R14 |
| C8 | ACTA_3 | ◐ | Presente en `04` D11, `05` §2, `12` BA12 y §6, `13` §5 y `15` §B y §D4, con prioridad sobre la defensa de Barrera. **Pero `05` y `04` (variable DESPEDIDO) dicen "ACTA_3 = sí → despedido" sin distinguir el caso posterior al Día 74, que es suspensión** (R1) |
| C9 | Documento 15 | ✓ | `15` existe con frontmatter; escritas la cobranza de Soto (4 tonos), el despido en 3 variantes y la madrugada de castigo con Cami. No quedan referencias huérfanas. Falta la escena del escalón de 30 días (R19) |
| C10 | Sobregiro del Día 4 | ✓ | "La renta de octubre ya está pagada" (`00` §5, `01`, `04` §0, `10` §3, `06` §1); la primera renta es el Día 35 |
| C11 | Los $500 de Beto | ✓ | B5 = B8 = consulta del Día 45 (siempre ocurre, 3 variantes en `15` §G1); DB1-E ya no es Yamero; todas las opciones pagan `BETO_DEUDA` variable ($300 / $500 / $700). Observación: R6 y R7 |

**Medios y menores de la crítica (C12 a C73).** Los verifiqué contra el texto. Resueltos: C12 a C16, C20 a C27, C28 a C38, C39 a C50 (salvo C41, ver R10), C52 a C60, C63 a C65, C67 a C73. **Parciales:** C17 (R16), C18 y C19 (el SC1 viejo sigue vivo en `12`, R5) y C51. Los cálculos de C34 (5 × $1,292 + $1,290 = $7,750) y C22 (4 cuotas de $750 = $3,000; quedan $1,500 abiertos) cuadran. Las fechas del calendario de `04` §2 coinciden con 2018 en todos los días de la semana (Día 13 = domingo, Día 41 = domingo, Día 74 = viernes).

---

## 2. Nombre "Lean / Leandro"

Búsqueda sin distinguir mayúsculas en todo `juego-citas/`, excluyendo `docs/revisiones/`: **una sola coincidencia**, `00-historia.md` §9, pendiente 1 ("verificar que no queden `Lean|Leandro`…"). No es un uso del nombre, sino la instrucción de esta revisión. Con esta pasada ya está cumplida y la línea debe retirarse (R13). El nombre vigente es **Carmelo** ("Melo") y sigue provisional (pregunta 1 de §8).

---

## 3. Cascada de finales de 05 contra 10, 13 y 14

| Condición nueva | Origen | ¿Cubierta en 05? | Observación |
|---|---|---|---|
| Ruina (a): despedido sin EMPLEO_TEMP | 04, 12 | ✓ §2 | Con ACTA_3 hay una ambigüedad (R1) |
| Ruina (b): DINERO < 0 y DEUDA_TOTAL ≥ $4,000 | 10 §11 | ✓ §2 | — |
| Ruina (c): mora ≥ 30 días en ≥ 2 acreedores | 10 §11 | ✓ §2 | No aparece en la tabla §5 (R3) |
| Ruina (d): DEUDA_TOTAL ≥ $20,000 con DINERO ≥ 0 | 10 §11 | ✓ §2 | **El ejemplo "Camino de Zafiro" no llega a $20,000** (R2); tampoco está en la tabla §5 |
| `DEUDA` (04) = `DEUDA_TOTAL` (10) | 10 §5 | ✓ §1 | La tabla §5 todavía dice "DEUDA ≥ $4,000" |
| ACTA_3 fuerza despido; la defensa de Barrera no la anula | 12, 13 | ◐ §2 | Falta el matiz de la suspensión posterior al Día 74 (R1) |
| Bueno exige INTIM_x ∉ {FRIA, INDISCRETO} | 14 §10 | ✓ §4 y R2 | Falta fila en §5 |
| REPARADO sube a AFI ≥ 70 con intimidad | 14 §10 | ✓ §3 | Falta fila en §5 |
| CERRADA_x lleva a Malo (Frío) | 14 §7 | ✓ §4 | Falta fila en §5 y reacción en D18 (R19) |
| Crisis de capturas −30 / −10 con intimidad | 14 §10 | ✓ en `04` D13 | — |
| R1 con sofá de Beto según BETO_CONF | 09 §4 | ◐ | `05` dice solo "casa de Beto"; `09` dice "si BETO_CONF ≥ 40; si no, Tía Lupe" (R15) |
| Epílogos de Beto, Barrera, corbata, recuerdo íntimo y SP7 | 09, 12, 13, 15 | ✗ | `05` solo ensambla la línea de sastrería (R15) |

**Cobertura sin huecos ni solapes.** Comprobé la cascada en el orden Ruina → Chela → Secreto → chica → Solo contra los valores límite. DESTINO solo toma X, Chela o Solo, y cada uno cae en un único paso. Dentro del paso 4, Malo → Bueno → Neutro es exhaustivo. G1/G2/G3 cubren SALVADA (MENT ≤ 1 o ≥ 2), TRASPASADA y PERDIDA.

**Alcanzabilidad.** G1 necesita PAPA_AYUDA ≥ 4 (D7-A +2, D16-A +2, D8-D +1, D17-B +1, Chela +1: sobra margen). El Bueno de cada chica es alcanzable en el papel; la prueba numérica de AFI ≥ 75 y AFI ≥ 60 hacia el Día 45–48 sigue pendiente de jugabilidad (`04` §6, `14` §13b). **El final de Chela es el único cuya alcanzabilidad no se sostiene con lo escrito (R4).**

---

## 4. ¿Están visibles todas las variantes de diálogo?

**Respuesta: casi todas, pero no todas.** Los nodos que deciden finales (D14, D14b, D18, DB1, D9, D12, D13, D15b a D17) ya muestran cada opción con su reacción, y las decisiones nuevas de Beto, Barrera, asaltos y romance también.

| Bloque | Estado | Pendiente |
|---|---|---|
| D1 a D8, D4, DB1 | ✓ | `06` §2b: Valeria ofrece solo 2 opciones por rama de D1 (R24) |
| Pregunta de exclusividad (5 × 3) | ✓ | — |
| D9 (5 chicas, con trampas de Lila y Rosy) | ✓ | — |
| D10, D12, D13 | ✓ | — |
| D14 (A a D y paso 3), D14b (5 × 4), D15, D15b, D16, D17 con B10 | ✓ | — |
| D18 (declaraciones, advertencia, Chela con 3 rechazos, sin responder) | ◐ | Falta la reacción cuando se elige a una chica con CERRADA_x (R19) |
| Soto (A a D), despido (3 variantes), asaltos B/C/D, teléfono, madrugada de castigo, Actas 2 a 4, SP6, SP7 | ✓ | Despido solo por REP, sin Serpiente (R8) |
| BA3, BA4, BA5, BA7, BA9, BA11, SC1 y la señal de confianza | ✓ | BA6, BA8 y BA10 no tienen opciones (aceptable: son decisiones únicas) |
| Romance (invitación, "esperemos", "hoy no", insistir, cuidado, mañana siguiente A a D) | ✓ | "Hoy no" + enojo y la 2.ª insistencia solo tienen nota (R19) |
| Beto (G1 a G4) | ✓ | Beat del pañuelo regalado (R18) |
| **Ruta de Chela** (cita a ciegas Día 41, segunda cita, cita de rescate, cita voluntaria) | ✗ | Solo existe la escena de D14-D. `03` lista tres escenas como tabla, sin diálogo ni opciones (R4) |
| **SC3 (oferta de Zafiro, Día ~20), oferta de Yamero, tanda de Beto** | ✗ | Son decisiones con deuda y no tienen escena (R9) |
| **Plantillas del call center** | ◐ | **6 de 24 escritas**; `12` afirma "cada plantilla tiene 3 respuestas y 3 reacciones" (R10) |
| Cameos SC4, SC5, SC7, SC8 | ✗ | Solo tabla de efectos (R9) |
| Finales (22) | ◐ | Descripción, título y remate por final; diálogo propio solo en Secreto y G1. Aceptable para borrador |
| Variantes numeradas | ✗ | La crítica pedía listar las condicionales como variantes numeradas; siguen en prosa (R23) |

`00` §1 afirma que "todos los diálogos de cada decisión están escritos con **todas** sus opciones". Es cierto para el árbol de decisiones, no para Chela, SC3/Yamero ni las plantillas. Corregir la frase o cerrar los huecos (R10).

---

## 5. Hallazgos de coherencia más importantes

Detalle completo en la lista de §6.
- **Contradicción de reglas (R1).** `04` D11 y `13` §5 dicen que ACTA_3 después de la revisión del Día 74 es una suspensión de 1 quincena; `05` §2 y la variable DESPEDIDO de `04` dicen "ACTA_3 = sí → DESPEDIDO" sin condición. En el Día 90 eso cambia el resultado de la Ruina (a).
- **Texto viejo vivo (R5).** `12` §5 conserva el SC1 anterior ("hace tres semanas que no me llama", "Es un martes, hijo", "Nomás quería oírte la voz") que `15` §E reescribió. Son dos versiones en conflicto y la de `12` rompe C18 y C19.
- **Fechas imposibles (R21).** Los cameos del call center caen en fin de semana: SC1 ~26 (sábado), SC2 ~34 (domingo), SC3 ~20 (domingo), SC6 ~33 (sábado), SC7 ~62 (domingo). El call center solo trabaja de lunes a viernes (`04` §6).
- **Viernes que es lunes (R6).** `06` §6, DB1-B: "el resto el viernes, a las tres"; pero `04` y `09` dicen "el Día 14", que es lunes 15 de octubre.

---

## 6. Correcciones numeradas

Prioridad: **A** = antes de enseñarla a Leonardo · **M** = medio · **m** = menor. Todas las aplica `historia`, salvo R27 (jugabilidad).

### Prioridad A

**R1 (A) · ACTA_3 después del Día 74.** `05` §2 ("Ruta de empleo temporal y despido"), `04` §1 (variable DESPEDIDO) y `00` §7 (a): "o ACTA_3 = sí".
*Problema:* contradice `04` D11, `12` §6, `13` §5 y `15` §D4 (suspensión de 1 quincena si ocurre tras la revisión del Día 74). Con la redacción actual, un jugador con ACTA_3 el Día 85 queda DESPEDIDO y puede caer en Ruina.
*Corrección:* escribir "ACTA_3 = sí **antes de la revisión del Día 74** (despido en esa revisión); después del Día 74, suspensión sin sueldo de 1 quincena y **no** DESPEDIDO". Añadir una fila a la tabla de `05` §5.

**R2 (A) · Ejemplo de la condición (d).** `05` §2, "Camino de Zafiro": "el saldo es $6,993; con el traje y Don Chucho en paralelo, la DEUDA_TOTAL pasa de $20,000".
*Problema:* $6,993 + traje (≈ $1,200 al Día 90 tras seis cuotas) + Chucho ($1,500 abiertos) ≈ **$9,700**, no $20,000.
*Corrección:* sustituir por un camino válido, por ejemplo "Zafiro $6,993 + Yamero $8,000 (a $12,400) + traje $1,200 + Chucho $1,500 = **$22,093**", o "Zafiro al límite de $18,000 tras aceptar la oferta del Día 20, más el traje". Dejar claro que (d) exige aceptar la oferta de Zafiro o de Yamero.

**R3 (A) · Tabla de verificación de `05` §5.** La crítica pidió rehacerla (C6) y no se hizo.
*Corrección:* añadir filas para (c) mora en ≥ 2 acreedores, (d) deuda ≥ $20,000 con DINERO ≥ 0, ACTA_3 (según R1), INTIM_X = FRIA o INDISCRETO → Neutro rebajado, REPARADO con AFI < 60 (< 70 con intimidad) → S, CERRADA_X → Malo (Frío) y R2 con INTIM. Renombrar "DEUDA" a "DEUDA_TOTAL".

**R4 (A) · Ruta de Chela sin escenas y con final inalcanzable en el papel.** `03` (Escenas) y `16` §1.3.
*Problema:* el final C exige CHELA_AFI ≥ 70, pero solo hay un valor escrito (+10 en D14-D). La cita a ciegas del Día 41, la segunda cita y la de rescate no tienen diálogo ni valores. Con tres escenas de +15, D14-D (+10) y SC2 (+5) se llega a 60, no a 70.
*Corrección:* escribir las tres escenas de `03` con tres opciones cada una (amable / neutra / despectiva) y valores de CHELA_AFI (propuesta: +20 / +5 / −5, de modo que tres escenas buenas más D14-D superen 70) y declarar el mínimo de escenas necesarias. Verificar con jugabilidad que no consuman bloques de las otras chicas.

### Prioridad M

**R5 (M) · SC1 duplicado.** `12` §5, SC1 (desde "Hace tres semanas…" hasta "Nomás quería oírte la voz").
*Corrección:* borrar el texto de `12` y dejar un enlace a `15` §E. Así se cumplen C18 (el padre dice "Carmelo"; el único "hijo" es el gag de la opción B) y C19 (la frase "Nomás quería oírte la voz" queda solo en D7).

**R6 (M) · "El viernes" en DB1-B.** `06` §6 (opción B y su rama "Si cumple").
*Corrección:* cambiar a "el lunes, cuando caiga la quincena" y "Lunes, tres de la tarde, como dijiste" (Día 14 = lunes 15 de octubre).

**R7 (M) · Línea vieja en B4.** `09` B4, última línea del narrador: "(E) pedirle a Yamero".
*Corrección:* "(E) ofrecerle el reloj dorado en garantía", igual que `04`, `06` y la tabla de `09` §5.

**R8 (M) · Despido solo por REP.** `15` §B1 y §B2 presuponen que Carmelo jugó a la Serpiente ("¿Es por la Serpiente?", "no vuelva a ponerse a jugar").
*Corrección:* añadir una variante "despido por REP sin ACTAS" en las tres franjas de BARRERA_CONF, con un motivo de métricas (TPL, CAL).

**R9 (M) · Decisiones de deuda sin escena.** `12` §5 SC3 (Zafiro, Día ~20), `10` §7 (oferta de Yamero a las 10:47 p. m.), `09` §10 (tanda de Beto), SC4, SC5, SC7 y SC8.
*Corrección:* escribir al menos SC3, la oferta de Yamero y la tanda con tres opciones (rechazar / "solo por curiosidad" / aceptar), sus efectos y el chiste de que Carmelo reconoce el guion. Son las entradas de los caminos a la Ruina y hoy el jugador no puede "ver" esas decisiones.

**R10 (M) · Plantillas 6 de 24.** `12` §3.
*Corrección:* o escribir las 18 restantes, o cambiar la frase a "Seis plantillas escritas (L1 a L6); las otras 18 se generan con la matriz tipo × tono", y quitar de `00` §1 la afirmación de que todo está escrito.

**R11 (M) · Grupo del Final S y EXCL.** `06` §16.
*Problema:* `05` pide que cada chica diga solo la mentira que se le dijo. En Dalia ("¡Me dijo que era consultor!") y Valeria ("el inversionista asesor financiero") la línea de MENTIRA repite la mentira de D3/D9, no la de la pregunta de exclusividad de §11 ("No, qué va." / "No. Solo tú."). Lila, Rosy y Cami sí coinciden.
*Corrección:* añadir una columna "Si hubo mentira de D3-B / D9" y dejar en la de EXCL = MENTIRA la frase de §11.

**R12 (M) · Rótulo de versión.** `00` y `01` a `16` dicen "v0.5"; la orquestación habla de v0.7.
*Corrección:* unificar el rótulo en los 17 archivos y el título de `00`.

**R13 (M) · Retirar el pendiente cumplido.** `00` §9, punto 1.
*Corrección:* sustituir por "Tercera revisión cumplida: [[juego-citas/docs/revisiones/revision-final-2026-11-30|revisión final]]" y quitar la expresión literal `Lean|Leandro`, para que la búsqueda fuera de `revisiones/` dé cero.

**R14 (M) · INTIM_x con varias escenas.** `14` §9–§10 y `05` §4.
*Problema:* INTIM_COUNT permite varias noches, pero INTIM_x es un solo valor. Si una mañana fue CUIDADO y otra FRIA, no está dicho cuál cuenta.
*Corrección:* "INTIM_x guarda el **peor** valor registrado (INDISCRETO > FRIA > NEUTRA > CUIDADO)".

**R15 (M) · Epílogo ensamblado y R1.** `05` (sección de epílogos) y el final R1.
*Corrección:* añadir una tabla de epílogo con orden y tope (por ejemplo 4 líneas máx.: sastrería, Beto de `09` §11, Barrera si BARRERA_CONF ≥ 60, recuerdo íntimo o de D17, corbata de `15` §G4, SP7). En R1, "duerme en el sofá de Beto (si BETO_CONF ≥ 40; si no, con Tía Lupe)".

**R16 (M) · Cami y las noches forzosas.** `15` §D1 y `13` §5.
*Problema:* Cami trabaja de 18:00 a 02:00. "El piso, vacío… Cami llega con dos cafés" a las 11:20 p. m. contradice su turno, y "se queda a apoyar hasta la medianoche" no tiene sentido si ya está de turno.
*Corrección:* "Cami, en su turno, baja a la cocineta con dos cafés; el piso de día está vacío". Quitar "se queda a apoyar".

**R17 (M) · "D50/D75".** `13` §5, fila de la 4.ª descubierta.
*Corrección:* "D50/D74" (el Día 75 es sábado).

**R18 (M) · Pañuelo regalado y corbata.** `09` §5, `15` §G1 y §G4, `06` §6 y `05` G1.
- El pañuelo "C. M." se regala si BETO_DEUDA = 0 antes del Día 40, pero ninguna escena lo muestra (`06` DB1-A no lo incluye), y en `15` §G1 variante 1 Carmelo lo "entrega" sin haberlo recibido en pantalla. *Corrección:* añadir el beat de la entrega en DB1-A y en la rama "Si cumple" de DB1-B.
- `15` §G4: don Anselmo dice "Esa corbata fue la de tu madre" sobre una corbata que es **suya** ("A. M."). *Corrección:* "Esa corbata la usé el día que enterramos a tu madre".
- `05` G1 no incluye la línea de la corbata recuperada que promete `15` §G4. *Corrección:* añadirla a la variante del Sastre.

**R19 (M) · Escenas sueltas por escribir.** (a) Escalón de 30 días de la cobranza: la llamada a don Anselmo ("de un tal Soto"), descrita en `10` §9 pero no escrita. (b) D18 con CERRADA_x: la reacción de la chica ("Una vez dije que no. Dos veces. Ya no hubo tercera."), que hoy solo es línea de epílogo. (c) `14` §7: "hoy no" + enojo y 2.ª insistencia, solo en tabla.
*Corrección:* una escena corta por cada una, con el mismo cuidado que las íntimas (C64).

### Prioridad m

**R20 (m) · Escena duplicada.** `11` Escena C aún trae texto propio ("Los números son para los que no se mudan de sentimientos") aunque está "fusionada". *Corrección:* dejar solo el enlace a `15` §C7.

**R21 (m) · Cameos en fin de semana.** `12` §5. *Corrección:* mover SC1 al Día 25 (viernes), SC2 al 35 (lunes), SC3 al 21 o 22, SC6 al 32 (viernes) y SC7 al 61 (viernes); en SC1 decir "el domingo no me llamó" (un viernes, "este domingo" es ambiguo).

**R22 (m) · Consulta del Día 45.** `09` §5 y §9, `15` §G1. El Día 45 es jueves y Carmelo trabaja de 9 a 19. *Corrección:* fijar la consulta a las 19:30 (turno vespertino) o añadir que Carmelo pide el día (REP −1).

**R23 (m) · Variantes numeradas.** C4 pedía listar las condicionales con ID (por ejemplo `V-D9-LILA-A`). *Corrección:* añadir un ID corto a cada variante de `06`, `15` y `16` para que jugabilidad y diseno puedan referenciarlas.

**R24 (m) · Valeria en D3.** `06` §2b ofrece 2 opciones por rama, no 3. *Corrección:* añadir una tercera (FALLO leve) en las ramas D1 = A y D1 = B, como en las otras cuatro chicas.

**R25 (m) · Sobre "faltan $500".** `09` B4 y `06` §6: el sobre y la frase "el que debe quinientos" fijan $500 aunque la apuesta del Día 12 deje la deuda en $300 o $700. *Corrección:* una línea condicional de Beto ("quinientos… menos los doscientos de la apuesta" / "más").

**R26 (m) · Cita textual del encargo.** `03` línea 9 reproduce el encargo original con adjetivos físicos negativos. *Corrección:* marcarla como "cita literal del encargo, no reutilizar en textos de tienda ni de marketing"; la ficha de arte ya evita esos adjetivos.

**R27 (m) · Tarea de jugabilidad (C74), sin cambios de historia.** El GDD sigue sin EFECTIVO/BANCO, asaltos, Serpiente, BETO_CONF, BARRERA_CONF, INTIM_x ni EDAD_OK. Define ANIMO como "Bajo / Normal / Alto (derivado)" (`01` §4), mientras la biblia usa 0–100 con valores concretos, y mantiene "renta $9,000" contra los $4,500 de la biblia. Falta además repetir la demostración de que AFI ≥ 60 y AFI ≥ 75 son alcanzables con las penalizaciones nuevas.

---

## 7. Lo que está bien (conservar)
- La **cascada de 05** está bien ordenada y es exhaustiva; la garantía de cobertura es correcta.
- **Beto** (con defecto: no pide ayuda, y su prueba en el cumpleaños de Dieguito), **Barrera** (señal visible al cruzar 50, el récord y el despido en tres tonos) y la **herida de Carmelo** son el centro emocional.
- Las **trampas de buena intención** y el **orden barajado** resuelven C40; las pistas previas (Lila odia el ruido, Rosy prueba con dinero, Cami no soporta soplones) hacen que acertar dependa de lo aprendido.
- **Cobranza:** el cuarto tono "Citar derechos" es didáctico y no enseña a evadir la deuda.
- **Romance adulto:** consentimiento explícito, "hoy no" respetado, presión que cierra la ruta y mañana siguiente que mide el trato.
- **Reglas del proyecto:** nada publicado, empresas ficticias (las ocho están en el pendiente 3b de `00`), sin datos reales ni llaves.

## 8. Preguntas abiertas para Leonardo (no las decide historia)
1. Nombre definitivo del Dandy (hoy "Carmelo", provisional).
2. Ruta de Chela: afecto sin escena íntima (estado actual) o con ella, con el mismo estándar de consentimiento (`14` §12).
3. Nivel visual del romance adulto y política de DLC (`14` §14).
4. Si se modelan embarazo, ITS y cuidado (`14` §10).
5. Si se mantiene el chiste educativo de citar derechos ante el cobrador.
6. Confirmar 2018 como año del juego (hoy fijado en `00` §5 y `04` §0).

## 9. Siguiente paso
1. **historia** aplica R1 a R4 (prioridad A) y, en la misma pasada, R5 a R19. Con eso la biblia puede ir a Leonardo.
2. **jugabilidad** atiende R27 (variables nuevas, ANIMO, renta y prueba de AFI).
3. **diseno** y **mapas** pueden empezar con las fichas de Beto, Barrera, Soto, Chela, Granjas México y el Mercado de Medellín, sin esperar a los textos de R19.
4. Una **verificación breve** posterior solo necesita comprobar R1 a R4, que la búsqueda de `Lean|Leandro` dé cero fuera de `revisiones/` y que la tabla de `05` §5 cubra las cuatro condiciones de Ruina.

Enlaces: [[juego-citas/docs/00-historia|biblia]] · [[juego-citas/docs/historia/01-protagonista|01 · Carmelo]] · [[juego-citas/docs/historia/03-chica-castigo|03 · Chela]] · [[juego-citas/docs/historia/04-arbol-decisiones|04 · árbol]] · [[juego-citas/docs/historia/05-finales|05 · finales]] · [[juego-citas/docs/historia/06-dialogos|06 · diálogos]] · [[juego-citas/docs/historia/09-beto|09 · Beto]] · [[juego-citas/docs/historia/10-economia-y-deudas|10 · economía]] · [[juego-citas/docs/historia/12-call-center-y-barrera|12 · call center]] · [[juego-citas/docs/historia/13-serpiente-minievento|13 · Serpiente]] · [[juego-citas/docs/historia/14-romance-e-intimidad|14 · romance]] · [[juego-citas/docs/historia/15-escenas-pendientes|15 · escenas]] · [[juego-citas/docs/historia/16-dialogos-acto-3|16 · Acto 3]] · [[juego-citas/docs/revisiones/critica-2026-11-30|crítica del 30-nov]]

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/revisiones/_indice|revisiones]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

