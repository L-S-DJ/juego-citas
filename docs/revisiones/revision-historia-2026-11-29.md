# Revisión de la biblia narrativa · 2026-11-29

**Revisor:** juez-historia · **Versión revisada:** biblia v0.3 (docs/00-historia.md y docs/historia/01 a 08) contra docs/01-diseno-juego.md v0.2.

## Veredicto: APROBADO CON CAMBIOS

La biblia tiene una estructura sólida: calendario de 90 días, cinco chicas con arco propio, una chica castigo bien resuelta y 22 desenlaces con una regla de resolución en cascada. Las fechas son correctas. Día 1 es el 2 de octubre, Día 30 el 31 de octubre, Día 60 el 30 de noviembre, Día 72 el 12 de diciembre (Guadalupe), Día 80 el 20 de diciembre y Día 90 el 30 de diciembre. El tono comedia y tragedia es uniforme.

**No recomiendo pasarla a Leonardo ni a jugabilidad sin corregir los puntos críticos (C).** Hay huecos lógicos en la resolución de finales: combinaciones de variables que no caen en ningún final. Eso contradice la regla anti-callejón del propio documento 04 §5. También hay una rama muerta (D14-B) y contradicciones entre documentos.

Leyenda: **C** = crítico (bloquea aprobación), **M** = medio (corregir antes de pasar a jugabilidad), **m** = menor.

**Limitación:** no volví a comparar visualmente las descripciones físicas de 02 con las imágenes de docs/diseno/referencias/chicas/. Revisé coherencia textual, ramas, calendario y mecánicas.

---

## A. Ramas y finales (callejones y finales inalcanzables)

**1. [C] 05 · "Reglas por chica": Bueno, Neutro y Malo se solapan y dejan huecos.**
- Hueco: AFI ≥ 75, EV = OK y MENT > 3. No cumple Bueno (MENT ≤ 3), ni Neutro (AFI 40–74 o EV = NEUTRO), ni Malo. No cae en ningún final.
- Solape: AFI 50 con EV = FALLO cumple Neutro y Malo. AFI < 40 con EV = NEUTRO cumple Neutro y Malo.
- Corrección: reemplazar por una cascada ordenada.
  1. Malo si AFI < 40 o EV = FALLO.
  2. Bueno si AFI ≥ 75, EV = OK y MENT ≤ 3.
  3. Neutro en todos los demás casos (incluye AFI ≥ 75 con MENT > 3, que es un buen final que la mentira rebaja a neutro).
- Definir también el valor por defecto de EV_x cuando el evento no se jugó (chica inactiva o evento saltado). Propuesta: EV = NEUTRO.

**2. [C] 05 · G1 "El Sastre" deja huecos con SASTRERIA = SALVADA.**
- G1 exige SALVADA y MENT ≤ 1. Con SALVADA y MENT ≥ 2 no hay final (G2 es solo TRASPASADA y G3 solo PERDIDA).
- Corrección: G1 = SALVADA y MENT ≤ 1. G2 = TRASPASADA, o SALVADA con MENT ≥ 2 (el padre salva el local pero el hijo no ha cambiado). G3 = PERDIDA.
- Alternativa: crear un G4 "Sastrería salvada, pose intacta".

**3. [C] 05 · R1 y R2 dejan un hueco.**
- R1 exige "ninguna chica con AFI ≥ 75". R2 exige AFI ≥ 75 y EV = OK. Una chica con AFI ≥ 75 y EV ≠ OK no cae en R1 ni en R2.
- Corrección: R1 = Ruina y no se cumple R2.

