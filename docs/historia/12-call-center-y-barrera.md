---
tipo: nota
proyecto: juego-citas
actualizado: 2026-11-30
descripcion: Trabajo en el call center: el jefe Barrera, el día a día, 24 plantillas de llamada (6 aquí y 18 en el documento 17), llamadas especiales y escenas con el jefe. Borrador v0.8.
---
# 12 · Call center y el jefe Barrera · BORRADOR, NO APROBADO (v0.8)

> Empresa ficticia: **Línea Directa Servicios**, colonia Nápoles, sobre Insurgentes Sur. Tono: comedia de oficina con tragedia de precariedad. En llamadas, **el agente trata de "usted" al cliente** (excepción narrativa de 00 §8) y el cliente puede tutearlo. La Serpiente (el minijuego) está en [[juego-citas/docs/historia/13-serpiente-minievento|13]]. El peso económico del empleo, en [[juego-citas/docs/historia/10-economia-y-deudas|10]].

## 1. El lugar
- **Piso 2 de un edificio de la colonia Nápoles.** Sesenta cubículos en filas, una pantalla de **métricas** en rojo y verde, **22 pósters motivacionales** (Beto los contó), una cocineta con microondas y una máquina de café mala.
- **Turnos:** día 9:00–19:00; noche 18:00–2:00 (Cami). **Traslape 18:00–19:00 = "la cena de cambio de turno"**.
- **Métricas que importan (sin marcas):** **TPL** (tiempo promedio por llamada), **RPL** (resolución en la primera llamada), **CAL** (calidad según monitoreo) y **satisfacción**. Barrera las recita como un rezo.
- **Equipo:** Carmelo (empatía alta, TPL alto), Beto (rápido, creativo), Cami (noche, irónica), **doña Chabela** (limpieza de la tarde, sabia y chismosa), **Nancy** (calidad: escucha las llamadas con audífonos y cara de funeral), **Tere** (recursos humanos: manda comunicados con signos de admiración).

## 2. El Licenciado Rodolfo Barrera
**Ficha:** Rodolfo Barrera Ochoa, 46 años, jefe de piso. Estatura baja, traje gris que le queda un poco estrecho, corbata con alfiler de "reconocimiento a la excelencia", reloj con correa de plástico que presume de "titanio". Perfume dulce.
**Voz:** "A ver, a ver, a ver…", "equipo", "mi gente", "retroalimentación", "oportunidad de mejora". Golpea el escritorio con un bolígrafo cuando se pone nervioso. Odia que lo llamen "Barrerita" (Beto y Cami lo hacen a sus espaldas).
**Qué parece:** un villano de oficina que premia con frases y castiga con métricas.
**Qué es:** un hombre **divorciado, que vive con miedo a que la Gerencia de Operaciones lo cambie por un sistema automático**, que come solo en el microondas, y cuya hija **Mariana** (10) vive con su mamá en Cuernavaca y lo ve cada dos fines de semana. La **foto de Mariana** está pegada detrás de un póster.
**Secreto cómico (ver 13):** lleva **once años** de récord en la **Serpiente**, escondido en la PC de su oficina: **1,248 puntos**. Es lo único que lo hace sentir bien.
**Arco:** de enemigo cómico a **espejo** de Carmelo: dos hombres que sostienen una **pose** (el jefe con los números, el dandy con el traje). Si Carmelo lo trata como humano (BARRERA_CONF alta), Barrera le da una **carta de recomendación** y un consejo que lo marca.
**Variable:** **BARRERA_CONF** (0–100, inicia 40): sube con respeto, resultados y escucha; baja con burlas, mentiras y la Serpiente descubierta.

## 3. Jornada y llamadas
**Estructura del día (laborable):**
| Bloque | Qué ocurre |
|---|---|
| 9:00–9:15 | Junta de arranque (Barrera) |
| 9:15–13:30 | Llamadas (4 a 6 escenas cortas; 3 "tiempos muertos" posibles) |
| 14:00–15:00 | Comida con Beto |
| 15:00–19:00 | Llamadas, monitoreos, una escena con Barrera |
| 18:00–19:00 | Cena de cambio de turno con Cami (si es activa) |
**Resultado de la llamada:** **Bueno / Regular / Malo**. El día se califica por mayoría; la semana, por días (04 §6): ≥ 4 días buenos → REP +2; ≥ 3 malos → REP −2. Un mal día baja ENERGIA −10 en la noche.

