---
tipo: nota
proyecto: juego-citas
actualizado: 2026-11-30
descripcion: Diálogos en español chilango de las decisiones de los Actos 1 y 2 (DB1, D1 a D13): texto y reacción de cada opción, variantes condicionales y la pregunta de exclusividad. Borrador v0.5.
---
# 06 · Diálogos y variantes (Actos 1 y 2) · BORRADOR, NO APROBADO (v0.5)

> **Convenciones.**
> - **Tuteo** en los diálogos. **"Usted"** solo con jefes y mayores (Barrera, Nancy, don Reyes, doña Mari, don Anselmo, don Chucho) y en textos de tienda y publicidad. En llamadas del call center el agente trata de "usted" al cliente y el cliente puede tutearlo.
> - Cada decisión muestra **todas** sus opciones, cada una con su texto, su reacción y su etiqueta de resultado: **[OK]**, **[NEUTRO]**, **[FALLO]** o **[TRAMPA]** (opción plausible y bien intencionada, pero equivocada). **El juego baraja el orden en pantalla**; las letras de este documento son solo de referencia. Los efectos numéricos viven en [[juego-citas/docs/historia/04-arbol-decisiones|04]].
> - **Pistas previas:** cada decisión importante repite algo que el jugador pudo aprender antes (Lila odia el ruido, Rosy prueba con dinero, Cami no soporta la pose ni a los soplones). Se marcan *(pista)*.
> - **Carmelo** dice "con todo respeto" solo en su registro formal (jefes, clientes, mayores). Con las chicas se le escapa el "no manches".
> - Las escenas que no caben aquí están en [[juego-citas/docs/historia/15-escenas-pendientes|15]] (Soto, despido, asaltos, Barrera, Serpiente, romance, Beto) y [[juego-citas/docs/historia/16-dialogos-acto-3|16]] (D14 a D18).

## 1. Prólogo · el call center y el banco (Día 1, 9:03 a. m.)
*(Fusiona el prólogo anterior de esta ficha con la escena B1 de 09.)*
**NARRADOR:** Son las 9:03 en la colonia Nápoles. El saco de Carmelo costó lo que costó. El sueldo no lo alcanza, pero la planchada sí.
**BETO:** Güey, ¿otra vez zapatos nuevos? Ya van tres pares y sigues pidiendo prestado para el Metro.
**CARMELO:** Se llama inversión, Beto. Un hombre elegante abre puertas.
**BETO:** Una puerta abierta es lo que te va a quedar cuando te corran. A ver, ¿cuánto traes de efectivo?
**CARMELO:** Seiscientos pesos. Para imprevistos.
**BETO:** ¿Y en el banco?
**CARMELO:** Dos mil cuatrocientos. Para lo demás.
**BETO:** Mira, Melo. El efectivo se pierde de un golpe: en el Metro, en un taxi, en un descuido. El banco se va de a poquito, con comisiones y cargos. Ninguno es gratis, pero al banco no se lo lleva un carterista. Deposita, güey.
**CARMELO:** Yo prefiero lo que se ve.
**BETO:** Ese fue tu primer error. El segundo fue pedirme prestado para zapatos.
**BARRERA (por el pasillo):** ¡Los números, señores! ¡La meta no se alcanza sola!
**NARRADOR:** *(Tutorial: el cajero de Banco Ahuehuete; la regla "el EFECTIVO se pierde, el BANCO no"; y el aviso de que la primera renta se cobra el 5 de noviembre, Día 35: la de octubre ya está pagada.)*

## 2. Valeria al teléfono (D1, Día 1)
**VALERIA:** ¡Me cobraron dos veces! ¡Dos! ¿Sabes lo que cuesta una cena en Polanco?
- **(A) Empatía [OK]:** "Con todo respeto, es una situación horrible. Voy a resolverle esto ahorita mismo y se lo regreso hoy."
  **VALERIA:** …Gracias. Qué bueno que alguien por fin habló como persona.
- **(B) Protocolo [NEUTRO]:** "El tiempo de reembolso es de 5 a 7 días hábiles."
  **VALERIA:** ¿Eres un robot o te lo programaron así de mal?
- **(C) Ingenio, en su forma coqueta [FALLO]:** "Con esa voz tan firme, creo que usted debería dirigir esta empresa."
  **VALERIA:** ¿Perdón? ¿Me estás ligando por el servicio al cliente?
  **NARRADOR:** Barrera pasa detrás de Carmelo. No dice nada. Su bolígrafo sí.

### 2b. Valeria en la cafetería de Polanco (D3 de Valeria, Día 8; opciones según D1)
- **(Si D1 = A)** **VALERIA:** Esa voz… tú eres el de la llamada. El que habló como persona.
  - "Con gusto. Y hoy no te cobro nada." [OK] → AFI +4 *(sonríe, la primera vez)*
  - "Solo hice mi trabajo." [NEUTRO] → AFI +1 *(ella: "Qué modesto. Y qué falso.")*
- **(Si D1 = B)** **VALERIA:** Tú eres el robot. ¿Sabes que mi reembolso tardó siete días? Siete.
  - "Tienes razón. Esa llamada la hice mal y me quedé con eso." [OK] → AFI +4
  - "Es el protocolo." [FALLO leve] → AFI 0
- **(Si D1 = C)** **VALERIA:** El coqueto del servicio al cliente. A ver cuánto te dura la gracia.
  - "Hoy vengo en plan serio y profesional." [OK] → AFI +4
  - "Es que de verdad tienes una voz firme." [FALLO] → AFI −3 (piso 0)

## 3. Primeros encuentros (D3, Días 3–14)
> Tres respuestas por encuentro. Las de Valeria están en §2b.

