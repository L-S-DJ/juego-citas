---
tipo: nota
proyecto: juego-citas
actualizado: 2026-11-30
descripcion: Diálogos y variantes del Acto 3 (D14 a D18): ultimátum, subtramas de las cinco chicas con todas sus opciones, Basílica, posada, aguinaldo, Nochebuena y elección final. Borrador v0.5.
---
# 16 · Diálogos y variantes del Acto 3 (D14 a D18) · BORRADOR, NO APROBADO (v0.5)

> Continúa [[juego-citas/docs/historia/06-dialogos|06]]. Mismas convenciones: tuteo, "usted" con mayores y jefes, etiquetas **[OK] [NEUTRO] [FALLO] [TRAMPA]**, orden de opciones barajado por el juego, efectos numéricos en [[juego-citas/docs/historia/04-arbol-decisiones|04]]. Cada decisión muestra **todas** sus opciones con su reacción.

## 1. D14 · El ultimátum: "¿qué somos?" (Días 61–72 ★)
**NARRADOR:** Diciembre en la Alameda: luces, algodones de azúcar y un hombre elegante al que cinco personas le mandan el mismo mensaje con distinto tono: "tenemos que hablar".
**BETO (por teléfono):** Güey, te lo digo con cariño: ya no puedes seguir contestando "ahorita lo resuelvo".

### Paso 1
- **(A) Comprometerse con una → abre el selector de contactos (paso 2)**
  **CARMELO:** Quiero estar contigo. Solo contigo. Y quiero que sepas que me costó decirlo.
  - **LILA:** …¿Y si me da miedo? *(pausa)* Ok. Me da miedo, pero ok.
  - **DALIA:** Mira nomás. Mi dandy se hizo hombre. *(le acomoda el pañuelo)*
  - **ROSY:** Dímelo cantando. *(y lo dice mal, y ella llora de risa)*
  - **VALERIA:** Es una decisión adulta. *(le estira la mano, formal)* Acepto.
  - **CAMI:** *(sin mirarlo, mordiéndose una uña)* Ya era hora, pendejo.
- **(B) Seguir con todas (CAMINO = Abierto) → MENT +2; activa la posada (D15b)**
  **CARMELO:** Necesito tiempo. No quiero escoger todavía.
  - **LILA:** …Ok. *(guarda su cuaderno)* Voy a esperar, pero no mucho.
  - **DALIA:** Yo no soy de las que esperan. Soy de las que se van.
  - **ROSY:** *(riendo sin ganas)* Tiempo, tiempo. Todos piden tiempo hasta que se acaba.
  - **VALERIA:** Entendido. Mi calendario lo tiene anotado.
  - **CAMI:** Ya sé qué eres, Carmelo. No necesitas decírmelo.
  **BETO (después):** Seguir con todas es como pagar con tarjeta: el problema llega en enero.
- **(C) Ninguna (CAMINO = Solo) → todas AFI −10; ESTILO +5**
  **CARMELO:** Creo que necesito estar solo un rato. Les debo claridad, no una respuesta.
  - **LILA:** Gracias por no mentirme. *(pero se va rápido)*
  - **DALIA:** Qué dramático. Ahora sí pareces cuadro.
  - **ROSY:** *(le acomoda el sombrero)* Cuando se te pase, ya sabes dónde cantar.
  - **VALERIA:** Es una decisión respetable. Aunque inútil.
  - **CAMI:** Solo, ¿eh? Pues ni modo.
  **NARRADOR:** El Dandy sale a la Alameda y se sienta en una banca sin fijarse en cuál. Es la primera vez que no se arregla el cabello al sentarse.
- **(D) Cita con Chela (solo si ya la conoció) → ver §1.3**

### Paso 2 · selector de contactos (solo chicas con ACTIVA_x = sí)
*(No cuenta como diálogo. CAMINO = X; las otras AFI −15.)*

