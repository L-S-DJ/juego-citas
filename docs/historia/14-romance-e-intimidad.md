---
tipo: nota
proyecto: juego-citas
actualizado: 2026-11-30
descripcion: Sistema de romance e intimidad adulta: age-gate, aviso de contenido maduro, etapas, requisitos por chica, consentimiento, escenas y consecuencias en la trama. Borrador v0.5.
---
# 14 · Romance e intimidad adulta · BORRADOR, NO APROBADO (v0.5)

> **Juego para adultos (18+).** Este documento define **cuándo, por qué y con qué consecuencias** puede haber encuentros íntimos **antes del final**. Se escribe con **elipsis y tono adulto, sin descripciones gráficas**. El nivel visual del arte y el de la escena en pantalla **los decide Leonardo** (pendiente de aprobación; ver §14). Relacionado: perfiles en [[juego-citas/docs/historia/02-perfiles-chicas|02]], árbol en 04, finales en 05. Escenas escritas de la invitación, "esperemos", "hoy no", insistir, cuidado por embriaguez y "mañana siguiente": [[juego-citas/docs/historia/15-escenas-pendientes|15 §F]]; la pregunta de exclusividad al llegar a ETAPA 3: [[juego-citas/docs/historia/06-dialogos|06 §11]].

## 1. Principios de diseño
1. **Adultos, siempre.** Todas las chicas son mayores de edad (23 a 29 años, ver 02) y el protagonista tiene 27.
2. **Consentimiento explícito y bidireccional.** Ninguna escena ocurre sin que la chica lo proponga o acepte con claridad en diálogo, y el jugador puede preguntar ("¿estás segura?") y **respetar un "hoy no"**.
3. **Opcional.** Nunca es requisito para avanzar ni para un final bueno. El jugador puede llevar el romance sin ninguna escena íntima (finales Bueno posibles).
4. **No gratuito.** Cada escena íntima debe (a) **revelar algo del personaje**, (b) **cambiar una variable de la trama** y (c) tener una **"mañana siguiente"** que mide cómo trata él a la persona. Nada de "recompensa mecánica" ni de acumular escenas.
5. **Tono tragicómico.** Hay humor (la azotea con tinaco, el perro del vecino, el zapato bicolor) y hay vulnerabilidad real. La comedia no se burla de la persona ni del cuerpo.
6. **Elipsis.** El texto fundamenta con "fundido a negro", sugerencias, diálogo y detalles; no describe el acto.
7. **Sin coerción ni embriaguez.** Si alguna de las dos personas está claramente alterada por alcohol, la escena **no ocurre** y el juego ofrece una opción de cuidado (acompañarla a casa) que **suma** afinidad.

## 2. Age-gate y aviso de contenido maduro (para Steam)
**Textos de la tienda y de las pantallas de aviso: tono formal "usted" por defecto.**
### 2.1 Pantalla de edad (al primer arranque y en cada instalación)
> **Contenido para adultos.** "El Dandy" contiene temas y escenas para mayores de 18 años. Por favor, indique su fecha de nacimiento para continuar. Si usted es menor de edad, no podrá acceder a este juego.
- Selector de fecha de nacimiento. Si < 18 años: pantalla de salida. **No se almacenan datos personales**; solo un indicador local "mayor de edad: sí".
- Se repite si el jugador cambia de perfil.

### 2.2 Aviso de contenido maduro
> **Aviso.** Este juego incluye: **escenas románticas y de intimidad entre adultos (sin escenas explícitas en la versión estándar)**, lenguaje fuerte, consumo de alcohol, situaciones de asalto sin violencia gráfica, deudas, cobranza, duelo y ansiedad. Puede ajustar el nivel de contenido en Opciones.

### 2.3 Ajustes del jugador (Opciones → Contenido)
| Opción | Efecto |
|---|---|
| **Completo** (nivel decidido por Leonardo; por defecto: **sugerente**) | Escenas íntimas con elipsis y arte atenuado |
| **Atenuado** | Solo la "mañana siguiente" y los diálogos; la escena íntima se resume en una **viñeta de transición** |
| **Omitir** | La escena íntima no se muestra: aparece una **línea de resumen** ("pasaron la noche juntos") y se aplican igual las consecuencias de trama |
**La trama funciona igual con cualquier opción:** lo que importa son las variables (INTIM_x), no el contenido gráfico.