**4. [C] 04 D12, D13 y D14-B · el riesgo de ser descubierto está mal ligado en el tiempo.**
- D14-B ("Seguir con todas") dice "queda abierto el riesgo de DESCUBIERTO". Pero DESCUBIERTO solo se evalúa en D13, el Día 60, y D14 ocurre entre los Días 61 y 72. La consecuencia de "Abierto" no existe. Además CAMINO = Abierto no tiene tratamiento en D18 ni en 05.
- D12-A dice "ella ayuda a amortiguar", pero RIESGO se mantiene y D13 se dispara de todos modos. A y C llevan al mismo resultado, así que A no tiene efecto mecánico.
- D10 evalúa RIESGO solo el Día 45. Pero los eventos de Valeria (Día 48) y Cami (Día 50) siguen subiendo AFI y MENT. Una chica puede cruzar AFI ≥ 40 el Día 48 sin que el chequeo lo vea.
- Corrección:
  - Mover el chequeo a una "ventana" del Día 54, o reevaluarlo en D12.
  - Añadir un segundo disparo de DESCUBIERTO en los Días 78–82 si CAMINO = Abierto (ejemplo: "las chicas se cruzan en la posada"). Así D14-B tiene consecuencia.
  - Dar a D12-A un efecto real: DESCUBIERTO se dispara solo parcialmente (la confesada no cuenta como traicionada).
  - Documentar qué pasa con CAMINO = Abierto en D18.

**5. [C] 05 · El orden de resolución hace que Secreto anule todo lo hecho después del Día 60.**
- Con DESCUBIERTO = sí, el Día 90 siempre da el final S. Es imposible alcanzar un final de chica ni G1 aunque el jugador se arrepienta, repare con una chica, pida perdón y suba su AFI. Eso quita sentido a D14, D15, D16, D17 y D18.
- Corrección: añadir una vía de reparación. Ejemplo: Secreto solo si DESCUBIERTO = sí y no se cumple "reparación". Reparación = disculpa en persona (nueva decisión en D14) con la chica elegida y AFI ≥ 60 al Día 90. En ese caso el final de esa chica sale rebajado (máximo Neutro).
- Secundario: S dice que "las cinco chicas" arman el grupo. Debe decir "las chicas que lo conocen" (ACTIVA_x). Una chica con ruta cerrada, o con la que nunca habló, no puede estar ahí.

**6. [C] 04 D18 contra 05 "Reglas por chica" · contradicción sobre AFI < 40.**
- 04 D18 exige AFI ≥ 40 para declararse. 05 dice que si el jugador eligió a una chica con AFI < 40 "el juego lo permite y dispara Malo".
- Corrección: decidir una de las dos. Recomiendo permitirlo (rechazo cómico-trágico), con una advertencia previa en pantalla, y corregir 04 D18.

**7. [M] 04 D18 · opciones de respuesta.**
- Hay hasta siete destinos (cinco chicas, Chela, Solo). El GDD §3 fija 2 a 4 respuestas por elección.
- Corrección: hacerlo en dos pasos. Paso 1: "¿Con alguien o solo?". Paso 2: elegir la chica entre las elegibles.

**8. [M] 04 D18 · "Sin responder" y "Chela con CHELA_AFI < 70" castigan en exceso.**
- Ambos van a Solo aunque el jugador tenga CAMINO = chica con AFI ≥ 75.
- Corrección: al agotar el tiempo, resolver a la chica de CAMINO si su AFI ≥ 40. Con Chela rechazándolo, permitir una segunda elección dentro de los Días 88–90 (la ventana ya es de tres días).

**9. [M] 05 · "Chela (C)" nunca se alcanza si DESCUBIERTO = sí.**
- Secreto (2) está antes que Chela (3), aunque S cita a Chela en la escena. Un jugador con CHELA_AFI ≥ 70 que haya sido descubierto pierde el final de Chela. Con la corrección de #5, indicar que Chela puede rescatar ese caso, o dejar la excepción documentada como diseño intencional.

**10. [M] 05 · Final C (Chela), tiempo narrativo.**
- Dice "Cena de Nochebuena en el puesto". Nochebuena es el Día 84 (24 dic) y la elección es entre los Días 88 y 90. El final ocurre después de la fecha.
- Corrección: "Cena de fin de año en el puesto" o "recalentado".

**11. [M] 04 · Ruina por deuda inalcanzable.**
- 05 pone como condición de Ruina "DINERO < 0 con DEUDA > $8,000". La única fuente de DEUDA que aparece es el traje de D2-A ($6,000). No hay ninguna decisión de préstamo, tarjeta o usurero que la lleve a más de $8,000. Esa rama de Ruina no se puede alcanzar.
- Corrección: añadir una decisión de "préstamo a Beto / tarjeta" (por ejemplo en D4, D7 o D16) o bajar el umbral a DEUDA ≥ $6,000.
- La Ruina por DESPEDIDO sí es alcanzable (REP 50 baja con D1-C −8, D6-C −10, D9 Cami −10 y los "ignorar" de Barrera −3).