### 3.1 Lila en Coyoacán
**LILA (bajito):** …¿Vas a comprar o a mirar? Es que si miras mucho se gasta el sticker.
**CARMELO:** Estoy decidiendo cuál me define mejor.
**LILA:** Ese. El del gato con corbata. Es de alguien que siempre llega tarde.
**CARMELO:** Eso fue una agresión pasiva.
**LILA:** Fue una observación. Son cuarenta pesos, y te los tienes que ganar. *(Se tapa un oído: pasa un mariachi con bocina.)* El ruido me cansa. *(pista)*
- **(A) [OK]** Compra el sticker en silencio y pregunta: "¿Lo dibujaste tú?" → **LILA:** …Sí. Casi nadie pregunta eso. *(AFI +4)*
- **(B) [NEUTRO]** "¿Me lo dejas en treinta?" → **LILA:** Cuarenta. El gato ya trabajó mucho. *(AFI +1)*
- **(C) [FALLO leve]** Saca el celular para tomarle una foto al puesto, sin preguntar. → **LILA:** No me tomes fotos sin preguntar. *(se protege con el cárdigan)* *(AFI −4)*

### 3.2 Dalia en la Roma
**DALIA:** Pareces un cuadro viejo que sacó el celular. ¿Te puedo dibujar un bigote con plumón?
**CARMELO:** Mi bigote es parte de mi dignidad.
**DALIA:** Tu dignidad es lo que más me gustó. Ándale, me caes bien. ¿Qué haces cuando no te vistes así?
- **(A) [OK]** "Trabajo en un call center. Ahí soy otro." → **DALIA:** ¡Qué honesto! Eso sí me gusta. *(AFI +5; deja la puerta abierta al OK de la expo)*
- **(B) [NEUTRO, MENT +1]** "Soy consultor." → **DALIA:** Ajá. Un consultor con tenis rotos en su casa, me imagino. *(AFI +1)*
- **(C) [FALLO leve]** "Prefiero no hablar de trabajo en la calle." → **DALIA:** Ay, qué misterio de catálogo. *(AFI −1; ella lo anota)*

### 3.3 Rosy en Garibaldi
**ROSY:** ¡Oye, galán! Te falló el tono desde el primer verso.
**CARMELO:** Soy más de rasgar la guitarra.
**ROSY:** Si hubieras rasgado la guitarra, te habría creído. Ven, te enseño a respirar. ¡Mariachi, uno en do mayor, que viene un valiente!
**NARRADOR:** El mariachi tocó tan fuerte que Carmelo no oyó si lo habían insultado o felicitado.
- **(A) [OK]** "No sé cantar. Enséñame." → **ROSY:** *(riendo)* Eso se arregla. Lo que no se arregla es la actitud, y esa ya la traes. *(AFI +4)*
- **(B) [NEUTRO]** Se hace el interesante y canta otra, peor. → **ROSY:** Ay, mi vida. Qué valor. *(AFI +1)*
- **(C) [FALLO leve]** "Yo invito la ronda al mariachi." → **ROSY:** ¿Me quieres comprar o qué? Aquí el cariño se gana cantando. *(pista del eje dinero)* *(AFI −3)*

### 3.4 Cami en la cena de cambio de turno (6 a 7 p. m.)
**NARRADOR:** Ella entra a las seis, él sale a las siete. En esa hora, la cocineta del call center es el único restaurante de la colonia Nápoles. *(Barrera lo tolera: "el descanso de quince minutos es un derecho, no una invitación a la tertulia".)*
**CAMI:** ¿Qué onda con ese pañuelo en el bolsillo? ¿Pa' qué, pa' limpiar tus lágrimas?
- **(A) [OK]** "Pa' limpiar las tuyas, si lloraras." → **CAMI:** Uy. Ya me cayó el veinte: eres de los que me van a caer bien aunque no quiera. *(AFI +4)*
- **(B) [NEUTRO]** "Es parte de mi imagen profesional." → **CAMI:** Ajá. Imagen. *(AFI +1)*
- **(C) [FALLO leve]** "Este saco vale más que tu quincena." → **CAMI:** Ah, ok. Ya te vi. *(se pone el audífono; AFI −4; pista: no soporta la pose)*
**BARRERA (a lo lejos):** ¡Rojas! ¡Esa llamada se está alargando!
**CAMI (bajito):** Dile que me estoy preparando para el Oscar.

## 4. El traje (D2, Día 2)
**NARRADOR:** Almacenes Don Baltazar, calle de Madero. Un traje azul marino en un maniquí que parece más seguro que Carmelo.
- **(A) Traje a crédito [ESTILO +25, DEUDA +$6,000]**
  **VENDEDOR:** Se lo lleva hoy y lo paga en seis quincenas. Como se pagan las cosas bonitas: sin sentir.
  **CARMELO:** Con todo respeto, ¿cuánto es "sin sentir"?
  **VENDEDOR:** Ochocientos por quincena.
  **NARRADOR:** El traje le queda perfecto. La firma, un poco menos.
  **BETO (en la comida):** ¿Lo compraste a crédito? Ese traje ya es de Don Baltazar; tú nomás lo cuidas.
- **(B) Arreglar el saco viejo con su papá [ESTILO +10, −$200]**
  **DON ANSELMO:** Carmelo. El saco está bien. Eres tú el que no se lo cree.
  **CARMELO:** ¿Me lo arreglas, papá?
  **DON ANSELMO:** *(cuenta monedas sobre el mostrador, las vuelve a contar, tose)* Doscientos. No… ciento cincuenta. Qué importa. Siéntate.
  **CARMELO:** Cóbrame como a cliente, papá.
  **DON ANSELMO:** Los clientes no se sientan en el piso a ver coser. *(pista; sin cambio de PAPA_AYUDA)*
- **(C) Quedarse igual [sin cambios]**
  **BETO:** El saco está cansado.
  **CARMELO:** Está curtido.
  **BETO:** Está jubilado, güey. Pero te queda la actitud.