### Paso 3 · cómo se lo dice a las demás (solo si eligió A)
- **Avisar en persona [ENERGIA −10; AFI −8 en vez de −15]**
  **CARMELO:** Quise decírtelo yo, para que no te llegara por un mensaje.
  - **LILA:** *(llorando bajito)* Ok. Gracias por decírmelo de frente. Eso sí lo valoro.
  - **DALIA:** Qué valiente. Y qué idiota. Pero sobre todo valiente.
  - **ROSY:** No me quites mi rola, ¿eh? *(le da un golpe en el brazo, suave)*
  - **VALERIA:** Es lo correcto, aunque llegues tarde.
  - **CAMI:** Hubieras empezado por ahí, güey.
- **Avisar por mensaje [MENT +1; AFI −20 en vez de −15]**
  **CARMELO (mensaje):** "He decidido seguir con otra persona. Lo siento mucho."
  - **LILA:** *(visto, sin respuesta; una hora después, un sticker sin texto)*
  - **DALIA:** "Un mensaje. Qué elegancia de catálogo."
  - **ROSY:** "Eso no se manda por mensaje. Se canta."
  - **VALERIA:** "Recibido."
  - **CAMI:** "…"
- **Disculparse en persona con X (solo si DESCUBIERTO = sí) [ENERGIA −15; AFI_X +10; DISCULPA_x = sí]**
  - **Lila:** **CARMELO:** Vine a decirte que no tengo excusa. Y que no te voy a prometer nada que no pueda cumplir. **LILA:** …Eso último es lo mejor que me han dicho.
  - **Dalia:** **CARMELO:** Mentí. Y no por maldad: por miedo. **DALIA:** Ahora sí te creo. *(le pone el peluche en la mano un segundo y luego se lo quita)* Pero que no se te haga costumbre.
  - **Rosy:** **CARMELO:** Quise comprar tiempo con mentiras. No funciona. **ROSY:** No funciona con nadie, mi vida. Pero ven, que te falta cantar.
  - **Valeria:** **CARMELO:** Te debo la verdad completa. **VALERIA:** La que me diste fue incompleta. Esta es la primera completa. *(se ajusta el aro)* Te escucho.
  - **Cami:** **CARMELO:** No te voy a pedir que me perdones. Te voy a pedir que me regañes. **CAMI:** Eso sí lo hago gratis.

### 1.3 Cita con Chela (D14-D)
**NARRADOR:** El puesto del Mercado de Medellín huele a cilantro, a chicharrón y a mañana de domingo. Chela eructa y le ofrece un taco.
**CHELA:** ¡Ey, mi rey! Pensé que ya no venías. ¿A qué se debe el milagro?
**CARMELO:** Quería verte. Sin traje.
**CHELA:** *(mirándolo)* Pues sí traes saco. Pero se te nota que hoy no lo trae él a ti. ¿Quieres de suadero o de tripa?
- **[OK]** Se sienta en el banco de plástico sin limpiarlo y pide tripa. → **CHELA:** ¡Ese es mi güerito! *(CHELA_AFI +10)* Si CHELA_AFI ≥ 40: **CAMINO = Chela; las otras AFI −15.**
- **[NEUTRO]** Come con el pañuelo en el cuello, con cuidado. → **CHELA:** Qué delicado. Pero eso se quita con salsa. *(CHELA_AFI +3)*
- **[FALLO]** Se limpia el banco con una servilleta antes de sentarse y se queja del olor. → **CHELA:** Si te estorbo, dime. Aquí nadie se lleva a nadie a la fuerza. *(CHELA_AFI −5)*
**Si no llegó a 40:** **CHELA:** Anda, piénsalo. Mi puesto no se va a ir, pero tú sí. Regresa cuando sepas qué quieres. *(D14 se repite sin penalización.)*

## 2. D14b · Subtramas del Acto 3 (Días 62–76 ★)
> Cada chica ofrece **tres opciones** y una **trampa de buena intención**. Resultado: **EV3_x**. **[FALLO]** impide el final Bueno; **[OK]** suma AFI +8. Las pistas aprendidas antes se marcan *(pista)*.