### Los tres tonos del jugador
| Tono | Qué hace | Funciona con | Falla con |
|---|---|---|---|
| **Empatía** | Reconoce la emoción y resuelve ("con todo respeto, es horrible") | Furioso, Vulnerable | Coqueto (se anima) |
| **Protocolo** | Sigue el guion y da plazos | Confundido | Furioso, Vulnerable |
| **Ingenio** | Humor o atajo creativo | Coqueto, Confundido (con cuidado) | Vulnerable y Furioso (puede explotar) |
> **Aclaración (C32):** los tres tonos son **Empatía / Protocolo / Ingenio**. En la llamada de Valeria (D1) la tercera opción es el **Ingenio en su forma coqueta**: una subforma del Ingenio, no un cuarto tono.
**Tabla de resultado (referencia):** tono correcto → Bueno; tono neutro → Regular; tono equivocado → Malo. **Ingenio** tiene riesgo: 70 % Bueno / 30 % Malo si el cliente es Coqueto o Confundido; si falla, TPL sube y Nancy lo anota.

### Las 24 plantillas (4 tipos × 6 motivos)
| Motivo | Furioso | Confundido | Coqueto | Vulnerable |
|---|---|---|---|---|
| **Cargo duplicado** | "¡Me cobraron dos veces la cena!" | "No sé qué es un 'cargo duplicado'" | "¿Y si me regresa el dinero con una cena?" | "Era el dinero de la renta…" |
| **Falla de servicio** | "¡Tres días sin señal!" | "Mi router hace ruido de gallina" | "Su voz sí tiene buena señal" | "Mi mamá no puede llamar a mi hermano" |
| **Tarjeta bloqueada** | "¡Mi tarjeta se bloqueó en la tienda!" | "¿Qué es una 'contraseña de seguridad'?" | "Bloquéeme también el corazón" | "Estoy en el hospital sin tarjeta" |
| **Paquete perdido** | "¡Mi paquete está en la nada!" | "¿Por qué llegó una caja de cebollas?" | "¿Dónde dejó mi paquete, bombón?" | "Era un regalo para mi hijo" |
| **Cobro de seguro** | "¡Me cobran un seguro que nunca pedí!" | "¿Seguro de qué?" | "Asegúreme que me va a llamar" | "Mi esposo falleció, me siguen cobrando" |
| **Cancelación** | "¡Quiero cancelar ya!" | "No sé cómo se cancela y tengo miedo" | "Lo cancelo si me dice su nombre completo" | "Ya no puedo pagarlo" |
> Sin repetir el mismo motivo tres días seguidos (GDD §5). Las 24 plantillas tienen escrita su llamada con 3 respuestas (E/P/I) y la reacción del cliente: **L1 a L6 aquí abajo y las otras 18 (P07 a P24) en [[juego-citas/docs/historia/17-plantillas-llamadas|17 · plantillas]]**. Las llamadas con **cameo** (§5) sustituyen plantillas.

### Llamadas con diálogo completo (ejemplos para el guionista y el GDD)
**L1 · Furioso + Cargo duplicado** (el mismo guion de Valeria en 06 §2)

**L2 · Confundido + Falla de servicio**
**CLIENTE (don Rafa):** Joven, mi aparato hace "cuac cuac" desde ayer.
- **(P) Protocolo:** "Con gusto lo ayudo, señor Rafa. ¿Puede decirme qué luz tiene encendida en el módem?"
  **DON RAFA:** La verde… o la azul… como los semáforos.
  → Regular (se resuelve en 8 minutos; TPL sube).
- **(I) Ingenio:** "Señor Rafa, suena a que su módem se creyó gallina. Si lo desconecta 30 segundos, vuelve a ser aparato."
  **DON RAFA:** ¡Ahorita! *(silencio)* ¡Funcionó! Qué bien que tiene sentido del humor.
  → Bueno. (30 %: "¿Se burla de mí?" → Malo.)
- **(E) Empatía:** "Debe ser desesperante no tener internet. Vamos con calma, ¿le parece?"
  → Bueno.