## 5. La apuesta de Beto y la doble agenda (D4, Día 12 ★)
**BETO (viernes, en la comida):** Doscientos pesos a que no aguantas dos citas en un solo día.
**CARMELO:** Es una falta de respeto a mi capacidad de logística.
**BETO:** Entonces apostamos. Si ganas, te perdono doscientos. Si pierdes, me debes doscientos más.
**NARRADOR:** El sábado, en el celular: **{chica 1}**: "¿Vienes a las 2?" **{chica 2}**: "Yo te guardo la tarde, a las 5". Los dos lugares están a cuarenta minutos de Metro.
- **(A) Elegir una y avisar a la otra [MENT 0; la otra AFI −5]**
  **CARMELO (mensaje):** Hoy no puedo, pero quiero verte. ¿El jueves?
  - **LILA:** "ok. gracias por decirme." *(pausa de tres minutos)* "no pasa nada. a veces pasa."
  - **DALIA:** "Ahhh, ¿me cancelas por otra? Qué honesto. Sigue sin gustarme."
  - **ROSY:** "Está bien. Pero el jueves me debes una canción."
  - **VALERIA:** "Anotado. Mi agenda se acomoda sola."
  - **CAMI:** "Neta, gracias por avisar. Hay gente que ni eso."
- **(B) Ir a ambas corriendo en Metro [MENT +1, ENERGIA −30]**
  **NARRADOR:** Chapultepec, Balderas, transbordo. Un hombre de traje corre por el andén. La Regla 1 del Dandy se rompe con estruendo.
  - *Si ENERGIA ≥ 60 al empezar:* **CHICA 1:** "¡Llegaste! ¿Por qué estás sudando?" **CARMELO:** "Es el clima." *(ambas AFI +4; **gana la apuesta**: su deuda con Beto baja $200)*
  - *Si ENERGIA < 60:* **CHICA 2 (mirando el reloj):** "Llegas una hora tarde y con la camisa por fuera. Qué elegancia." *(ambas AFI −6; **pierde la apuesta**: su deuda con Beto sube $200)*
- **(C) Cancelar ambas y hacer horas extra [+$700 (2 bloques), REP +6, ambas AFI −3]**
  **BARRERA:** Montes de Oca, un sábado. Qué compromiso con la empresa.
  **CARMELO:** *(para sí)* Qué compromiso con la renta.
  **BETO (por mensaje):** "No contó como cita, pero tampoco como derrota. Empate. Te debo un taco."

## 6. DB1 · Los $500 de Beto (Día 13, domingo, Granjas México)
> La escena de la comida está en [[juego-citas/docs/historia/09-beto|09 · B4]]. Aquí van las cinco respuestas de Carmelo. La deuda es **BETO_DEUDA**: $300 si ganó la apuesta, $500 sin apuesta, $700 si la perdió. **Todas las opciones pagan lo que se debe**, no una cifra fija.
- **(A) Pagar todo ahora [BETO_DEUDA = 0, BETO_CONF +20, ANIMO +5]**
  **CARMELO:** Aquí está lo que te debo, Beto. Completo. Y gracias. *(si solo lo tiene en el banco: "Voy al cajero y regreso." **BETO:** "Con calma, el cajero no se va a ir.")*
  **BETO:** *(sin agarrar el dinero)* Con eso me ahorras una pena, no una cuenta.
  **DON REYES (desde la sala):** ¡Mira nomás! ¡Un hombre que paga!
  **DOÑA MARI:** *(al fondo, bajito)* Que Dios te lo multiplique, mijo.
  **NARRADOR:** El sobre del refri se queda con la letra de Beto y un hueco al lado. Esa semana, don Reyes tendrá sus tiras reactivas completas.
- **(B) Pagar la mitad y prometer el resto para el lunes, cuando caiga la quincena [BETO_CONF +10]**
  **CARMELO:** Te doy la mitad ahorita y el resto el lunes, cuando caiga la quincena, a las tres.
  **BETO:** Con eso me basta, Melo. Pero no se te olvide, que el sobre sí se acuerda.
  - *Si cumple el Día 14 (+10 más):* **BETO:** Lunes, tres de la tarde, como dijiste. Eso se llama palabra.
  - *Si no cumple (−15):* **BETO:** Ya sé que se te pasó. No te lo cobro. Te lo anoto. *(y la nota pesa más que un cobro)*
- **(C) Hacerse el desentendido [BETO_CONF −15, MENT +1]**
  **CARMELO:** Ahorita lo resuelvo, Beto, no te preocupes.
  **BETO:** *(sin mirarlo, acomodando el imán de la Virgen)* Sí, claro. Ahorita.
  **NARRADOR:** Beto no insiste. Es peor. Doña Mari sirve más arroz, que es la forma de decir "tranquilo" y "ya sabemos".
- **(D) Pagar con trabajo: llevar a don Reyes al especialista el Día 45 [BETO_CONF +10 al ofrecerlo, +15 si cumple, −25 si falla]**
  **CARMELO:** Déjame llevar a tu papá al doctor. El día de la cita. Yo cargo la carpeta y lo que haga falta.
  **DOÑA MARI:** Mijo, no es necesario…
  **DON REYES:** ¡Ah, qué muchacho! ¿Sabes manejar? Yo manejé treinta años.
  **CARMELO:** Voy en Metro, señor.
  **DON REYES:** Pues ya saliste peor que yo.
  **BETO:** Está bien. Pero no digas que no te advertí que mi papá habla todo el camino.
  *(Consume 2 bloques libres el Día 45; la deuda se cancela ese día si va. Ver B8 en 09.)*