**12. [M] 04 §5 regla 2 contra 05 Ruina.**
- La regla anti-callejón dice que "DINERO < 0 no pierde" y 05 usa DINERO < 0 como condición de Ruina. Aclarar que DINERO < 0 solo se evalúa el Día 90 y que antes ofrece opciones gratis.

**13. [M] 04 D11 · el despido no tiene calendario fijo de evaluación.**
- "Si REP < 20: DESPEDIDO" aparece en el Día 50. REP puede bajar después (mensajes de Barrera, D6).
- Corrección: definir revisiones fijas de REP (por ejemplo Días 50 y 75) y qué pasa con el aguinaldo (D16) y la ruta de empleo temporal si está despedido. El aguinaldo solo existe con empleo formal.

**14. [m] 04 D12-B resetea MENT a 0.**
- Es un incentivo de abuso: mentir libremente y confesar todo después limpia G1 y el "MENT ≤ 3" de los finales buenos.
- Corrección: bajar MENT a un tope (MENT = min(MENT, 1)) o dejar una marca permanente "MENT_HISTORICO" para el epílogo.

**15. [m] 04 diagrama Mermaid.**
- El orden está invertido: K[Día 55] va antes que L[Día 50]. No muestra que D13 se omite cuando no hay riesgo. Falta la rama de empleo temporal.
- Corrección: L (Día 50) antes de K (Día 55), y una flecha J-no a M.

**16. [m] 04 D13 es una escena sin elección.**
- Está marcada ★ pero no tiene opciones. El GDD pide 2 a 4 respuestas.
- Corrección: añadir una reacción (A: pedir perdón a todas, B: defenderse, C: huir), que alimenta la "reparación" de #5.

---

## B. Coherencia de personajes y de lugares

**17. [C] Cami (turno de noche) comparte "pausa de comida" con el Dandy (turno de oficina).**
- 01 dice "Turno de oficina; a veces horas extra en la noche". 02 dice que Cami es del turno nocturno. 04 D3 y 06 §6 muestran que comparten pausa de comida en el Acto 1, y 02 pone su cita ideal "a la salida del turno al amanecer".
- Corrección: el encuentro ocurre en el traslape de turnos (6 a 8 p. m., "la cena") o durante las horas extra nocturnas del Dandy. Así D6 (horas extra) también sirve para ver a Cami. Cambiar "pausa de comida" por "cena en el cambio de turno" en 04 D3, 06 §6 y 02.
- 05 Cami Malo dice "él se queda en el turno de noche solo". El Dandy trabaja de día. Corregir a "se queda en el piso del call center con su silla vacía al lado".

**18. [C] 06 §14 · Dalia dice "¡Me dijo que era cantante!".**
- Nadie le dijo eso a Dalia en ningún otro lugar. Su mentira es "consultor" (04 D9, 06 §4). "Cantante" es el oficio de Rosy.
- Corrección: Dalia dice "¡Me dijo que era consultor!". Valeria dice "Así que Lean, el inversionista asesor financiero". Revisar que cada chica diga solo la mentira que se le dijo.

**19. [M] 04 D2-B contra 01.**
- D2-B da PAPA_AYUDA +1 ("se entera de que algo anda mal"). 01 dice que Lean no sabe de la crisis de la sastrería hasta el Día 30.
- Corrección: quitar el +1 de D2-B y sustituirlo por una pista (el padre tose, cuenta monedas) sin cambiar PAPA_AYUDA. El +1 se lo gana D7 o D8 cuando ya sabe.

**20. [M] 04 D1 y D3 · Valeria depende de D1 = A.**
- D3 solo describe "lo reconoce por la voz (si D1 = A)". Con D1 = B o C no hay encuentro definido, y Valeria tiene evento clave el Día 48.
- Corrección: definir un primer encuentro alternativo (por ejemplo ella lo busca para reclamar, o coincide en la cafetería) para B y C, con AFI base distinta. Añadir también que AFI no baja de 0.