**L3 · Coqueto + Cancelación**
**CLIENTE (Yoli):** Si me dice su nombre completo, cancelo.
- **(I) Ingenio:** "Carmelo Montes de Oca. Pero para cancelar, nada más necesito su número de cuenta."
  **YOLI:** Un hombre serio. Me gustan. *(cancela, risas)* → Bueno.
- **(E) Empatía:** "Gracias, qué amable. Ya tengo su cancelación en proceso." → Regular.
- **(P) Protocolo:** "Mi nombre es Carmelo y le atiendo para esta cancelación." → Regular.
(Nota: **bueno para la cuenta, malo para el expediente**: Yoli cancela y se ríe (resultado Bueno), pero **Nancy** anota que coqueteó y el expediente resta REP −3.)

**L4 · Vulnerable + Cobro de seguro**
**CLIENTA (señora Estela):** Me siguen cobrando el seguro de mi esposo… y él ya se murió hace un mes.
- **(E) Empatía:** "Lo lamento mucho, señora Estela. Voy a cancelar el cobro y a pedir el reembolso del último mes. Con todo respeto, no tiene por qué pagar un seguro por su dolor."
  **SEÑORA ESTELA:** …Gracias, joven. Es la primera persona que no me lee un guion.
  → Bueno; **ANIMO −3** (la llamada lo toca) pero **REP +2**.
- **(P) Protocolo:** "Para cancelar, necesito el acta de defunción." → Malo (TPL bueno, trato frío). Nancy: "Muy correcto. Muy inhumano."
- **(I) Ingenio:** "Ni la muerte nos libra del cobro, ¿verdad?" → Malo grave (REP −10; Barrera lo llama).

**L5 · Furioso + Tarjeta bloqueada**
**CLIENTE (Ing. Zúñiga):** ¡Mi tarjeta se bloqueó en la caja de la tienda! ¡Me hicieron pasar la vergüenza de mi vida!
- **(E):** "Debe haber sido humillante frente a toda la fila. Vamos a desbloquearla ahora mismo." → Bueno.
- **(P):** "Por seguridad, necesito verificar sus datos." → Malo (más enojo).
- **(I):** "Su tarjeta se asustó con la fila." → Malo.

**L6 · Confundido + Paquete perdido** (humor)
**CLIENTA (señora Pili):** Me llegó una caja con cebollas. Yo pedí un ventilador.
- **(P):** "Reviso su guía, señora. ¿Puede leerme el número?" → Regular.
- **(I):** "Con tanto calor, las cebollas son para llorar de frío." → Bueno (ella ríe).
- **(E):** "Qué sorpresa tan extraña. Vamos a corregirlo." → Regular.

## 4. Las interacciones con Barrera (escenas, con diálogos)
| ID | Cuándo | Escena |
|---|---|---|
| BA1 | Lunes | Junta de arranque: frases de póster |
| BA2 | Semanal (aleatorio) | Escucha monitoreada de una llamada |
| BA3 | Cada 2 semanas | Retroalimentación 1 a 1 ("el sándwich") |
| BA4 | Día 10 | Imagen corporativa: Barrera quiere a Carmelo en el folleto |
| BA5 | Cuando hay cita | Pedir salir temprano |
| BA6 | Cuando hay deuda | Adelanto de nómina |
| BA7 | Día 36 | Pedir aumento |
| BA8 | Día 50 | Revisión REP #1 y despidos |
| BA9 | A pedido | Horas extra ("la noche es joven") |
| BA10 | Mora ≥ 45 días | El cobrador en recepción |
| BA11 | Día 66 | **Barrera humano**: la foto de Mariana |
| BA12 | Día 74 | Revisión REP #2 (viernes, quincena) |
| BA13 | Día 81 | Convivio navideño: tamales y la Serpiente (ver 13) |

### BA1 · Junta de arranque (lunes, 9:00)
**BARRERA:** ¡Equipo! ¡Buenos días! *(golpea la pantalla)* Esta semana: más resolución, menos tiempo y cero quejas.
**BETO (bajito):** Cero quejas… y que nos paguen.
**BARRERA:** ¿Dijo algo, Cuevas?
**BETO:** Que me encanta el optimismo, licenciado.
**BARRERA:** Recuerden: "Si puedes soñarlo, puedes atenderlo". *(señala un póster)* Tengo veintidós y todos ciertos.
**NARRADOR:** El Dandy asiente como alumno de primer año. Cami, por el audífono: "veintidós y todos con errores de ortografía".