### 2.4 Steam (checklist, por verificar con las políticas vigentes)
- Completar el cuestionario de contenido de la tienda indicando contenido sexual/maduro según el nivel final.
- Página de la tienda con aviso de edad; etiquetas de contenido maduro.
- Revisar con marketing y Leonardo si conviene versión "estándar" (con elipsis) y un DLC con contenido más explícito (decisión de monetización, ver 03).
- **No se publica nada sin aprobación de Leonardo.**

## 3. Etapas del romance (por chica)
**ETAPA_x** (0 a 5). La subida es gradual y se guarda; **nunca baja** por sí sola (salvo rupturas: ver §10).
| Etapa | Nombre | Qué es | Requisito |
|---|---|---|---|
| 0 | Desconocida | Sin contacto | — |
| 1 | Conocida | Primer encuentro | ACTIVA_x |
| 2 | Cercana | Confianza; mensajes cotidianos | AFI ≥ 25 y ≥ 3 encuentros |
| 3 | Romántica | Primer beso, coqueteo abierto | AFI ≥ 45, EV_x ≠ FALLO, Día ≥ 40 |
| 4 | **Íntima** | Una noche (o más) de intimidad | AFI ≥ 60, llave de la chica (§5), Día ≥ 45, ENERGIA ≥ 40, ANIMO ≥ 30, consentimiento |
| 5 | Compromiso | CAMINO = esta chica | D14 |
**Una chica puede quedarse en etapa 3 o 4 sin ser CAMINO.** Tener más de una en etapas 3 o 4 es la fuente de comedia y de tragedia (ver §11).

## 4. Requisitos globales para etapa 4
1. **AFI_x ≥ 60.**
2. **Llave de la chica** (única, ver §5).
3. **EV_x ≠ FALLO** (si falló su evento clave, la puerta está cerrada hasta que se repare con D13-A o D14-A).
4. **Día ≥ 45** (después de los eventos clave; así la intimidad es consecuencia, no atajo).
5. **ENERGIA ≥ 40 y ANIMO ≥ 30.** Si no: **escena cómica de fracaso**: se queda dormido, o llega en mal estado; no hay penalización de AFI, pero la oportunidad se pospone 7 días.
6. **Ningún estado de embriaguez** (si hubo alcohol en la cita: ver §8).
7. **Sin SIN_CEL/SIN_TARJETA críticos:** si está sin teléfono, la invitación no llega (se pierde el momento).
8. **Consentimiento explícito:** la chica propone o acepta con diálogo; el jugador puede pedir confirmación.

## 5. Llaves y secretos por chica
| Chica | Llave (qué debe ocurrir) | Lugar | Secreto que se revela en la intimidad | Variable que cambia |
|---|---|---|---|---|
| **Lila** | EV_LILA = OK + **cuaderno** (Día ~45, ella le muestra los dibujos con su nombre) + **2 citas tranquilas tras el beso** (sin presión) | Azotea de Carmelo (sin gente) | Su ansiedad viene de su papá que se fue; **nunca dejó que nadie la viera dormir** | EV3_LILA: si cuida, +8 al D14b; si presiona, FALLO |
| **Dalia** | EV_DALIA = OK + ver el **taller** y las cajas de su madre | Loft de Dalia en la Doctores | Tiene un tatuaje oculto con el nombre de su madre y una **carta sin enviar** (la carta se cierra en D14b: 16 §2.2) | EV3_DALIA: +8 si él cuenta sus deudas y la sastrería |
| **Rosy** | EV_ROSY = OK **por la vía de ayuda presente (D9-B)** + asistió a una presentación. **El préstamo de $3,000 (D9-A) da EV = OK pero NO cumple esta llave** (ella lo toma como dinero, no como presencia) | Un hotel sencillo del Centro (ficticio, sin nombre; no su casa, porque su hermano Chuy vive con ella) | Un **mecenas** (el licenciado Ledesma) le ofreció pagar el estudio "a cambio de compañía"; lo rechazó y teme que vuelva. **El mismo mecenas aparece con el contrato de D14b** | EV3_ROSY: si él la cuida, +8; si habla de dinero, FALLO |
| **Valeria** | EV_VAL = OK **y** ella no ha descubierto mentiras + una cita en el Bosque de Chapultepec | Departamento de Valeria en Polanco | Muestra los **documentos de las deudas de su padre**: las paga ella; llora | EV3_VAL: +8 si él no intenta "rescatarla" |
| **Cami** | EV_CAMI = OK (no la delató) + ≥ 2 **madrugadas** compartidas | Azotea de Carmelo (cuando sale de su turno, **2:30 a. m.**; con turno doble, 7 a. m.) | Tiene una **oferta de trabajo en Querétaro** y no se lo dijo a nadie; su mamá depende de ella | EV3_CAMI: +8 si va a su graduación |
**Detalle de cada una:** perfiles largos en 02 y escenas en §13.