**21. [M] 04 D8 contra 02 · Mixquic con Lila.**
- Lila tiene ataques de pánico por multitudes y no soporta el ruido (02), y D8 da AFI +10 con Lila en Mixquic, que el 1 y 2 de noviembre es de las noches más concurridas. Es una incoherencia con su perfil.
- Corrección: Mixquic solo para Dalia (+10). Para Lila, una ofrenda íntima en Coyoacán (+8).
- 04 sitúa Día de Muertos en los Días 32–33 (2 y 3 de nov). Es el 1 y 2 de noviembre, así que son los Días 31–32.

**22. [M] 04 D7 contra 06 §7 · las opciones no coinciden.**
- 04 A = mandar casi todo ($3,000), B = mandar una parte ($1,000), C = "luego te llamo". 06 A = "Voy para allá" (equivale al fallback), B = "Te mando mil", C = excusa.
- Corrección: alinear. Propuesta de diálogo: (A) "Te mando lo que tengo, papá", (B) "Te mando mil ahorita", (C) excusa, y el fallback "Voy para allá" como opción adicional solo si DINERO < $1,000.

**23. [M] 04 D9-Valeria contra 06 §11.**
- 04 tiene tres opciones: verdad, traje de lujo rentado y falso inversionista. 06 tiene: "Atiendo quejas", "asesor financiero" y "fondo con tres ceros". "Rentar traje" no aparece en el diálogo y "asesor financiero" no aparece en 04.
- Corrección: alinear las dos.

**24. [M] 04 D9-Dalia contra 06 §9.**
- 04 dice que lo óptimo es "confiesa el call center desde el inicio". En 06 §9 el Dandy confiesa en la expo, después de que ella ya lo sabía, y recibe el "mejor" resultado ("Gracias").
- Corrección: definir OK como "confesó en D3 o antes de que ella lo descubra en la expo". Añadir los diálogos de las otras dos ramas en 06 §9.
- Aclarar qué pasa si MENT < 3 y miente inflado (¿hay AFI −20 o no?). Hoy solo se define el caso MENT ≥ 3.

**25. [M] Rosy · el EV = OK premia pagar $3,000 (04 D9).**
- Su herida es "confunde dinero con cariño" y su evento "prueba la lealtad con préstamos". Si solo el préstamo da OK y Bueno, el diseño premia pagar. Con DINERO inicial de $3,000 y renta de $4,500, prestar arriesga la Ruina.
- Corrección: que ayudar sin dinero con tiempo, contactos y una cita en el estudio (06 §10 B) también cuente como OK si el jugador ya tiene AFI ≥ 40, y que prestar solo sume AFI extra sin ser obligatorio. Así se respeta la lección del personaje.
- 05 Rosy Malo dice que ella "cree que él también la quería por interés". FALLO es "excusa falsa de no tengo". Alinear: "ella cree que él no estuvo cuando importó".

**26. [M] 05 Cami Neutro "Compañeros" se contradice.**
- Dice "Siguen trabajando juntos; ella se va a otra chamba en la misma ciudad".
- Corrección: "Se quedan de amigos; ella se va a otra chamba en la misma ciudad y se escriben a diario."
- Cami Malo: "si él la delató o se burló". "Se burló" no tiene mecánica. Quitarlo o añadir una opción.

**27. [M] 04 D5 contra 08 §4.**
- D5 (Día 18) es "regalo impulsivo" sin destinataria. 08 §4 dice que el Día 18 es el cumpleaños de Lila. Aclarar si D5 es el cumpleaños de Lila o si el jugador elige la chica. El calendario de 04 §2 no incluye los cumpleaños (Lila Día 18, Rosy Día 44). Añadirlos.
- 08 §4 y D15 ("Rosy canta Las Mañanitas"): aclarar si ocurre aunque Rosy esté inactiva.

**28. [m] 04 D15 · "escena de duelo y fe con papá por teléfono".**
- "Duelo" sugiere que el padre murió, pero está vivo. Cambiar por "escena de fe y reconciliación".

**29. [m] 06 §1 contra 04 §1.**
- El prólogo dice que Lean "sigue pidiendo prestado para el Metro" y "ya van tres pares" de zapatos. DEUDA inicia en $0 y DINERO en $3,000. Alinear (por ejemplo DEUDA inicial de $500 con Beto).
- 06 §10 menciona "ese reloj de oro falso", pero 08 vende el reloj fino en $2,500. Definir el vestuario inicial.