### BA2 · Escucha monitoreada
**NANCY (a sus audífonos):** Lo felicito, Montes de Oca. Empático, claro y un 4 % por arriba del TPL.
**CARMELO:** Gracias, licenciada.
**NANCY:** No es un elogio. Es una observación. *(anota)*

### BA3 · Retroalimentación 1 a 1 (el sándwich)
**BARRERA:** Mire, Carmelo. Le voy a dar retroalimentación. Primero algo bueno: usted es el agente con mejor trato. Luego algo regular: su TPL es largo. Y, para cerrar, algo bueno: se ve usted muy bien.
**CARMELO:** ¿Eso es un elogio?
**BARRERA:** Es una estrategia de imagen. Usted es el **rostro** de este piso.
- **(A)** "Gracias, licenciado." → REP +1, BARRERA_CONF +3.
- **(B)** "Le propongo reducir el TPL, pero no el trato." → REP +2.
- **(C)** "Mi saco no entra en la métrica." → REP −2, BARRERA_CONF −5, Beto casi se atraganta.

### BA4 · El folleto (Día 10)
**BARRERA:** Quiero su foto en el folleto de bienvenida. "Atención con elegancia".
**CARMELO:** Con todo respeto, ¿me van a pagar la imagen?
**BARRERA:** Le voy a dar algo mejor: **visibilidad**.
- **(A) Aceptar:** REP +5, ESTILO +2; **Cami** se burla ("el rostro de Línea Directa"); si él está en deuda, se siente peor.
- **(B) Negarse:** REP −2; Barrera lo toma como desaire.
- **(C) Negociar bono:** REP 0 y 50 %: $300 extra / 50 %: no.

### BA5 · Salir temprano (cuando hay cita)
**CARMELO:** Licenciado, ¿puedo salir a las 17:30? Es una emergencia familiar.
**BARRERA:** ¿Qué emergencia?
- **(A) Verdad:** "Tengo una cita." → REP −1, MENT 0, BARRERA_CONF +2 ("respeto la honestidad").
- **(B) Mentira:** "Mi tía está enferma." → MENT +1; si Barrera lo descubre (Tía Lupe llama al piso para saludar): REP −10.
- **(C) No pedir permiso y salirse:** REP −5, ANIMO −3.

### BA6 · Adelanto de nómina
**CARMELO:** Licenciado, necesito un adelanto de quincena.
**BARRERA:** Aquí no hay adelantos. *(pausa)* Pero tengo uno, porque usted me cae bien. $1,500, una sola vez.
**CARMELO:** Gracias.
**BARRERA:** Y ya no me pida más, porque eso es "una oportunidad de mejora financiera".
→ DINERO +$1,500 (a BANCO), REP −3, ADELANTO_USADO = sí.

### BA7 · Pedir aumento (Día 36)
> Las respuestas de Barrera a BA3, BA4, BA5, BA7, BA9 y BA11 están escritas en [[juego-citas/docs/historia/15-escenas-pendientes|15 §E]]; la **señal visible de confianza** (BARRERA_CONF cruza 50: "Usted me cae menos mal") también.
**CARMELO:** Licenciado, creo que merezco un aumento.
**BARRERA:** Mire. No hay presupuesto. Pero hay **reconocimiento**.
**CARMELO:** ¿Cuánto es el reconocimiento?
**BARRERA:** Es intangible.
- **(A)** Aceptar el reconocimiento → REP +2.
- **(B)** "Con todo respeto, el intangible no paga la renta." → REP −3, Barrera lo mira distinto (BARRERA_CONF +5: "me gustó la franqueza").
- **(C)** Amenazar con renunciar → 30 %: $300 de aumento; 70 %: REP −10.

### BA8 · Revisión REP #1 (Día 50)
**BARRERA:** Equipo, tengo noticias. Habrá una **reestructuración de fuerza operativa**.
**BETO (bajito):** Despidos.
**BARRERA:** Recibiré sugerencias sobre quién de ustedes tiene bajo desempeño. Mil quinientos pesos y mi gratitud.
*(Escena clave con Cami en 06 §12.)*