### 2.1 Lila · la feria de ilustración (Coyoacán)
**NARRADOR:** Un puesto con su nombre completo, en letras grandes, por primera vez: **Lila Maldonado**. La brisa mueve los stickers.
**LILA:** ¿Me sostienes el cárdigan? No quiero que nadie me vea las manos temblar.
- **(A) [OK]** "Aquí estoy. Nadie va a ver nada, solo tu firma." *(se queda a su lado, sin cámara; le sostiene el cárdigan)* → AFI +8
  **LILA:** *(respira, firma)* Lila Maldonado. Se oye raro. *(sonríe)* Se oye bien.
- **(B) [NEUTRO]** "Hazlo, ya, qué miedo." *(la presiona sin darse cuenta)* → AFI +2
  **LILA:** Es que no es "qué miedo". Es "qué pasa si". *(firma, pero sin tanta luz)*
- **(C) [FALLO]** Sube a escondidas su foto firmando y la etiqueta en redes. → AFI −15
  **LILA:** *(ve la notificación; se le hunde la voz)* Dijiste que me ibas a cuidar. *(pista: no le gusta que le tomen fotos sin pedir permiso)*
- **(D) [TRAMPA]** Contrata a un fotógrafo "para el recuerdo", sin avisar. → AFI 0, EV3 = NEUTRO
  **LILA:** …Gracias. Pero esto era mío. *(se aparta un poco)*
- **Beat · el té de Lila (siempre, si EV3 ≠ FALLO):** Al cerrar el puesto, ella le pone un termo en la mano. **LILA:** Llevas tres días sin comer bien. Lo vi en tu cara. *(le da un sticker: "Dandy en modo ahorro de batería")* **CARMELO:** *(sin saber qué decir)* …Gracias. **LILA:** No es por ti. Es porque yo también me cuido cuando cuido a alguien.

### 2.2 Dalia · el taller de su madre
**NARRADOR:** Cajas con nombre en una letra caligráfica. "Hilos". "Moldes". "Amalia, cartas". Dalia, con las manos en la cintura, mira el cuarto como se mira un tatuaje que ya no quieres.
**DALIA:** Mi mamá tenía todo en cajas con nombre. Yo no sé qué nombre ponerle a esto.
- **(A) [OK]** "Te cuento algo mío primero: debo mi deuda y una sastrería." *(la ayuda a vaciar el taller, cuenta sus deudas y la historia de la sastrería; honestidad total)* → AFI +8
  **DALIA:** *(se ríe, se le quiebra)* Somos dos deudores con corbata. *(Saca de una caja un sobre sin sello: "Carta a mamá".)* ¿La leo en voz alta? *(Lee. Él escucha. Es la primera vez que la lee a alguien. Fin del arco de la "carta sin enviar".)*
- **(B) [NEUTRO]** "Haz lo que sientas." → AFI 0
  **DALIA:** Eso dicen los que no quieren cargar cajas.
- **(C) [FALLO]** "Hazte unas fotos de artista aquí, con los moldes: es muy fotogénico." → AFI −15
  **DALIA:** *(pausa larga)* Esto no es un set. Es el cuarto donde vi a mi mamá por última vez.
- **(D) [TRAMPA]** Ofrece pagar la deuda del taller con su tarjeta Zafiro. → AFI 0, EV3 = NEUTRO
  **DALIA:** ¿Cuántos pagos es eso? *(pista: ella detecta el gasto de ostentación)* No me compres el duelo, Carmelo. Ayúdame a cargarlo.