**30. [m] 06 §2 · registro.**
- La clienta tutea y el agente tutea en la opción A, pero en la C usa "usted". Un agente de call center usaría "usted" con el cliente. Unificar: en llamadas a clientes, el agente usa "usted" y la clienta tutea si quiere. Esto cumple "tuteo en los diálogos" sin parecer descuido.

**31. [m] 04 D3 contra 06 §4 y §3.**
- Dalia: 04 dice que le tatúa "un lunar falso" y 06 dice "un bigote con plumón". Lila: 04 dice "sticker para su jefe imaginario" y 06 dice "gato con corbata". Unificar.
- Lila "escribe larguísimo" (02), pero su mensaje en 06 §16 es muy corto. Añadir un mensaje largo de ejemplo.

**32. [m] 07 contra 05 · lugar equivocado.**
- 05 Valeria Malo ve "el Ángel desde el Metrobús bajo la lluvia" y 07 lo asocia al "Metrobús Insurgentes". El Ángel está sobre Paseo de la Reforma, y por ahí corre la Línea 7. Corregir a "Metrobús de Reforma".
- Parque México (Condesa) no está en Roma Sur. 03 solo lo menciona como alternativa a la Cineteca (en Xoco), así que es correcto, pero 07 debería anotar las colonias.

**33. [m] 05 · epílogos y SASTRERIA.**
- Los finales de chica no mencionan el estado de la sastrería de don Anselmo, que es el hilo trágico principal. Dalia Bueno dice "rincón de sastrería-arte" aunque la sastrería podría estar PERDIDA.
- Corrección: añadir a cada final de chica una línea de epílogo variable según SASTRERIA (salvada / traspasada / perdida), o condicionar esa frase.

**34. [m] 05 G1 · frase confusa.**
- "atiende en su ciudad con un traje que él mismo cosió" no se entiende. Proponer: "atiende a sus clientes en la sastrería, con un traje que él mismo cosió".

---

## C. Tono (comedia y tragedia)

**35. [M] Regla de 00 §2: "los finales buenos tienen una grieta y los malos un momento de ternura".**
- Cumplen la regla: Lila Bueno, Valeria Bueno y Cami Malo (la pulsera). Incumplen:
  - Dalia Bueno: sin grieta. Añadir que el taller viejo queda lleno de deudas heredadas y que ella no deja de pensar en su madre.
  - Rosy Bueno: sin grieta. Su hermano Chuy o la deuda del instrumento.
  - Cami Bueno: sin grieta. El miedo a quedarse sin sueldo al renunciar.
  - Rosy Malo y Valeria Malo: sin ternura. Añadir un gesto pequeño (ella le deja pagada la cuenta del restaurante, el recibo con una nota cariñosa).
  - Todos los Neutros están en registro "agridulce" sin chiste. Añadir un remate cómico a cada uno.

**36. [M] 03 / 06 §13 · tono de la chica castigo.**
- El texto se compromete con que "el humor no se burla de ella". Pero la Tía Lupe dice "¡Y de buen comer!", un chiste a costa del cuerpo, y la ficha la describe con "rostro poco agraciado". Para sostener la regla de 03, el chiste debe ir al modal y al Dandy, no al cuerpo. Sustituir "de buen comer" por una frase sobre su carácter ("¡Y no se deja de nadie!") y evitar adjetivos físicos negativos en las fichas de arte.
- Pendiente de Leonardo (ya anotado en 00 §9): confirmar el concepto "AIM3P" y el tono de la chica castigo. Hay una tensión de diseño que Leonardo debe ver: el final de Chela es de los más cálidos del juego, y "castigo" pasa a ser "recompensa". Es coherente con la moraleja, pero conviene que lo apruebe.

---

## D. Correspondencia con las mecánicas del GDD (01-diseno-juego.md)

**37. [M] Variables de la historia que el GDD no recoge.**
- El GDD define cuatro recursos (dinero, tiempo, energía, afinidad). La historia usa además REP, MENT, GHOST, ESTILO, DEUDA, PAPA_AYUDA, EV_x, ACTIVA_x, RIESGO_DESCUBRIR, DESCUBIERTO, CAMINO, DESPEDIDO, CHELA_AFI. Pedir a jugabilidad que las incorpore al GDD §4 y a docs/balance/. docs/balance/ todavía no existe.