### BA9 · Horas extra
**BARRERA:** Hay un volumen alto de llamadas por cobros navideños. Se necesitan voluntarios hasta las once.
- **(A)** Aceptar → DINERO +$350 por bloque (nómina), REP +4, ENERGIA −20.
- **(B)** Rechazar → REP −1.
- **(C)** "Si me paga el taxi" → 50 %: +$150; 50 %: REP −2.

### BA10 · El cobrador en recepción
**RECEPCIONISTA:** Licenciado, hay un señor con una carpeta.
**SOTO (en recepción):** Busco a Carmelo Montes de Oca. Es por un asunto personal… urgente.
**BARRERA (en voz baja, con la sonrisa más fría):** ¿Es un asunto personal o es un asunto de la empresa?
**CARMELO:** Personal, licenciado.
**BARRERA:** Entonces será personal en su tiempo. *(a Soto)* Caballero, aquí no se cobran deudas en horario laboral.
→ REP −10, ANIMO −10; con BETO_CONF ≥ 30 Beto "se lleva a Soto a la cocineta" y gana tiempo.

### BA11 · Barrera humano (Día 66)
**NARRADOR:** Son las 8 p. m. El piso está casi vacío. Barrera come sopa instantánea frente a la pantalla de métricas. Detrás de un póster hay una foto de una niña con un moño.
**CARMELO:** ¿Es su hija, licenciado?
**BARRERA:** *(rápido)* Es Mariana. Tiene diez años.
**CARMELO:** Se parece a usted.
**BARRERA:** Pobrecita. *(sonríe por primera vez)* Dígame, Montes de Oca, ¿usted por qué se viste así?
- **(A) Honestidad:** "Porque mi papá es sastre y mi mamá murió." → BARRERA_CONF +15; **escena**: Barrera le habla de su divorcio y de su miedo al sistema automático; REP +3.
- **(B) Pose:** "Es parte de mi imagen profesional." → BARRERA_CONF 0.
- **(C) Burla:** "Porque algunos jefes se visten con pósters." → BARRERA_CONF −10.
**Efecto de BARRERA_CONF ≥ 60:** carta de recomendación en el Día 74 (REP +5) y, en finales, una línea en el epílogo.

### BA12 · Revisión REP #2 (Día 74)
**BARRERA:** Es una revisión de desempeño. *(abre una carpeta)* REP: [XX]. *(si ≥ 20)* Se queda. *(si < 20)* Lo lamento. *(sonrisa triste)* No es personal.
- Si BARRERA_CONF ≥ 60 y REP < 20: **Barrera lo defiende** y baja el umbral (REP < 15 = despedido). **La defensa no anula ACTA_3**: con ACTA_3 = sí **antes** de esta revisión el despido es automático (04 D11); si ACTA_3 ocurre **después** del Día 74, es suspensión de 1 quincena y no despido. Escena del despido, con tres variantes según BARRERA_CONF: [[juego-citas/docs/historia/15-escenas-pendientes|15 §B]].

### BA13 · El convivio de Navidad (Día 81)
Ver 13 (tamales y récord de Serpiente).

## 5. Llamadas con cameo (llamadas especiales)
| ID | Día | Quién llama | Efecto |
|---|---|---|---|
| **SC1** | 25 (vie) | **Don Anselmo**, "cliente insatisfecho de su hijo" | Escena emotiva; pista de la sastrería |
| **SC2** | 35 (lun) | **Chela**: "Mi paquete de chacharas se perdió, mi rey" | Ella lo reconoce después en la cita |
| **SC3** | 21 (lun) | **Financiera Zafiro**: oferta de aumento de límite | Tentación; decisión (escena completa en [[juego-citas/docs/historia/15-escenas-pendientes|15 §H1]]) |
| **SC4** | variable | **Soto** (cobrador) al celular de Carmelo, durante turno | Cobranza (ver 10 §9, 15) |
| **SC5** | ~38 | **Tía Lupe**: "quería saludar a mi sobrino" | Comedia; riesgo de mentira (BA5) |
| **SC6** | 32 (vie) | **Don Gustavo, viudo**: solo quiere platicar | Tragedia; Carmelo se queda a escuchar (TPL malo, ánimo +) |
| **SC7** | 61 (vie) | **El padre de Valeria**: reclama por un cargo (otro) | Cruzamiento con la cena de Lomas |
| **SC8** | ~70 | **Rosy**, que ha olvidado su contraseña de banco | Complicidad cariñosa |