## 6. Estructura de una escena íntima (4 tiempos)
1. **Invitación (diálogo):** quién propone y cómo. El jugador elige tono: tímido, bromista, respetuoso; también puede **decir "esperemos"** (+AFI si la chica estaba nerviosa; −0 si no).
2. **Confirmación (consentimiento):** pregunta explícita y respuesta de la chica ("sí", "sí, pero despacio", "hoy no"). Se puede **pausar** en cualquier momento.
3. **Escena (elipsis):** fundido; viñeta de objetos (el saco en una silla, un moño, un tatuaje); línea de diálogo íntimo que revela el secreto.
4. **Mañana siguiente (decisión):** ver §9. Ahí se mide el trato.

## 7. Rechazo y "hoy no"
| Situación | Resultado |
|---|---|
| Ella dice "hoy no" y él respeta | AFI +3 (respeto), sin penalización; puede reintentar en 7 días |
| Él insiste una vez | **PRESION_x = sí**, AFI −15, 14 días de bloqueo |
| Él insiste otra vez tras PRESION | **Ruta cerrada (CERRADA_x)**: no puede ser DESTINO ni más escenas; si la elige en D18, final **Malo (Frío)** |
| Ella dice "hoy no" y él se enoja o hace chistes hirientes | AFI −10 y PRESION_x |
**El juego no premia la presión ni la manipulación.** Es una regla del diseño, no del sistema de puntos.

## 8. Alcohol
- Citas con bebidas (Garibaldi, posadas): cada "ronda" suma al marcador de **ALCOHOL**. Con **≥ 3 rondas por persona** (o ambos "muy alegres"): **la escena íntima no ocurre**.
- **Opción de cuidado (gratis):** acompañarla a su casa en taxi de app/Metro; **AFI +5**, sin escena. Beto: "Eso sí es ser caballero". *(Escena escrita en 15 §F5, con Rosy en Garibaldi.)*
- Valeria es la más estricta: no toma en cita; Rosy y Dalia beben con moderación; Lila y Cami casi no beben.

## 9. La mañana siguiente (decisión que mide el trato)
| Opción | Efecto en INTIM_x | AFI | Otros |
|---|---|---|---|
| **A. Quedarse, desayunar, no mirar el celular** | **CUIDADO** | +10 | ETAPA_x = 4 confirmada; "recuerdo íntimo" para el epílogo |
| **B. Quedarse un rato y salirse por el trabajo (con aviso)** | **NEUTRA** | +3 | — |
| **C. Salir corriendo sin avisar (o a otra cita)** | **FRIA** | −15 | MENT +1 si inventa una excusa; ETAPA_x se mantiene en 3 |
| **D. Contárselo a Beto o a un compañero con presunción** | **INDISCRETO** | −10 | RIESGO_DESCUBRIR +, BETO_CONF −3, rumor en el piso (REP −2) |
**Un caballero no cuenta (Regla 11 del Dandy).** La opción A es la que cumple la regla.

## 10. Consecuencias en la trama
| Efecto | Detalle |
|---|---|
| **Crisis de capturas (D13)** | Con INTIM_x ≠ NO la penalización de la chica **sube**: AFI −30 (en vez de −20); si CONFESADA_x: −10 (en vez de −5) |
| **REPARADO (05)** | Con INTIM_x ≠ NO, la reparación exige **AFI_X ≥ 70** (en vez de 60) |
| **Final Bueno (05)** | Requiere **INTIM_x ≠ FRIA y ≠ INDISCRETO**; si se cumple el resto pero INTIM_x ∈ {FRIA, INDISCRETO}, el final cae en **Neutro rebajado** con la línea: "Esa mañana me dolió más de lo que te dije." |
| **Subtrama del Acto 3 (D14b)** | La escena íntima desbloquea una línea extra (el secreto) que puede dar +8 al EV3 si se maneja bien |
| **Ruptura** | Si tras una escena íntima la chica es descubierta por otra, AFI −30 y ETAPA_x −1 (de 4 a 3) |
| **Reputación laboral** | Si INDISCRETO y el rumor llega a Barrera: REP −2; si es con Cami: AFI_CAMI −10 |
| **Embarazo / ITS** | **No se modelan en la v0.5** (decisión de diseño: evitar un giro tonal no deseado). Pendiente para Leonardo si desea una subtrama sobre "cuidado" (es un tema válido para el tono adulto) |
| **Cuidado** | Antes de la escena existe una línea de diálogo tipo "¿vamos con cuidado?" que **suma AFI +2 y nunca resta**; sirve como tono de responsabilidad |