### 2.3 Rosy · el contrato del mecenas
**NARRADOR:** Una oficina del Centro con un escritorio demasiado grande. El **licenciado Ledesma** (ficticio), el mismo "señor" que le ofreció pagar el estudio, ahora le ofrece un contrato de tres discos. Las cláusulas incluyen "presencia en eventos privados". Rosy lee la tercera página tres veces.
**ROSY:** Si firmo, pierdo la gira. Si no, pierdo… no sé qué. ¿Tú qué harías?
- **(A) [OK]** "Léelo conmigo, línea por línea. Elijas lo que elijas, yo te llevo a la central." → AFI +8
  **ROSY:** *(se le suaviza la voz)* Nadie me había propuesto leerlo juntos. *(Ella elige la gira; él carga la bolsa de los trajes.)*
- **(B) [NEUTRO]** "Déjame pensarlo yo también." → AFI +2
  **ROSY:** O sea que no sabes. *(sonríe, resignada)* Ya somos dos.
- **(C) [FALLO]** "Quédate en la ciudad. Por mí." *(o negocia a escondidas con su manager)* → AFI −15
  **ROSY:** ¿Por ti? ¿Y mi voz? *(pista: ella confunde dinero con cariño, pero no confunde decisión con control)* Eso no se hace con alguien que quiere cantar.
- **(D) [TRAMPA]** Le ofrece un préstamo de Yamero para que "rechace al mecenas y sea independiente". → AFI 0, EV3 = NEUTRO
  **ROSY:** No te vas a endeudar por mí. *(le toma las manos)* Pero gracias por querer.

### 2.4 Valeria · la casa del padre
**NARRADOR:** Un despacho de abogados en Polanco. La carpeta de las deudas ya está abierta. Valeria, con tacones impecables, mira por la ventana.
**VALERIA:** Mi papá quiere hacer una cena para que nadie se entere. Yo quiero firmar la venta antes de que el banco la ponga en el periódico.
- **(A) [OK]** "Vamos con el abogado mejor. Yo te llevo en el Metro." *(la acompaña y calla las apariencias)* → AFI +8
  **VALERIA:** *(pausa; se quita el aro del dedo)* Voy a firmar. Y quiero que estés. No para que me rescates: para que estés.
- **(B) [NEUTRO]** "Lo que decidas." → AFI +2
  **VALERIA:** Muy diplomático. Muy poco útil.
- **(C) [FALLO]** "Mejor la cena de fachada: nadie tiene que saber." → AFI −15
  **VALERIA:** *(lo mira como a un espejo roto)* Tú también. *(pista: ella es su espejo; no soporta verlo repetirla)*
- **(D) [TRAMPA]** Le paga a escondidas $2,000 del aguinaldo a la deuda de su padre. → AFI −3, EV3 = NEUTRO
  **VALERIA:** Dime que no lo hiciste. *(pausa)* Gracias… y no. No me rescates. Prefiero ahogarme sola a que me salves a escondidas.

### 2.5 Cami · la graduación en CU
**NARRADOR:** Explanada de Ciudad Universitaria. Togas prestadas, selfies, una mamá con un ramo de girasoles. Cami, en la fila, se toca el arete de la nariz.
**CAMI:** Si me voy a Querétaro, ¿quién le avisa a mi mamá?
- **(A) [OK]** "Ahí estaré con tenis y hoodie. Y te cubro el turno del jueves." → AFI +8
  **CAMI:** *(lo mira de arriba abajo, aguantando la risa)* Mi mamá va a pensar que eres un pandillero.
- **(B) [NEUTRO]** Llega tarde y se queda en el fondo. → AFI +2
  **CAMI:** *(después, bajito)* Vi que llegaste. Aunque tarde. Eso cuenta, creo.
- **(C) [FALLO]** No va: se queda en horas extra con Barrera. → AFI −15
  **CAMI:** *(a su mamá, con una sonrisa dura)* No pudo venir. Nunca puede.
- **(D) [TRAMPA]** Le regala un traje formal para que "se vea elegante en la graduación". → AFI 0, EV3 = NEUTRO
  **CAMI:** Yo y mi mamá no necesitamos que me disfraces. *(se lo devuelve doblado, con cuidado)* Pero se ve bonito el traje.