### SC1 · Don Anselmo, cliente insatisfecho (Día 25, viernes)
La escena vigente, con sus opciones, está en [[juego-citas/docs/historia/15-escenas-pendientes|15 §E · SC1]] (el padre lo llama "Carmelo"; el único "hijo" es el gag de la opción B). Aquí solo queda el resumen: don Anselmo llama al piso "para hacer una queja" sobre un hijo que no le llama; (A) quedarse en la línea → ANIMO +5, REP −3; (B) colgar rápido → MENT +1, culpa persistente. Fecha cambiada a viernes: el call center solo trabaja de lunes a viernes.

### SC2 · Chela, la cliente (Día 35, lunes)
> Efecto en [[juego-citas/docs/historia/03-chica-castigo|03]]: si Carmelo la atiende con Empatía o Protocolo, al conocerse suma **CHELA_AFI +5** ("la voz de terciopelo"); con Ingenio no suma ni resta.
**CHELA:** ¡Ey, mi rey! Mi paquete de chacharas se perdió y yo ya llamé como cuatro veces.
**CARMELO:** Con gusto la ayudo, señora. ¿Me puede dar su número de guía?
**CHELA:** Pues yo qué sé de guías, yo sé de tacos. Tengo la caja en la cabeza: es del tamaño de un perro chico.
**CARMELO:** *(sonriendo sin querer)* Revisaré, señora. ¿Me puede dar su nombre?
**CHELA:** Consuelo, pero me dicen Chela. Y tú tienes voz de buen muchacho.
**NARRADOR:** (Más adelante, cuando Chela y Carmelo se conocen: **CHELA:** ¡Tú eres el de la voz de terciopelo! ¡Mi paquete llegó! Le dije a todo el mercado que me atendió un caballero.)

### SC6 · Don Gustavo, viudo (tragedia)
**DON GUSTAVO:** Disculpe, joven. No necesito nada. Solo que me contesten.
**CARMELO:** *(mira la cola de llamadas: 14 en espera)* …Estoy aquí, don Gustavo.
**DON GUSTAVO:** Mi esposa decía que el servicio al cliente es el último lugar donde alguien te escucha.
**NARRADOR:** Barrera mira la pantalla. TPL: 31 minutos. Sale de su oficina. Carmelo cuelga con un "que tenga una buena noche". Barrera pasa de largo, sin decir nada. *(Si BARRERA_CONF ≥ 50: le deja un café sobre el escritorio.)*

## 6. Reputación (REP) y despido
- REP 0–100 (inicio 50). Revisiones **Día 50 y Día 74**: REP < 20 = DESPEDIDO (< 15 con la defensa de Barrera). **ACTA_3** (ver 13) fuerza DESPEDIDO en la siguiente revisión **y la defensa de Barrera no la anula**; si ACTA_3 ocurre después de la del Día 74, es suspensión sin sueldo de 1 quincena.
- **Bono quincenal $300** si REP ≥ 60 en el corte.
- Mensajes de Barrera: "ignorar" REP −3.
- Si **DESPEDIDO**: abre la ruta de empleo temporal (04 D11): chambas en efectivo (≈ $350 c/u); sin aguinaldo; finiquito ≈ $2,000.

## 7. Cómo se conecta con romance, deuda y Serpiente
- **Cami** trabaja de noche: la cena de cambio de turno es su espacio; ella cubre al Dandy si AFI_CAMI ≥ 30.
- **Beto** es la campana; si BETO_CONF ≥ 60, tiene coartada gratis por semana.
- **Deuda:** cobranza en el piso (BA10); adelanto (BA6).
- **Serpiente:** cada tiempo muerto es una tentación (13).
- **Asalto:** Barrera no perdona un mal TPL (11 §12).

## 8. Variables (04 §1)
REP, BARRERA_CONF, ACTAS (0–3), EXTRA_FORZOSO (bloques pendientes), ADELANTO_USADO, DESPEDIDO, EMPLEO_TEMP.

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/historia/_indice|historia]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