- **(E) Ofrecer el reloj dorado "en garantía" [sin cambio de deuda; ANIMO −3; vuelve al menú]**
  **CARMELO:** *(quitándose el reloj)* Te lo dejo de garantía. Es una pieza fina.
  **BETO:** Güey, es de tianguis. Se lo compraste a un señor que vende pilas.
  **DON REYES:** ¡Ese reloj lo vi en el Chopo por ochenta pesos!
  **CARMELO:** …Es una inversión.
  **BETO:** *(riendo, bajito)* Quédate con tu pose, Melo. Pero elige otra, que el sobre no se llena solo.
  *(Sin penalización de BETO_CONF: la comedia lo salva. Si después del Día 20 le paga con un préstamo de Yamero: **BETO:** "No me pagues con deuda; págame con respeto." BETO_CONF −5.)*

## 7. Regalo impulsivo (D5, Día 18, cumpleaños de Lila)
**NARRADOR:** El celular de Carmelo avisa: "Hoy cumple Lila". Una tienda en Coyoacán, una vitrina con un ramo de rosas, una librería con un libro ilustrado. La cartera, flaca.
- **(A) Regalo caro (≈ $800) [AFI = valor 08 × 3; DINERO −$800]**
  - *Si Lila:* **LILA:** Es… muy bonito. Y muy caro. ¿Cuánto debes por esto? *(el valor de 08 decide: un libro ilustrado caro suma; una joya resta)*
  - *Si es otra chica:* **ROSY:** ¡Uy, mi vida! *(cuida el lazo y mide el costo)*; **DALIA:** "¿Cuántos pagos es eso?"; **VALERIA:** "Mm. Bien elegido."; **CAMI:** "Neta, no. Págate algo tú."
- **(B) Detalle barato y personal (≈ $150) [AFI = valor 08 × 3 si acierta; +3 por la atención]**
  **CARMELO:** *(entregando una libreta con una suculenta)* No sabía qué darte, pero me acordé de que dibujas con plumín.
  **LILA:** *(pasa el dedo por la hoja)* Te acordaste. *(se quedan callados un rato largo)*
- **(C) No darle nada [sin cambios; GHOST no sube]**
  **NARRADOR:** A las 11:58 p. m. llega un sticker con un pastel diminuto y la leyenda "feliz cumple a mí". No hay reclamo. Hay una carita triste que parpadea.
  **BETO (al día siguiente):** ¿Se te olvidó? Qué pesado, Melo. Un regalo no se compra, se piensa.

## 8. Horas extra o cita (D6, Día 22)
**BARRERA:** Volumen alto de llamadas por cobros navideños. Se necesitan voluntarios hasta las once.
- **(A) Horas extra [+$700 (2 bloques de $350), REP +8, ENERGIA −25, la chica programada AFI −3]**
  **CARMELO:** Cuente conmigo, licenciado.
  **BARRERA:** Ese es el espíritu del equipo. *(Nancy anota algo que no es un elogio.)*
  **CAMI (a las 10:40 p. m., con dos cafés):** Pensé que ya te habías escapado. *(si Cami es activa: AFI +2)*
  **NARRADOR:** El mensaje de la chica programada: "ok. otra vez será." *(sin emoji)*
- **(B) Cita [AFI +6, ENERGIA −10]**
  **CARMELO:** Licenciado, ¿puedo salir a las 17:30?
  **BARRERA:** ¿Qué situación? *(la respuesta de Barrera, según lo que diga, está en 15 §E · BA5)*
- **(C) Fingir enfermedad [MENT +1; si Barrera se entera, REP −10]**
  **CARMELO (al teléfono, con voz de tos):** Licenciado, no me siento bien.
  **BARRERA:** Qué casualidad. Mi exesposa decía lo mismo cuando quería ver a su mamá. Descanse.
  *(Si lo ven en una cita: **BARRERA (lunes):** "Montes de Oca, ¿mejoró de la fiebre? Lo vi en una foto con una sonrisa muy saludable." REP −10.)*

## 9. La llamada de don Anselmo (D7, Día 30 ★)
**NARRADOR:** Miércoles 31 de octubre, 8:15 p. m. El Dandy sale del piso. El celular vibra: "Papá".
**DON ANSELMO:** Carmelo. Ando bien. Nomás quería oírte la voz.
**CARMELO:** ¿Todo bien con el local, papá?
**DON ANSELMO:** Pues… el dueño dijo que si no pago el lunes, se lo da a una tienda de maletas. Pero tú no te preocupes, tú sigue con tus cosas elegantes.
- **(A) "Te mando lo que tengo, papá." [OK; PAPA_AYUDA +2 si manda ≥ $3,000, +1 si menos]**
  **CARMELO:** Te mando lo que tengo, papá. Hoy mismo.
  **DON ANSELMO:** Carmelo… no te pedí nada.
  **CARMELO:** No me lo pediste. Por eso.
  **DON ANSELMO:** *(largo silencio; tose)* Tu mamá habría dicho que no te dejaras. Yo no sé decirlo. Gracias.
  - *Si DINERO < $3,000, sub-pregunta:* **NARRADOR:** Falta dinero. En el Centro hay un hombre que presta, sin papeles, con un apretón de manos. ¿Completar con un préstamo de Don Chucho? → **Sí:** DEUDA +$4,500, PAPA_AYUDA +2 (escena en §9b). **No:** manda lo que tiene (PAPA_AYUDA +1). **DON ANSELMO:** "Es bastante, Carmelo. Es bastante."
- **(B) "Te mando mil ahorita." [NEUTRO; PAPA_AYUDA +1]**
  **CARMELO:** Te mando mil ahorita, papá.
  **DON ANSELMO:** Es mucho, Carmelo. Con eso pago la luz y el teléfono. *(tose)* Gracias.
  **NARRADOR:** El Dandy cuelga y se queda mirando un cajero. Mil pesos no pagan una tienda de maletas, pero sí compran una semana más.