## 3. D15 · La Basílica de Guadalupe (Día 72)
**NARRADOR:** 12 de diciembre. Medio millón de peregrinos y un hombre de traje entre ellos.
- **(A) Va con una chica [AFI +8]**
  **LILA:** *(sin hablar, con una veladora)* Gracias por no llevarme a donde hay música.
  **DALIA:** *(le susurra)* Mi mamá me traía. Llegaba tarde y se fingía devota.
  **ROSY (si va con él):** *(canta "Las Mañanitas" a la Virgen, bajito, y la multitud se calla)*
  **VALERIA:** *(con un chal sencillo)* Yo vengo cada año, escondida. Hoy no me escondo.
  **CAMI:** *(con su mamá)* Mi mamá te va a querer. Aunque no se lo digas.
- **(B) Va solo [ENERGIA +10; reconciliación con papá por teléfono]**
  **CARMELO:** *(de rodillas en la explanada, al celular)* Papá… aquí estoy. Pensé en ti.
  **DON ANSELMO:** Carmelo. Tu mamá venía a esta hora, con una vela del tamaño de una media. *(pausa)* Gracias por acordarte. *(PAPA_AYUDA +1 si la sastrería sigue abierta.)*
- **(C) Rosy no va y le deja una nota de voz [si ACTIVA y no va con él]**
  **ROSY (audio):** Mi vida, aquí lo cantan unos mariachis, pero tú sabes que no es igual. Dile a la Morenita que me mande suerte.

## 4. D15b · La posada (Día 78 ★, solo si CAMINO = Abierto)
**NARRADOR:** Piñata, ponche y dos invitaciones a la misma hora, en la misma colonia. Beto lo llamó al celular: "Güey, ya llegaron las dos."
- **(A) Confesar antes [DESCUBIERTO = no, CONFESO = sí, MENT = min(MENT, 1), AFI −10, CAMINO = Pendiente]**
  **CARMELO:** Necesito decirles algo antes de que se rompa la piñata. Y no es el dulce.
  **CHICA 1:** *(deja el vaso)* Habla.
  **CARMELO:** Estoy viendo a las dos. Y no sé cómo se hace eso sin lastimarlas.
  **CHICA 2:** *(después de un silencio largo)* Al menos nos lo dijiste junto. Qué raro: me gusta.
  **NARRADOR:** Un niño le pega a la piñata y los dulces caen. Nadie los recoge.
- **(B) Esquivar [si ENERGIA ≥ 60 y MENT ≤ 5: se salva, MENT +1, ENERGIA −30, CAMINO = Pendiente]**
  **NARRADOR:** *(corre de un salón a otro con un vaso de ponche en cada mano; se esconde detrás de un nacimiento; pasa un burro de cartón)*
  - *Si se salva:* **BETO (por mensaje):** "Eres un ninja con zapatos bicolor." *(el ponche, derramado, sí lo delata un poco)*
  - *Si falla:* La piñata se rompió. Las verdades también. **DESCUBIERTO = sí**, AFI −20 y reacción como en D13.
- **(C) Dejar que pase [DESCUBIERTO = sí, AFI −20 a las activas; reacción de D13]**
  **NARRADOR:** *(se queda quieto frente a la piñata con los ojos cerrados, esperando el golpe)*
  **CHICA 1:** ¿Es una broma?
  **CHICA 2:** Yo ya lo sospechaba.
  **CARMELO:** *(abre los ojos)* ¿Pueden pegarme con el palo?
  **CHICA 1 y CHICA 2:** *(a la vez)* No. Pero vamos a pensarlo.