## 11. Varias chicas a la vez
- **Etapa 3 o 4 con dos o más** es posible y genera **comedia nerviosa** (mensajes cruzados, nombres equivocados) y **tragedia** (si se descubre).
- **MENT:** cada excusa para esconder la segunda relación suma MENT.
- **Pregunta de exclusividad:** al llegar a ETAPA 3 cada chica pregunta "¿hay alguien más?" con su voz (06 §11); la respuesta es la mentira que luego repite en el Final S. **Cálculo del riesgo (04 D10):** cada chica con ETAPA ≥ 3 cuenta como "más expuesta". Si hay ≥ 2 chicas en etapa ≥ 4, **RIESGO_DESCUBRIR = sí automático** el Día 54.
- **La posada (D15b) y el Secreto (S)** mantienen su peso.
- **Tono:** se castiga con **consecuencias**, no con sermones. La narración tiene un narrador cómplice, no un juez.

## 12. Chela (la chica castigo)
**No hay escena íntima con Chela en esta versión.** Decisión de diseño explícita (aclarada tras la crítica del 30-nov): la regla de 03 sigue en pie ("el chiste nunca recae en el cuerpo"), así que **el motivo no es el cuerpo de Chela**. Su ruta es de **afecto y comedia por diseño**: su final es un hogar (el puesto, el recalentado, la familia de tianguis), no una escena de alcoba; es su registro, igual que Lila es ternura y Valeria es máscara. Su ruta llega hasta un **beso cómico** (ETAPA_CHELA hasta 3). **Pendiente de Leonardo:** si desea una escena con ella, tendrá **el mismo estándar de consentimiento y dignidad que las demás** y ninguna burla corporal.

## 13. Escenas (diálogos de muestra, con elipsis)
> Todas arrancan después de confirmar consentimiento. **Se muestra solo el diálogo y la viñeta.** Beto aparece solo en la "mañana siguiente" (opción D).

### Lila · "Tinta" (azotea de la Narvarte, Día ~52)
**NARRADOR:** Un tinaco con nombre propio ("Jacinto"), un tendedero con tres camisas y un foco de luz amarilla. Lila sube las escaleras con un cuaderno entre los brazos.
**LILA:** (bajito) ¿Está bien si… vamos despacio?
**CARMELO:** Podemos no ir a ningún lado.
**LILA:** No. Quiero ir. Pero despacio.
**CARMELO:** ¿Me dices cuándo parar?
**LILA:** (sonriendo) Tú dime cuándo se te acaba el saco.
**NARRADOR:** El saco cuelga de una silla de plástico. El moño torcido, de otra. *(Fundido.)*
**LILA (en la penumbra, mirando el cuaderno):** Nunca dejé que alguien me viera dormir.
**CARMELO:** No hace falta que duermas.
**LILA:** Quiero. Pero quédate un poco.

### Dalia · "Verdad" (loft de la Doctores)
**NARRADOR:** El estudio huele a tinta, a vinilo y a café recalentado. En la pared, el peluche sonriente con un moño nuevo.
**DALIA:** ¿Y ese bigote es tuyo o de tu personaje?
**CARMELO:** Es mío. Mi dignidad ya la entregué.
**DALIA:** Mejor. *(se sienta en el taburete de tatuar)* ¿Seguro que quieres esto? Digo, yo no. O sea, sí. Digo…
**CARMELO:** Dalia.
**DALIA:** ¿Qué?
**CARMELO:** Si quieres, vamos. Si no, también.
**DALIA:** *(se le sube la sonrisa)* Eres un caballero idiota. *(Fundido.)*
**DALIA (más tarde, con una manta):** Te enseño un tatuaje que nadie ha visto.
**NARRADOR:** Detrás del hombro, con letra pequeña: "Amalia". Es el nombre de su madre. Carmelo no dice nada: pone la mano encima, con cuidado.