- **(C) "Estoy en el trabajo, luego platicamos." [FALLO; MENT +1; PAPA_AYUDA 0]**
  **DON ANSELMO:** Claro. Anda, trabaja. Un trabajo no se deja.
  **NARRADOR:** Colgó. El saco, perfecto. La conciencia, arrugada. *(El domingo siguiente la llamada de papá queda en perdida; la culpa persiste.)*
- **(D) Fallback, solo si DINERO < $1,000: "Voy para allá, papá. Con las manos, si no hay dinero." [PAPA_AYUDA +1; 2 bloques]**
  **DON ANSELMO:** ¿Con las manos? Si tú nunca quisiste agarrar una aguja.
  **CARMELO:** Pues hoy me enseñas.
  **NARRADOR:** Esa noche, en la sastrería de República de Uruguay, el Dandy se sienta en el piso a deshilar. La Regla 7 cae sin ruido.

### 9b. Don Chucho (si aceptó el préstamo)
**DON CHUCHO (café de chinos en el Centro, sin prisa):** Joven Montes. Hijo de don Anselmo, ¿verdad? Le cosió el traje a mi compadre. Cómo no.
**CARMELO:** *(la Regla 5, "nunca pidas prestado", se le cae del bolsillo)* Necesito tres mil.
**DON CHUCHO:** Tres mil le entrego hoy. Cuatro mil quinientos me devuelve, en cuotas de setecientos cincuenta por quincena. Sin papeles. Con un apretón y una sonrisa.
**CARMELO:** Con todo respeto, ¿y si no puedo pagar?
**DON CHUCHO:** Entonces voy a visitar a su papá. Con cariño. Para ver cómo va el negocio.
**NARRADOR:** El apretón de manos dura cuatro segundos. Parece que dura cuatro años.

## 10. Día de Muertos (D8, Días 31–32 ★)
**NARRADOR:** 1 de noviembre. Cempasúchil en cada esquina de la ciudad. El celular de Carmelo suena a la vez que el recuerdo de su mamá.
- **(A) Ofrenda y Zócalo con una chica (no Lila) [AFI +8 con ella; las otras −2]**
  **ROSY (ejemplo):** ¿Le ponemos a tu mamá un mariachi? *(canta bajito)* "Te vas, ángel mío…" *(es la primera vez que Carmelo le muestra una foto)*
  *(Con otra chica la estructura es la misma: **DALIA** se ríe de las calaveras de azúcar con tatuajes; **VALERIA** compra pan de muerto con guantes; **CAMI** llega con su mamá y un tamal.)*
- **(B) Mixquic con Dalia [AFI +10]**
  **DALIA:** ¿Ves esa señora que le habla a la tumba? Así quiero que me hablen cuando me muera. Con chisme.
  **CARMELO:** ¿Y a tu mamá?
  **DALIA:** *(pausa)* Le dejé un taco en la tumba. De suadero. Lo odiaba, pero se lo comía en secreto.
  **CARMELO:** *(no dice nada; le sostiene el abrigo)* *(El duelo de Dalia se vuelve humor negro; el de Carmelo, silencio.)*
- **(C) Ofrenda íntima en Coyoacán con Lila [AFI +8]**
  **LILA (casi sin voz):** No me gustan las multitudes. Pero una vela sí.
  **CARMELO:** Pon la de tu papá junto a la mía.
  **LILA:** ¿La de mi papá? Se fue… pero sigue vivo. *(sonríe sin ganas)* A veces creo que ese es peor.
  **NARRADOR:** Dos veladoras. Una cruz de cempasúchil. Un gato pasa y decide no meterse.
- **(D) Visitar a papá en la sastrería [todas −3; PAPA_AYUDA +1]**
  **DON ANSELMO:** Pensé que no venías. Hay pan de muerto con café. Pasa, siéntate.
  **CARMELO:** Papá… ¿quieres que vaya contigo al panteón?
  **DON ANSELMO:** Vamos mañana. Hoy ayúdame a poner la foto de tu mamá en la mesa de corte.
  **NARRADOR:** El Dandy sostiene el marco de plata. Detrás de la foto hay un botón. Don Anselmo no dice cuál es.
- **(E) Quedarse en casa [ENERGIA +20; ninguna sube]**
  **NARRADOR:** El Dandy se queda en la azotea con el pan de muerto que le dejó doña Chabela en la cocineta. Beto manda un meme: una calavera con corbata de moño. Carmelo no se ríe. Después, sí.

## 11. La pregunta de exclusividad (ETAPA 3: primer beso)
> Al llegar a ETAPA 3, la chica hace **una pregunta con su voz**. La respuesta fija **EXCL_x**. **[VERDAD]** (hay alguien más y lo dice): AFI −6 ahora; en D13 no suma extra. **[EVASIVA]**: AFI 0 ahora; en D13 −3 extra. **[MENTIRA]**: MENT +1, AFI +2 ahora; en D13 −8 extra, y es **la frase que ella repite en el grupo del Final S**. Si no hay nadie más (una sola chica en ETAPA ≥ 2), "no hay nadie" es verdad y no cuenta como mentira.
- **Lila (bajito, mirando sus manos):** ¿Hay alguien más? Es que si hay… prefiero saberlo antes de encariñarme.
  - [VERDAD] "Sí, hay otra persona. Y no sé qué hacer." → **LILA:** …Gracias por decírmelo. Es feo, pero lo prefiero a lo otro.
  - [EVASIVA] "Tú eres especial para mí." → **LILA:** Eso no era la pregunta.
  - [MENTIRA] "No hay nadie. Te escribo todos los días, lo prometo." → MENT +1. *(La promesa de escribir todos los días queda registrada.)*
- **Dalia:** Oye, lo tengo que preguntar: ¿hay otra? Digo, yo no soy celosa. Soy… ágil.
  - [VERDAD] "Sí. Y te lo digo antes de que lo adivines." → **DALIA:** Qué cabrón. Y qué bien que lo digas.
  - [EVASIVA] "Hoy solo quiero estar contigo." → **DALIA:** Ah, eso es un "sí" con corbata.
  - [MENTIRA] "No, qué va." → MENT +1. **DALIA:** *(sonríe, no le cree del todo)* Ok.