## 5. D16 · Aguinaldo o finiquito (Día 80 ★)
**NARRADOR:** El aguinaldo es de $6,000. El finiquito, de $2,000. *(Las opciones que cuestan más de lo disponible aparecen bloqueadas y se ofrece una gratis.)*
- **(A) A la sastrería [PAPA_AYUDA +2]**
  **CARMELO:** Papá, esto es para el local. No lo discutas.
  **DON ANSELMO:** *(en voz baja)* Tu mamá decía que las deudas con la familia no se pagan: se agradecen. *(pausa)* Gracias.
  **NARRADOR:** Esa noche, la persiana de República de Uruguay se sube un poco más lento que otras veces. Pesa más porque cuelga más historia.
- **(B) Regalo grande a la favorita [AFI = valor 08 × 3 (≈ +10), DINERO −$2,500]**
  **CARMELO:** Esto es para ti. No es una compra; es una promesa.
  - **LILA:** Un libro ilustrado… qué bonito. Y qué caro.
  - **DALIA:** Una figura de arte-juguete. ¡Qué horror, me encanta!
  - **ROSY:** ¡Perfume! Qué manera de comprar mi corazón.
  - **VALERIA:** Entradas al ballet. Bien.
  - **CAMI:** No debiste. Pero qué rico el juego.
- **(C) Saldar deuda [DEUDA baja hasta lo que debe; aleja la ruina]**
  **CARMELO (al celular, con Soto):** Le informo que quiero liquidar mi saldo completo.
  **SOTO:** *(silencio; papeleo; sorpresa)* …Le informo que su llamada puede ser monitoreada para fines de calidad.
  **CARMELO:** Con todo respeto, también la mía.
  **NARRADOR:** Un hombre que nunca pagó una deuda a tiempo sale del banco con la cartera ligera y la espalda recta.
- **(D) Ropa nueva [ESTILO +20, DINERO −$2,000]**
  **BETO (viéndolo llegar):** Pues qué elegante. ¿Quién murió?
  **CARMELO:** Mi dignidad.
  **BETO:** Qué bueno que se la compraste a plazos.

## 6. D17 · Nochebuena (Día 84)
**NARRADOR:** 24 de diciembre. Frío de verdad, un frío que la ciudad olvida once meses al año.
- **(A) Cena con una chica [AFI +8; recuerdo del epílogo]**
  **LILA:** Tamales en mi casa, mi abuela y un gato. *(doña Ofelia lo mira de arriba abajo y le sirve doble)*
  **DALIA:** Cena en la azotea de su loft, con luces de neón y un guajolote de peluche.
  **ROSY:** Cena larga en un restaurante del Centro; ella canta el villancico a la mesa de al lado.
  **VALERIA:** Cena en Lomas; el padre brinda con vino: "Por la verdad." *(pausa)* "Y por el que viene con las manos limpias."
  **CAMI:** Tacos de canasta y una película mala; ella se duerme sobre su hombro.
- **(B) Con papá en el Centro [PAPA_AYUDA +1]**
  **DON ANSELMO:** Carmelo, la mesa de corte es la mesa de la cena. Siéntate.
  **CARMELO:** ¿En el piso, papá?
  **DON ANSELMO:** En el piso. Como cuando eras niño.
  **NARRADOR:** Un ponche de frutas y una conversación que no tiene nada de elegante. Es la mejor Nochebuena en diez años.
- **(C) Con Beto y los compañeros del call center (comedia; tamales de Barrera)**
  **BARRERA:** *(con una charola)* ¡Equipo! ¡Tamales de la oportunidad de mejora!
  **BETO:** *(bajito)* De rajas con queso, con ortografía.
  **NANCY:** *(masticando)* Están correctos. No es un elogio.
  **CAMI (si activa):** Jálate un tamal, Dandy. No hay métricas.