### Rosy · "Presencia" (un cuarto sencillo del Centro, Día ~48)
**NARRADOR:** La luz de un anuncio de neón entra por la cortina. Rosy trae el corsé rosa palo; lo desabrocha con calma.
**ROSY:** ¿Sabes qué es lo bonito de ti?
**CARMELO:** ¿Mi corbata?
**ROSY:** Que no me trajiste nada. Solo viniste.
**CARMELO:** Traje el sombrero.
**ROSY:** *(riendo)* Ese sí lo dejo. *(Fundido.)*
**ROSY (después, bajito):** Un señor me ofreció pagarme el estudio. A cambio de… compañía. Le dije que no. Pero a veces pienso en decir que sí.
**CARMELO:** ¿Quieres que te diga qué pienso?
**ROSY:** No. Quiero que te quedes callado y que no me prestes nada.
**CARMELO:** Eso sí lo puedo hacer.

### Valeria · "Sin máscara" (departamento de Polanco, Día ~54)
**NARRADOR:** Un sillón de piel, una lámpara cara y una carpeta sobre la mesa de centro. Valeria se quita los tacones.
**VALERIA:** Llegaste a la hora. Raro.
**CARMELO:** Es la única hora en la que sé llegar contigo.
**VALERIA:** *(tras un silencio)* Mira esa carpeta. Son las deudas de mi papá. Yo las pago.
**CARMELO:** No tienes que enseñarme eso.
**VALERIA:** Sí tengo. Si no, esto sería otra cena de fachada. *(se acerca)* ¿Seguro que no vas a intentar rescatarme?
**CARMELO:** Seguro que no.
**VALERIA:** Bien. *(Fundido.)*
**VALERIA (al amanecer, con la blusa de terciopelo en el respaldo):** Hoy no hay agencia. Hoy no hay padre. Hoy hay café.

### Cami · "Lealtad" (azotea, 2:30 a. m., tras el turno)
**NARRADOR:** Cami llega del turno, a las 2:30 de la madrugada, con el hoodie y los lentes torcidos. Trae una bolsa de tacos de canasta recalentados, "porque a esta hora solo abre el señor del carrito".
**CAMI:** Si me dices "mi reina", me voy.
**CARMELO:** Te iba a decir "Rojas".
**CAMI:** Mejor. *(se sienta en el piso)* Oye, no sé qué hago aquí.
**CARMELO:** Cenando. O desayunando. Depende de a quién le preguntes.
**CAMI:** Tacos de canasta y un bigote. Qué elegancia. *(se ríe, nerviosa; luego deja de reír)* ¿Sí quieres?
**CARMELO:** Si tú quieres.
**CAMI:** Quiero. *(Fundido.)*
**CAMI (más tarde):** Tengo una oferta en Querétaro. No se lo he dicho a nadie.
**CARMELO:** Gracias por decírmelo.
**CAMI:** No me digas "gracias". Dime "no te vayas". O "vete". Pero dime.

### Mañana siguiente (ejemplo compartido)
- **(A)** "Hay café en la cocineta. Y yo no tengo nada que hacer hasta las diez." → CUIDADO, AFI +10.
- **(B)** "Tengo que irme a trabajar, pero te escribo." → NEUTRA, AFI +3.
- **(C)** *(sale corriendo; deja la puerta abierta)* → FRIA, AFI −15.
- **(D)** *(a Beto, en el piso)* "Güey, anoche…" → **BETO:** "Un caballero no cuenta, güey. Menos en voz alta." → INDISCRETO.

## 13b. Presupuesto de AFI (aviso a jugabilidad)
Para llegar a etapa 4 hace falta **AFI ≥ 60 hacia el Día 45–48** en cada ruta; con las nuevas penalizaciones (asaltos, citas canceladas por tiempo extra, −2 por promesas tras SIN_CEL) esto **está por demostrar** y es tarea de jugabilidad (04 §6). Si no se alcanza, la intimidad queda inactiva y la trama no cambia: es opcional.

## 14. Pendientes para Leonardo
1. **Nivel visual por defecto** (sugerente vs. atenuado vs. explícito) y política de DLC (03).
2. **Chela:** confirmar que no hay escena íntima con ella.
3. **Cuidado/ITS/embarazo:** confirmar que no se modelan en v0.5.
4. **Revisión de políticas de Steam vigentes** (marketing) antes de publicar la página.
5. **Legal:** la pantalla de edad es declarativa; si se quiere verificación más fuerte, requiere asesoría (no se implementa aquí).

## 15. Variables (para 04 §1)
ETAPA_x (0–5), INTIM_x (NO/CUIDADO/NEUTRA/FRIA/INDISCRETO), PRESION_x (sí/no), CERRADA_x (sí/no), INTIM_COUNT, ALCOHOL, EDAD_OK (local).

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/historia/_indice|historia]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