- **Rosy (con los labios aún pintados, mirándolo fijo):** Yo no comparto, galán. ¿Hay alguien más?
  - [VERDAD] "Hay otra persona." → **ROSY:** Qué valor. Y yo que te dije que respiraras bien. *(no se va)*
  - [EVASIVA] "Para mí cuentas tú, Rosy." → **ROSY:** Para ti cuento yo… o cuento a ti. Responde.
  - [MENTIRA] "Nadie." → MENT +1. **ROSY:** Eso quería oír. *(sin sonreír)*
- **Valeria (con una copa de agua, impecable):** No me interesa ser una opción. ¿Estás viendo a alguien más?
  - [VERDAD] "Sí. Y no es una opción, es una confusión mía." → **VALERIA:** *(pausa de tres segundos)* Qué elegante la forma de admitirlo.
  - [EVASIVA] "Esa pregunta es muy directa." → **VALERIA:** Y la respuesta, muy vaga.
  - [MENTIRA] "No. Solo tú." → MENT +1. **VALERIA:** Perfecto. Por tu bien, espero que sea cierto.
- **Cami (comiendo un taco de canasta, sin mirarlo):** No me mientas. ¿Hay alguien más?
  - [VERDAD] "Hay otra. Y no sé cómo decírtelo." → **CAMI:** Ya lo olía, güey. Pero gracias por decirlo.
  - [EVASIVA] "Con nadie como contigo." → **CAMI:** Eso es una evasiva con moño.
  - [MENTIRA] "No hay nadie." → MENT +1. **CAMI:** Ok. *(mastica)* Ok.

## 12. Eventos clave (D9, Días 40–50 ★)

### 12.1 Lila en la trajinera (Día 40, Xochimilco)
**NARRADOR:** Las trajineras chocan, los mariachis se atraviesan, hay michelada. Lila se agarra el barandal.
**LILA (casi susurrando):** Me falta el aire. Hay mucha gente. *(Ya dijo que el ruido la cansa: pista.)*
- **(A) [OK]** "Vámonos a la orilla. Yo te acompaño. Respira conmigo, cuenta cuatro." → AFI +15.
  **LILA:** Tú… no hablas. Solo estás. *(se apoya en su hombro; la ciudad se hace chiquita)*
- **(B) [NEUTRO]** "¡Música para animarnos!" → AFI +3.
  **LILA:** *(se tapa los oídos)* Por favor, no. *(sonríe por cortesía; no se queda mucho)*
- **(C) [FALLO]** "¡Saluda a esas personas, nos están grabando!" → AFI −15.
  **LILA:** …¿Me estás usando de fondo? *(se suelta del barandal y mira el agua; ya no te mira)*
- **(D) [TRAMPA]** Le paga al lanchero para que los saque "por un atajo" a toda velocidad. → AFI +3, DINERO −$300 (en efectivo).
  **LILA:** *(sujetándose, mareada)* Me sacaste de la gente… con más ruido. Gracias, de verdad. Pero la próxima pregúntame.
  **NARRADOR:** Buena intención, mal método. Resolvió el problema que él vio, no el que ella sentía.

### 12.2 Dalia en la expo (Día 42)
**DALIA:** Mira mi peluche. Mi mamá y yo lo dibujamos. Está sonriendo porque yo ya no puedo.
**CARMELO:** Dalia, tengo que decirte algo.
- **(A) [OK]** *(si ya lo dijo en D3-A, o lo confiesa ahora antes de que ella lo descubra)* "No soy consultor. Soy agente de call center."
  **DALIA:** Ya lo sospechaba, tienes cara de audífonos. Pero qué bueno que me lo dices tú. Eso sí me gusta. → AFI +15
- **(B) [NEUTRO]** "Soy consultor. De los que contestan llamadas." → MENT +1, AFI +3
  **DALIA:** Ajá. Un consultor de tenis rotos, me imagino.
- **(C) [FALLO]** "Dirijo un equipo de atención de una empresa grande." → MENT +2
  - *Si MENT ≥ 3 tras sumar:* **DALIA:** Mira, tu gafete se te asoma del bolsillo. Dice "Agente". → AFI −20
  - *Si MENT < 3:* **DALIA:** Qué impresionante. *(Sonríe sin creerle del todo.)* → AFI −5; la mentira queda como "mina" para D13.

### 12.3 Rosy en el estudio (Día 44, su cumpleaños)
**ROSY:** Necesito tres mil para el estudio. No es un préstamo; es una apuesta. *(Rosy prueba con dinero: pista de D3.)*
- **(A) [OK, vía rápida]** Préstamo abierto: "Toma. Si te va mal, pagamos los tacos con tu primer disco." → AFI +12, DINERO −$3,000, EV = OK.
  **ROSY:** *(cuenta los billetes dos veces y los guarda sin contar la tercera)* Eres un tonto adorable. *(Da EV = OK, pero **no** cumple la llave de intimidad de 14.)*
- **(B) [OK, vía presente]** "No tengo tres mil, pero te ayudo con lo que sí tengo: tiempo, contactos y mi voz mala de coros. Vamos al estudio juntos." → si AFI_ROSY ≥ 40: AFI +10, EV = OK. Si no: AFI +5, EV = NEUTRO.
  **ROSY (si AFI ≥ 40):** Eso no me lo había ofrecido nadie. Ni cuando yo tenía dinero.
- **(C) [FALLO]** Excusa falsa: "Me quedé sin efectivo, amiga." → MENT +1, AFI −10.
  **ROSY:** Con ese reloj tan dorado, ¿sin efectivo?