- **(C') Variante B10 · Nochebuena en Granjas México (si BETO_CONF lo invita):** **DIEGUITO:** ¡Tío Melo! ¿Tienes pañuelo?
  - *Si conserva el pañuelo:* **CARMELO:** Con todo respeto, joven, este pañuelo es de un caballero.
  - *Si lo perdió en el asalto:* **CARMELO:** Mmm… *(saca una servilleta)* Hoy el caballero usa servilleta, pero la usa con gusto.
  - *Si Beto le regaló el pañuelo bordado "C. M.":* **CARMELO:** *(sacándolo con cuidado)* Este lo bordó tu abuela, Dieguito. Cuídalo. **DOÑA MARI:** *(desde la cocina, sin voltear)* Para eso lo bordé.
  **DIEGUITO:** *(limpiándose la nariz)* Gracias. **BETO:** *(susurrando)* Ves, güey. Lo que importa es el gesto, no la tela.

## 7. D18 · La elección final (Días 88–90 ★)
**NARRADOR:** 28 de diciembre. La ciudad huele a ponche y a fin de año.

### Paso 1
- **(A) Con alguien → abre el selector de contactos**
- **(B) Quedarse solo → DESTINO = Solo**
  **CARMELO:** *(a nadie, en la azotea)* Si yo me quedo, ¿qué queda de mí? *(pausa)* Pues… yo. Mejor eso que nada.

### Paso 2 · selector de contactos (menú del celular)
**Declaración a una chica (si AFI ≥ 40):**
- **Lila:** **CARMELO:** Quiero que me veas dormir. Y que yo te vea a ti. **LILA:** *(le sostiene la mano en el Metro, sin decir nada)*
- **Dalia:** **CARMELO:** Quiero que me tatúes una puntada. **DALIA:** ¿Una puntada? Qué cursi. *(se arremanga)* Siéntate.
- **Rosy:** **CARMELO:** Quiero hacer los coros. Aunque sean malos. **ROSY:** Los coros malos son los que más se recuerdan.
- **Valeria:** **CARMELO:** No tengo traje ni inversionistas. Tengo un botón y una mañana libre. **VALERIA:** *(sonriendo con los ojos)* Acepto el botón.
- **Cami:** **CARMELO:** Quiero un turno compartido. **CAMI:** *(riendo)* Sin Barrera, ¿no? **CARMELO:** Sin Barrera.

**Advertencia en pantalla (si AFI < 40):** *"Casi no te contesta. ¿Aun así quieres elegirla?"* Si confirma → DESTINO = X, y el final es Malo (Frío):
- **Lila:** *(no contesta; la burbuja de "escribiendo…" aparece y desaparece cuatro veces)*
- **Dalia:** *(contesta con un sticker: un peluche triste)*
- **Rosy:** *(deja sonar el teléfono; manda un audio de 4 segundos: "No, mi vida.")*
- **Valeria:** "Gracias por la intención. No es el momento."
- **Cami:** *(cuelga; después, un mensaje: "perdón, estaba en turno.")*

**Chela con CHELA_AFI ≥ 70:** **CARMELO:** Quiero tacos de tripa el 31. Contigo. **CHELA:** ¡Eso, mi rey! *(le aprieta el brazo con una fuerza que casi le rompe el saco)*
**Chela con CHELA_AFI < 70 (rechazo con humor; hasta 3 intentos):**
1. **CHELA:** ¡Ay, güerito! Te quiero, pero como a un sobrino. Anda, vete a pensar con la panza llena.
2. **CHELA:** ¿Otra vez? Si sigues viniendo me vas a hacer fiar.
3. **CHELA:** Mira, mi rey. Con todo cariño, y sin tacos de por medio: aún no. Ve y busca a quien tengas que buscar.
*(El jugador vuelve a elegir; no cae a Solo por sí solo.)*

**Declararse a otra distinta de CAMINO:** la elegida percibe el cambio. **VALERIA (ej.):** Ayer decías otra cosa. *(AFI −5)*

### Sin responder (tiempo agotado)
**NARRADOR:** Las luces de la ciudad no esperan. El Dandy se queda mirando el celular con cinco nombres y ninguna llamada. Resultado automático (04 D18): CAMINO si ACTIVA y AFI ≥ 40; Chela si CHELA_AFI ≥ 70; si no, Solo.

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/historia/_indice|historia]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