**38. [M] El GDD pide tiempo en bloques por día, y la historia no lo define.**
- 04 no dice cuántos bloques tiene un día, cuánto cuesta cada actividad (trabajo, cita, descanso) ni cómo se avanza de un evento fijo al siguiente. Entre los Días 15 y 29 y entre los Días 61 y 90 casi no hay contenido definido.
- Sin citas libres entre eventos, las sumas de AFI de los eventos fijos de una sola chica no llegan a 75 (por ejemplo Valeria: 8 + 4 + 6 + 8 + 15 + 8 + 10 + 8 ≈ 67 y eso con casi todas las opciones perfectas). Los finales Bueno dependen de un sistema de citas libres que nadie ha definido.
- Pedir a jugabilidad: bloques por día, valor de AFI por cita libre, y confirmar con un cálculo que AFI ≥ 75 es alcanzable en la ruta de cada chica sin condenar a las demás.

**39. [M] Dos sistemas de ropa sin conciliar.**
- 04 usa ESTILO global (D2-A +25, D16-D +20). 08 da puntuación por prenda y por chica (−2 a +2). No se dice cómo ESTILO se relaciona con la tabla. Tampoco cómo se convierte la escala de regalos (−3 a +3) en puntos de AFI.
- Precios: D2-A pone un traje de $6,000 y 08 pone el traje entallado en $4,500. DEUDA +$6,000 y "−$800 por quincena" se cuentan como dos deudas; aclarar si es un solo crédito en cuotas.
- Corrección: ESTILO = suma ponderada de lo que viste; regalo = AFI × 3; fijar un único precio.

**40. [m] El call center como escena jugable.**
- El GDD §5 pide que el desempeño en llamadas defina bono, energía y ánimo. La historia solo scripta tres llamadas (D1, D6, D9). Falta una plantilla de llamadas recurrentes, y el bono por desempeño no está ligado a REP en 04. Pendiente de jugabilidad (GDD §14), pero 04 debería referenciar cómo REP se mueve con las llamadas diarias.

**41. [m] Autoguardado.**
- El GDD pide autoguardado en decisiones importantes. 04 marca ★ en D4, D7, D8, D12, D13, D14, D16 y D18, pero no en los eventos clave por chica (D9), que son las decisiones con más consecuencias. Añadir ★ a D9 (los cinco eventos).

**42. [m] Las tramas del Acto 3 no tienen escenas ni decisiones.**
- 02 promete: Lila expone con nombre propio, Dalia decide cerrar el taller, Rosy elige entre ciudad o gira, Valeria ve caer a su padre, Cami se gradúa. Los finales de 05 dependen de esos hechos, pero 04 no tiene ninguna decisión del Acto 3 por chica (solo D14 a D18, genéricos).
- Corrección: añadir un D14b "Subtrama del Acto 3" por chica, con una decisión y un EV_3. Si no, los finales usan hechos que el jugador no puede influir.

---

## E. Pendientes que no son errores (para registro)
- Nombres definitivos, nombre real del Dandy y tono de la chica castigo: Leonardo (ya anotado en 00 §9).
- docs/balance/ no existe todavía; jugabilidad debe crearla.
- Las empresas del juego ("Línea Directa Servicios", "Sastrería Montes") deben confirmarse como no existentes antes de publicar.
- Nota de arte de 00 §4 (rediseño estilizado, sin la marca de agua de la imagen 03): correcta, mantener.

## Resumen para historia (orden sugerido de corrección)
1. Primero los críticos (#1 a #6, #17, #18). Los puntos #1 a #3 son una sola reescritura de 05.
2. Después los medios de ramas y personajes (#7 a #13, #19 a #27, #35 a #39, #42).
3. Los menores al final (#14 a #16, #28 a #34, #40 y #41).

Cuando historia aplique los cambios, volver a pasar por juez-historia para una segunda revisión. No se aprueba hasta que #1 a #6, #17 y #18 estén resueltos.

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/revisiones/_indice|revisiones]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