- **(D) [TRAMPA]** Le transfiere $3,000 al ingeniero del estudio **sin avisarle**, "para sorprenderla". → DINERO −$3,000, AFI −5, EV = NEUTRO.
  **ROSY (al enterarse):** ¿Pagaste mi estudio… sin preguntarme? *(pausa)* Yo no soy un favor, Carmelo. Soy una persona que se gana lo suyo.
  **NARRADOR:** Quiso ayudarla sin ensuciarse las manos. Ella entendió que la compró.

### 12.4 Valeria en Lomas (Día 48)
**PADRE DE VALERIA:** ¿Y a qué se dedica usted, joven?
**VALERIA (bajo la mesa, apretándole la rodilla):** Inversionista, papá.
*(Variante según D1 y el Día 8: si D1 = A, además le murmura "Usa tu voz, no tu saco". Si D1 = B o C y el Día 8 salió mal, lo mira con duda y no le aprieta la rodilla.)*
- **(A) [OK]** Verdad: "Atiendo quejas, señor. Y me gusta resolverlas."
  **PADRE:** …Al menos es honesto. A mí me tocaba rechazar quejas. → AFI +15; ella lo respeta.
- **(B) [NEUTRO / FALLO si lo descubren]** Llegó con un traje rentado ($1,200): "Soy asesor financiero." → MENT +2, AFI +3.
  **PADRE:** Qué bien. ¿De qué firma?
  **CARMELO:** …De una discreta.
- **(C) [FALLO]** "Tengo un fondo con tres ceros." → MENT +2.
  **PADRE:** ¿Tres ceros? *(deja el tenedor)* ¿De qué fondo, joven? Yo estuve treinta años en fondos y nunca vi uno que se le oyera tan nervioso.
  **CARMELO:** Es… uno discreto.
  **VALERIA (bajo la mesa, sin apretarle la rodilla):** *(en voz muy baja)* Te pedí inversionista, no ilusionista. *(Diferencia con B: aquí no hay traje rentado que lo sostenga, y el padre sí pregunta; por eso C se descubre más fácil y cuesta más: −20 si lo descubren, frente a −10 de B.)*
- **Regla de descubrimiento (única, alineada con 04):** si eligió B o C y **MENT ≥ 3 tras sumar**, lo descubren.
  **NARRADOR:** El mesero escuchó. El mesero tiene un primo en el call center. *(B descubierto: AFI −10; C descubierto: AFI −20. Si MENT < 3: B +3; C −5.)*
  **VALERIA (si descubierto, en el pasillo):** Me enseñaste a mentir mejor que a hacerte creer, Carmelo. *(sale sin su abrigo)*

### 12.5 Cami y los despidos (Día 50)
**BARRERA:** Quien me diga quiénes son los de bajo desempeño, recibe mil quinientos pesos y mi gratitud.
**CAMI (en el pasillo, sin verlo):** …Ojalá no me toque a mí. Mi mamá todavía no sabe que estoy en riesgo.
*(Si hay mora o el termómetro está en Naranja o Rojo:)* **CARMELO (para sí):** Mil quinientos. La cuota de Yamero, o la visita de Soto. *(La tentación es real.)*
- **(A) [OK]** "Si tengo que elegir, prefiero perder el bono que perderte a ti." → AFI +15, REP −10.
  **CAMI:** *(en voz muy baja, mirándolo por primera vez)* Eso fue lo menos peor que has dicho… y lo mejor.
- **(B) [NEUTRO]** "Mejor no digo nada." → AFI 0.
  **CAMI:** Ajá. *(se pone el audífono)* Qué cómodo.
- **(C) [FALLO]** "Cami Rojas es la de más tiempo en baño." → AFI −25, REP +10, bono $1,500.
  **CAMI:** *(a nadie en particular)* Qué bueno que no lloré. *(pausa)* Ya te vi, soplón.

## 13. D10 · Chequeo de riesgo: mensajes cruzados (Día 54)
> Si RIESGO_DESCUBRIR = sí (MENT ≥ 3 y ≥ 3 chicas con AFI ≥ 40, **o** ≥ 2 chicas en etapa íntima), el celular se descompone en comedia nerviosa:
**LILA (mensaje):** "oye, ¿quién es 'Valeria' en tu lista? me salió una notificación rara."
**CARMELO (escribe):** "Es una clienta."
**NARRADOR:** Escribió "clienta" en el chat de Rosy: "mi reina, es una clienta."
**ROSY:** ¿Quién es clienta? ¿Me estás llamando clienta?
**CAMI (nota adhesiva en su monitor):** "Güey, te mandaste el mensaje a otra. Otra vez."

## 14. Confesar (D12, Día 55 ★, solo si RIESGO_DESCUBRIR = sí)
- **(A) Confesar a una chica (la de AFI más alta) → CONFESADA_x = sí, AFI +10; las otras −5**
  - **LILA (café de olla, Coyoacán):** Gracias por no dejar que lo descubriera en una pantalla. *(no llora; deja la mano sobre la tuya)*
  - **DALIA:** Ya me imaginaba. Tienes cara de culpa con tinta. *(se ríe; luego no)* Pero me alegra que me lo digas antes de que sea chisme.
  - **ROSY:** No eres el primero que me falla, pero sí el primero que me lo dice de frente. *(canta bajito una estrofa seca)*
  - **VALERIA:** Aprecio la honestidad. Que sea a tiempo, no tanto. *(le pasa una tarjeta con una línea: "No vuelva a hacerlo")*
  - **CAMI:** No te voy a decir que está bien. Pero gracias por no mentirme. *(empuja su taza hacia él: tregua)*
- **(B) Confesar a todas → AFI de todas −10, RIESGO = no, MENT = min(MENT, 1), CONFESO = sí**
  **NARRADOR:** Café, una banca de la Alameda, cinco mensajes de voz, uno por cada chica. Es el día más largo de la vida de Carmelo.
  **CARMELO (nota de voz):** Les voy a decir algo que no es fácil. He estado viendo a más de una persona. Lo lamento. No lo hice por maldad; lo hice por miedo.
  **BETO (después):** Una confesión mal hecha es peor que no hacerla. Pero esta salió bien. Qué raro.
- **(C) Negarlo todo → MENT +1, RIESGO se mantiene**
  **CARMELO (para sí):** Sé que lo que sigue es peor. Pero hoy no.
  **BETO:** Lo que no se dice se acumula, como el recibo de la luz.

## 15. Capturas de pantalla: la crisis (D13, Día 60 ★, Alameda Central)
**NARRADOR:** Cinco celulares sobre una banca. Una paloma pasa y decide no meterse. *(Solo aparecen las ACTIVAS. Penalización inicial: −20; **−30 si hubo intimidad con x**; CONFESADA_x: −5 (**−10** con intimidad). Más el extra de EXCL_x de §11.)*
- **(A) Pedir perdón [DISCULPA_GENERAL = sí, AFI +8, ENERGIA −20]**
  **CARMELO:** No tengo defensa. Tengo vergüenza, y eso sí lo tengo completo.
  **CAMI:** Eso fue lo menos peor que has dicho en dos meses.
- **(B) Defenderse [MENT +1, AFI −5 más]**
  **CARMELO:** Puedo explicarlo.
  **TODAS:** ¡No!
- **(C) Huir [GHOST +2, AFI −5 más]**
  **NARRADOR:** *(se esconde detrás de un puesto de globos)*
  **DALIA:** ¡Carmelo! ¡Te vemos los zapatos bicolor!

## 16. El grupo de las chicas (Final Secreto) · variantes por estado
> Cada chica dice **solo la mentira que él le dijo** (EXCL_x, §11) y solo aparece si es ACTIVA_x. Una variante por estado:

| Chica | Si EXCL = MENTIRA | Si EXCL = EVASIVA | Si EXCL = VERDAD / CONFESADA | Si no se le preguntó |
|---|---|---|---|---|
| **Lila** | "A mí me prometió que me escribía todos los días." | "A mí me dijo que yo era especial. Como a las demás." | "A mí me dijo la verdad. Y aun así no pudo cumplirla." | "A mí nunca me dijo nada. Y eso también fue una mentira." |
| **Dalia** | "¡Me dijo que era consultor!" | "A mí me dijo: 'hoy solo estoy contigo'." | "A mí me dijo la verdad. Y yo le dije que me dolía y se fue igual." | "A mí nunca me preguntó nada." |
| **Rosy** | "A mí me dijo que no había nadie. Pero cantó mal." | "A mí me dijo que contaba yo. Contaba a todas." | "A mí me lo dijo de frente. Eso sí lo respeto." | "A mí me dijo que era de guitarra. Y eso fue lo menos peor." |
| **Valeria** | "Así que Carmelo, el inversionista asesor financiero." | "A mí me dijo que 'esa pregunta era muy directa'." | "A mí me lo dijo con elegancia. Y aun así dolió." | "A mí me dijo que atendía quejas. Eso fue verdad." |
| **Cami** | "A mí me dijo que no había nadie. Ya lo olía." | "A mí no me dijo nada. Y justo por eso me parece el menos peor." | "A mí me lo dijo antes. Es el menos peor de ustedes." | "A mí no me dijo nada." |

**CARMELO:** Puedo explicarlo.
**TODAS:** ¡No!
**CHELA (llegando con tacos):** ¿Qué me perdí?

## 17. Despedida con papá (Final del Sastre)
**DON ANSELMO:** Carmelo, el traje que traes… está bien cosido.
**CARMELO:** Lo cosí yo, papá.
**DON ANSELMO (después de un silencio):** Ahora sí pareces un Montes de Oca.
**NARRADOR:** Afuera, Madero huele a pan, a lluvia y a diciembre. El Dandy ya no se ve en el espejo; ahora se ve en las manos.

## 18. Mensajes del celular (ejemplos)
| De | Mensaje | Opciones |
|---|---|---|
| Lila | "te dibujé un gatito con corbata. ¿te gusta?" | Responder con ternura / ignorar (GHOST +1) / mentir "ando ocupado" (MENT +1) |
| Lila (largo) | "perdón por escribir tanto. es que hoy en el tianguis un señor me preguntó si el gatito era mío y dije que sí, y se me hizo raro decirlo en voz alta, porque normalmente solo lo firmo con una inicial. y pensé en ti, no sé por qué, en que a lo mejor tú me dirías 'dilo otra vez, más fuerte'. no me contestes ya, es tarde, solo quería que supieras que me dio gusto." | Responder con calma / ignorar (GHOST +1) / prometer "te escribo todos los días" (MENT +1; solo existe si el jugador la hizo en §11 o aquí) |
| Dalia | "mi ex vino al taller 😭 ¿me acompañas?" | Ir / mandar excusa / mentir |
| Rosy | "mañana canto en Garibaldi, ¿vienes o ya te dio flojera?" | Ir / ofrecer dinero / "no puedo" |
| Valeria | "Carmelo, 8:15 en Chapultepec. No llegues tarde." | Puntual / tarde con regalo / avisar |
| Cami | "estoy en el turno 😴 rescátame con café" | Llevarle café (cena de cambio de turno) / mensaje / ignorar |
| Barrera | "Carmelo, tu promedio de llamada bajó 3%." | Defenderse / disculparse / ignorar (REP −3) |
| Soto | "Estimado cliente: su cuenta presenta un atraso." | Contestar (15 §A) / ignorar / bloquear |
| Yamero | "¡Felicidades! Tiene un préstamo preaprobado de $5,000 😉" (10:47 p. m.) | Rechazar / "solo por curiosidad" / aceptar |

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/historia/_indice|historia]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

