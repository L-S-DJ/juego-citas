---
tipo: nota
proyecto: juego-citas
actualizado: 2026-11-30
descripcion: Escenas y variantes que faltaban: cobranza de Soto, despido, asaltos y reposición del teléfono, madrugada de castigo con Cami, Serpiente (2.ª a 4.ª descubierta), respuestas de Barrera, romance (hoy no, cuidado, mañana siguiente), Beto, despido solo por REP (B4) y las ofertas de deuda y cameos (§H: Zafiro, Yamero, tanda, SC5, SC7, SC8). Borrador v0.8.
---
# 15 · Escenas y variantes pendientes · BORRADOR, NO APROBADO (v0.8)

> Cierra los huecos de la crítica del 30-nov (C4, C9, C26, C57, C63, C64, C68). Las secciones **§A** y **§D** son las que citan [[juego-citas/docs/historia/10-economia-y-deudas|10]] y [[juego-citas/docs/historia/13-serpiente-minievento|13]]. Misma convención que [[juego-citas/docs/historia/06-dialogos|06]]: tuteo; "usted" con jefes y mayores; etiquetas [OK]/[NEUTRO]/[FALLO]/[TRAMPA]. Efectos numéricos de referencia; balance final: jugabilidad.

## §A · La cobranza de Soto (llamada, tres tonos y un cuarto: citar derechos)
> Se activa con mora de 15+ días (10 §9). Soto es el **Licenciado Soto**, del Despacho Mastín (ficticio). Usa los mismos guiones que Carmelo. La llamada suena **durante el turno**; si Carmelo contesta en el piso, Barrera pregunta "¿Es personal?" (REP −3).
**SOTO:** Buenas tardes. Le habla el licenciado Soto, del Despacho Mastín y Asociados. Le informo que su llamada puede ser monitoreada para fines de calidad.
**CARMELO:** *(para sí)* Esa es mía.
**SOTO:** Es por un saldo pendiente con *{acreedor}* por *{monto}*. ¿Cuándo piensa regularizar su situación?
- **(A) Empatía [NEUTRO; ANIMO +2; atraso +3 días]**
  **CARMELO:** Sé que es su trabajo, licenciado, y que nadie quiere hacerlo. Voy a pagar. Dígame qué día le sirve.
  **SOTO:** *(después de una pausa)* …Es la primera vez que un deudor me dice eso. Anoto tres días. *(Costo: Soto sube un escalón la presión si falla el plazo.)*
- **(B) Protocolo [FALLO leve; ANIMO −2; sin atraso]**
  **CARMELO:** Le informo que he tomado nota de su llamada y que le contestaré por escrito.
  **SOTO:** Le informo que yo también tomo nota. *(Se miran por teléfono como dos robots en un elevador.)* *(Sin retraso: la cobranza sube al siguiente escalón en 7 días.)*
- **(C) Ingenio [OK o FALLO: 70/30; atraso +7 días si sale bien; si no, REP −3]**
  **CARMELO:** Licenciado, ¿y si cerramos esta llamada con una pregunta de satisfacción? Del uno al cinco, ¿qué tan satisfecho está con mi servicio?
  **SOTO:** *(se le escapa una risa)* Cinco. Siempre cinco. *(Retrasa una semana.)*
  *(30 %:)* **SOTO:** No es momento para bromas, caballero. *(Cuelga.)* *(Suma un mal día de llamadas; Nancy lo escucha.)*
- **(D) Citar derechos [OK; atraso +14 días; didáctico]**
  **CARMELO:** Licenciado, con todo respeto: usted no puede llamar a mis referencias, ni al trabajo de mi padre, ni hablar con terceros de mi deuda. Y tengo derecho a pedir la identificación del despacho y el desglose del saldo por escrito.
  **SOTO:** *(silencio; teclea)* …Le enviaré el desglose. *(Pausa.)* Veo que usted conoce los guiones.
  **CARMELO:** Los escribí yo.
  *(Efecto: Soto no llama a las referencias en esta ronda; la cobranza se retrasa 14 días. Si la mora llega a 45 días, vuelve con carpeta: BA10.)*
> Nota de seguridad editorial: la escena **no** enseña a evadir una deuda, sino a **conocer los límites de una cobranza**; el diálogo no aconseja no pagar.

## §B · Despedido: la escena y los tres caminos (D11 / BA8 / BA12)
> Se activa si REP < 20 en la revisión del Día 50 o del Día 74 (o < 15 con la defensa de Barrera), **o si ACTA_3 = sí**. La defensa de Barrera **no** anula ACTA_3.
**NARRADOR:** Una sala de reuniones con una pantalla en blanco. Tere (Recursos Humanos) con una carpeta y un pañuelo desechable "por si acaso".

### B1 · BARRERA_CONF baja (< 40)
**BARRERA:** Montes de Oca, le agradezco el tiempo. La empresa ha decidido prescindir de sus servicios.
**CARMELO:** ¿Es por la Serpiente, licenciado? ¿Por las métricas?
**BARRERA:** Es por la **suma** de las dos. *(abre la carpeta; no lo mira)* No es personal.
**CARMELO:** Eso dice siempre.
**BARRERA:** Porque siempre lo es.
**TERE:** *(le entrega un sobre)* ¡Su finiquito! ¡Le deseamos muchos éxitos! *(Tere dice todo con signos de admiración.)*
**NARRADOR:** El saco, perfecto. El gafete, en el sobre.

### B2 · BARRERA_CONF media (40–59)
**BARRERA:** Montes de Oca. *(se quita los lentes)* Esto no es una decisión que disfrute.
**CARMELO:** ¿Hay algo que pueda hacer?
**BARRERA:** *(pausa)* Que no tire esa voz. Es lo mejor que tiene este piso. *(le acerca el sobre)* Y que no vuelva a ponerse a jugar en horas de trabajo.
**CARMELO:** ¿Usted… sabe?
**BARRERA:** Todos sabemos. Algunos lo juegan mejor que otros.
**NARRADOR:** Barrera, por primera vez, no golpea el escritorio con el bolígrafo.

### B3 · BARRERA_CONF alta (≥ 60)
**BARRERA:** Montes de Oca. Siéntese. *(le entrega un sobre más delgado que el de Tere)* Ahí va su finiquito. Y esta otra hoja es una **carta de recomendación**. No dice "empático". Dice "persona". Léala en el Metro, no aquí.
**CARMELO:** Licenciado… no sé qué decir.
**BARRERA:** Diga que se va a vestir bien. Y que la próxima vez que le den un jefe, lo trate como a un humano. *(sonríe, sin sonreír)*
*(Efecto: **con carta, EMPLEO_TEMP = sí con ≥ 3 chambas en vez de 4**.)*

### B4 · Despedido solo por REP (sin Serpiente ni actas) · variantes por BARRERA_CONF
> Se usa cuando **ACTAS = 0 y ACTA_3 = no**: el motivo es solo el desempeño (REP < 20), nunca la Serpiente. Las líneas de B1 y B2 que hablan de la Serpiente **no** se muestran. Motivo en pantalla: TPL y CAL.
**NARRADOR:** Misma sala de reuniones, misma pantalla en blanco. Tere con su carpeta; esta vez la pantalla muestra dos números en rojo: **TPL 14:20** y **CAL 61 %**.
- **BARRERA_CONF baja (< 40):**
  **BARRERA:** Montes de Oca, le agradezco el tiempo. Sus métricas de tiempo por llamada y de calidad quedaron por debajo del mínimo. La empresa prescinde de sus servicios.
  **CARMELO:** ¿Es por el TPL, licenciado? Es que yo escucho a los clientes.
  **BARRERA:** Y yo escucho al tablero. *(no lo mira)* No es personal.
  **CARMELO:** Eso dice siempre.
  **BARRERA:** Porque siempre lo es.
  **TERE:** *(le entrega un sobre)* ¡Su finiquito! ¡Le deseamos muchos éxitos!
- **BARRERA_CONF media (40–59):**
  **BARRERA:** Montes de Oca. *(se quita los lentes)* Quince días de TPL por encima de lo permitido y una calidad que no sube. Esto no es una decisión que disfrute.
  **CARMELO:** ¿Hay algo que pueda hacer?
  **BARRERA:** *(pausa)* Que no tire esa voz. Es lo mejor que tiene este piso. *(le acerca el sobre)* El resto son números. Y los números no escuchan.
  **NARRADOR:** Barrera, por primera vez, no golpea el escritorio con el bolígrafo.
- **BARRERA_CONF alta (≥ 60):** igual que B3 (la carta de recomendación), con esta frase en lugar de la del "humano": **BARRERA:** Se lo dije en el tablero, pero se lo digo aquí: usted atiende como si cada llamada fuera su papá. Eso no cabe en mi métrica. *(Efecto: con carta, EMPLEO_TEMP = sí con ≥ 3 chambas.)*

### Después del despido: qué pasa con los demás
- **Cami:** si AFI_CAMI ≥ 30, lo espera en la salida a las 6:45 p. m. con un café y un taco. **CAMI:** Yo te dije que no te soplaría. Pero no me dijiste que te iban a correr tú. *(AFI +3; ya no coinciden en el piso: se ven en la azotea o en su ruta a CU.)*
- **Beto:** lo abraza en el pasillo de los baños. **BETO:** Ya valió. Pero valió bien.
- **Don Anselmo:** si se entera, no dice nada; manda un pañuelo de la tienda. *(PAPA_AYUDA +0.)*
- **El arco de Barrera sin BA11 ni SP6:** su historia (la foto de Mariana y el récord de la Serpiente) **no se pierde**: Beto (si BETO_CONF ≥ 40) y Cami se la cuentan en un mensaje de la cocineta: "Oye, ¿sabías que el licenciado juega Snake desde hace once años? Su récord es de 1,248. R. B. 2007." *(Carmelo la lee desde fuera; si BARRERA_CONF ≥ 40, le llega una tarjeta de Navidad de Barrera con una sola línea: "La serpiente es paciente.")*

## §C · Asaltos
### C1 · El casi-asalto del tutorial (Días 5–9, Metro Chapultepec, noche)
**NARRADOR:** Andén de línea 1, hora pico a las 8:40 p. m. Un hombre con una mochila se pega demasiado al saco de Carmelo.
**BETO (el día anterior):** Pega la cartera al cuerpo, güey. No traigas el celular en la mano.
**CARMELO:** *(con la cartera pegada al pecho, la mano sobre el bolsillo)*
**CARTERISTA:** *(un tirón; no sale nada)* …Qué raro.
**CARMELO:** Con todo respeto, no lo intente de nuevo.
**CARTERISTA:** *(se aleja)* Un caballero y con malas costumbres.
**NARRADOR:** El susto no cuesta nada. El aprendizaje, todo. *(No cuenta para el tope de asaltos.)*

### C2 · Garibaldi, noche · opciones B, C y D (A está en 11)
- **(B) Esconder parte [50 %: conserva la mitad]**
  **CARMELO:** *(el billete doblado en el zapato)* Es todo lo que traigo.
  *(Éxito)* **TIPO:** *(revisa la cartera; la devuelve con la mitad)* Con su permiso. Cuídese el bolsillo, joven. *(Conserva la mitad del efectivo.)*
  *(Fallo)* **TIPO:** Aquí hay dos billetes más, en el zapato. No me insulte. *(Pierde todo; ENERGIA −15; ANIMO −25.)*
- **(C) Hacerse el valiente [10 % éxito, atado a un gag no violento]**
  **CARMELO:** Con todo respeto, no le voy a dar mi saco.
  *(10 %)* **NARRADOR:** El mariachi detrás de ellos desafina un "Cielito lindo" tan fuerte que el tipo gira la cabeza, distraído. **CARMELO:** *(huyendo entre la gente)* ¡Gracias, mariachi! *(El ladrón se queda sin nada; ANIMO +5 por la hazaña.)*
  *(90 %)* **TIPO:** Qué valiente. *(Pierde teléfono, reloj y pañuelo; ENERGIA −30, ANIMO −30. Regla 2 del Dandy rota.)*
- **(D) Pedir auxilio [50 % con gente: pierde 25 %]**
  **CARMELO:** *(gritando)* ¡Auxilio! ¡Hay un caballero con malas intenciones!
  **MARIACHI:** *(deja la trompeta y se pone enfrente)* ¿Qué onda, compa?
  **TIPO:** Nada, nada. Un malentendido. *(se va; ha perdido tiempo)*
  *(Si falla, sin gente: igual que C, sin valentía; ENERGIA −20, ANIMO −25.)*

### C3 · CU, madrugada, con Cami (corrige a 11 Escena B)
> Si el ladrón huye **sin** llevarse nada, no se pierde efectivo (la nota "se queda sin efectivo si lo perdió igual" se elimina). **"Hace el payaso"** da a Cami **+8**: ella se queja en voz alta ("no hagas el payaso") pero la escena la conmueve; **+8 es el valor único** (la tabla de 11 §6 se alinea a +8).

### C4 · Polanco: el "fraude de la cena" (el asalto de la clase alta)
**NARRADOR:** Restaurante de Presidente Masaryk. El mesero pasa la terminal con una sonrisa perfecta. Tres días después: dos cargos extra de $2,800 y $1,900, "por concepto de servicio".
**CARMELO (al banco, con la misma voz de terciopelo):** Quiero levantar una aclaración.
**EJECUTIVA DEL BANCO:** Su llamada puede ser monitoreada…
**CARMELO:** Lo sé. Lo escribí yo.
*(Probabilidad en zona rica: 2 % (Polanco, Lomas, restaurantes) al pagar con crédito; **clonación o cargos duplicados**; sin violencia; los cargos se reversan en 10 días pero generan intereses.)* *(Sirve para que cada clase social tenga su "asalto": el efectivo en Garibaldi, la tarjeta en Polanco.)*

### C5 · Reacción de las chicas ante el asalto (con ella presente o después)
- **Lila (con ella presente):** **LILA:** *(le toma la mano; lo mira)* ¿Estás bien? Respira. *(Si está SIN_CEL y no avisó, siente abandono: "Pensé que ya no querías…")*
- **Dalia:** **DALIA:** Te iba a quedar mejor sin pañuelo. *(le presta un teléfono viejo y le dibuja un pañuelo con plumón en el bolsillo)*
- **Rosy:** **ROSY:** ¡Aquí conmigo no! *(pide un mariachi de escolta; no promete lo imposible)*
- **Valeria:** **VALERIA:** ¿Bloqueaste las tarjetas? Dame el número de tu banco. *(frialdad práctica; la ayuda a hacer la llamada)*
- **Cami:** **CAMI:** Idiota. *(lo abraza; luego le pone un café en la mano)*

### C6 · Reponer el teléfono (4 opciones)
- **(A) Teléfono nuevo en tienda ($4,500, con tarjeta Zafiro "sin interés solo en apariencia")**
  **VENDEDOR:** Se lo lleva hoy y lo paga a seis meses sin intereses.
  **CARMELO:** ¿Sin intereses de verdad o sin intereses en el folleto?
  **VENDEDOR:** …En el folleto, joven.
  *(Recupera el servicio mañana; el costo entra en SALDO_ZAFIRO.)*
- **(B) Teléfono usado de tianguis ($1,200 en efectivo)**
  **VENDEDOR (Chopo):** Está nuevecito, nomás que le falta un botón. *(30 %: sale fallón; 5 %: ¡es el suyo!)*
  *(5 %:)* **CARMELO:** Ese es el que perdí. **VENDEDOR:** Entonces es suyo, pero son mil doscientos.
- **(C) Prestado (Beto, Chela, Tía Lupe)**
  **BETO:** Toma. Llama a quien tengas que llamar.
  **CHELA:** ¡Toma el mío, mi rey! No es muy bonito, pero habla.
  **TÍA LUPE:** *(le pasa el viejo teléfono de la casa, de disco)* Aquí se llama con cariño y con dedos.
- **(D) No lo repone**
  **BETO:** Entonces yo les aviso a todas, Melo. Pero que quede claro: esto lo hago por ti, no por las chicas.
  *(Beto avisa; GHOST no sube; BETO_CONF +2. Sin respaldo: pierde el historial.)*

### C7 · Escena fusionada: "Después del asalto" (fusiona B6 de 09 y la Escena C de 11)
**BETO:** *(con su teléfono prestado)* ¿Te hicieron algo?
**CARMELO:** Solo el reloj. Y el celular. Y la cartera. Y la dignidad, pero esa venía en la cartera.
**BETO:** *(abrazándolo en el pasillo de los baños)* Te lo dije. Pero te lo digo con cariño. ¿Cuánto traía?
**CARMELO:** …Un poco.
**BETO:** Eso no importa. Importa cuánto dejaste en el banco. ¿Dejaste?
**CARMELO:** Casi todo.
**BETO:** Entonces no estás tan jodido. Ese fue el examen. *(le da el teléfono)* Llama a quien tengas que llamar.
**CARMELO:** No me sé ningún número de memoria.
**BETO:** Normal. Tienes la cabeza llena de nombres y el celular lleno de números. Pregúntale a tu corazón y a tu respaldo.
*(Si hizo respaldo: **recupera los contactos**. Si no: pide el número de Cami a Cami, el de Dalia por otro medio, y descubre quién le contesta primero.)*

## §D · La madrugada de castigo con Cami, y la Serpiente descubierta
### D1 · La madrugada de castigo (el premio de consolación; noches forzosas hasta las 11 p. m., Cami sale a las 2 a. m.)
> Aparece en la 1.ª noche forzosa si AFI_CAMI ≥ 15, y se repite en versión corta las otras noches. **Las noches forzosas se extienden hasta las 11 p. m. y Cami se queda a "apoyar" hasta la medianoche.** Premio: AFI_CAMI +2 por noche.
**NARRADOR:** 11:20 p. m. El piso, vacío. Los monitores, encendidos como peceras. Cami llega con dos cafés y los lentes torcidos.
**CAMI:** Escuché que te mandaron a "reposición de productividad". Qué nombre tan bonito para una condena.
**CARMELO:** Cinco noches. Sin paga.
**CAMI:** *(se sienta en su silla, al revés)* Pues yo vengo a hacerte la noche menos mala. *(le pasa un café)* Sin azúcar. Para que te acostumbres a lo amargo.
**CARMELO:** Gracias, Rojas.
**CAMI:** *(sin voltear)* Oye, ¿sabes qué? Yo nunca jugué la Serpiente de verdad hasta que tú me la mostraste. Antes me parecía una pérdida de tiempo.
**CARMELO:** ¿Y ahora?
**CAMI:** Ahora me parece una pérdida de tiempo que me gusta. *(abre la pantalla)* Mira. Mi récord: 318. Ya sé que es poco. Pero es mío.
**NARRADOR:** Los dos se quedan jugando por turnos, en silencio, mientras el reloj de la pared marca la medianoche. Al fondo, el cuarto de Barrera apagado, y una luz que no es de ningún monitor.
**CAMI (bajito):** Gracias por no delatarme.
**CARMELO:** Gracias por no soplarme.
**NARRADOR:** *(Si Cami ya es ETAPA 3, además: se queda dormida un segundo sobre su hombro; él no se mueve para no despertarla.)*

### D2 · 2.ª descubierta (Acta administrativa 1) · ya escrita en 13 SP3
*(Variante: si Beto cubrió la ronda y lo descubren a él también: **BARRERA:** "Cuevas, usted también. Acta uno.")* **BETO:** *(a Carmelo, bajito)* Un día les cobro la apuesta con intereses.

### D3 · 3.ª descubierta (Acta 2 y suspensión de bono)
**BARRERA:** *(sin gritar, que es peor)* Montes de Oca. Acta administrativa número dos.
**CARMELO:** Licenciado, ¿es necesario?
**BARRERA:** Lo es. *(le entrega el papel)* Además, suspendo su bono de $300 por dos quincenas. Es una "oportunidad de mejora financiera".
**NARRADOR:** El Dandy firma. El papel dice "reincidencia en conducta lúdica". Es la segunda vez que un documento lo describe como poeta.
**CARMELO (para sí):** Tres actas más y me llamarán "novelista".

### D4 · 4.ª descubierta (Acta 3, último aviso)
**BARRERA:** Montes de Oca. Esta es el Acta número tres. *(se sienta; por primera vez en la escena, se sienta)* Mire. No le voy a decir que lo siento. Lo siento, pero no lo voy a decir.
**CARMELO:** ¿Qué significa?
**BARRERA:** Que en la próxima revisión, usted… *(se corrige)* Que la empresa tendrá que tomar una decisión. *(deja la hoja en la mesa)* Yo le pedí que **no comiera tan rápido**.
**NARRADOR:** ACTA_3 = sí. **DESPEDIDO automático en la siguiente revisión.** *(Si ya pasaron las dos revisiones: suspensión sin sueldo de 1 quincena.)*

### D5 · SP6 · El récord de Barrera (Día 81): opciones B y C, y el reto de A
- **(A) Confesar y felicitar [BARRERA_CONF +20, ACTAS −1]**
  **CARMELO:** Es un récord impresionante, licenciado.
  **BARRERA:** *(suave, sentándose)* Once años. *(pausa)* ¿Juega usted?
  **CARMELO:** Algo. Cuando no me ven.
  **BARRERA:** *(le acerca el teclado)* Entonces vamos a ver cuántos cuadros mide su serpiente.
  *(Reto: la serpiente de Carmelo midió N cuadros. Si **no se deja ganar** o si pierde con elegancia: +10 más.)*
  **BARRERA (al final, cuando Carmelo llega a N):** *(mira la pantalla)* Mala técnica en la pared. Pero buen carácter. *(le sirve un tamal)*
  **NARRADOR:** Tregua de Navidad: ACTAS −1.
- **(B) Mentir [MENT +1; BARRERA_CONF −5]**
  **CARMELO:** Buscaba un corrector, licenciado.
  **BARRERA:** *(mirando el monitor)* ¿En mi oficina? *(sonríe, frío)* Ese es el tipo de excusa que yo usaría. Anote: mala técnica.
  *(No lo castiga: es peor. Se queda con la incomodidad de haber sido visto sin nada que decir.)*
- **(C) Delatarlo en el chat del piso [BARRERA_CONF −40, REP −10]**
  **CARMELO:** *(escribe: "El récord de Barrera es 1,248")*
  **NARRADOR:** Treinta cubículos reciben el mensaje. Los celulares suenan en cascada. Barrera sale de su oficina con un tamal en la mano y la cara de quien acaba de perder una Navidad.
  **BARRERA:** *(en voz baja)* Yo no le hice nada, Montes de Oca.
  **BETO y CAMI:** *(sin hablar, lo miran con asco)*
  *(Nunca recomendado. Si BARRERA_CONF ya era ≥ 60, la carta se pierde.)*

### D6 · SP7 · Cierre de la serpiente
*(Variantes por N, el largo de la serpiente de Carmelo = MENT_HISTORICO:)*
- **N = 0:** "No jugaste nunca. La de Barrera sigue sola: 1,248." *(Y, en un cuadro aparte: "Qué raro: un dandy sin culebra.")*
- **N entre 1 y 5:** "Tu serpiente midió **N** cuadros. La de Barrera, 1,248. Todos empezamos chiquitos."
- **N ≥ 6:** "Tu serpiente midió **N** cuadros. Se muerde la cola. La de Barrera, 1,248."

## §E · Barrera: sus respuestas (BA3, BA4, BA5, BA7, BA9, BA11), SC1 y la señal de confianza
### BA3 · Retroalimentación (respuestas de Barrera)
- **(A) "Gracias, licenciado."** **BARRERA:** De nada. Ese es el espíritu. *(anota algo; REP +1, BARRERA_CONF +3)*
- **(B) "Le propongo reducir el TPL, pero no el trato."** **BARRERA:** *(levanta las cejas)* Interesante. Muy interesante. Tráigame un borrador. *(REP +2)*
- **(C) "Mi saco no entra en la métrica."** **BARRERA:** *(pausa; el bolígrafo se detiene a medio golpe)* Tampoco entra en el presupuesto. *(REP −2, BARRERA_CONF −5; Beto casi se atraganta con su café)*

### BA4 · El folleto (respuestas)
- **(A) Aceptar:** **BARRERA:** ¡Excelente! Su rostro dará mucha visibilidad. *(REP +5, ESTILO +2)*
- **(B) Negarse:** **BARRERA:** *(sin mirarlo)* Anotado. El folleto se hará con otro rostro. *(REP −2)*
- **(C) Negociar bono:** **BARRERA:** *(50 %)* Trescientos pesos extra. Solo por esta vez. *(50 %)* **BARRERA:** La "imagen" es un compromiso, no un servicio.

### BA5 · Salir temprano (respuestas)
- **(A) Verdad ("tengo una cita"):** **BARRERA:** *(se queda callado)* …Respeto la honestidad. *(REP −1, BARRERA_CONF +2)* Salga a las 17:30.
- **(B) Mentira ("mi tía está enferma"):** **BARRERA:** Lo lamento. Dele mis saludos. *(MENT +1; si Tía Lupe llama al piso para saludar: **BARRERA:** "Su tía parece muy saludable, Montes de Oca." REP −10)*
- **(C) Salirse sin permiso:** **BARRERA (al día siguiente):** Ayer a las 17:30 su silla estaba vacía. *(REP −5, ANIMO −3)*

### BA7 · Pedir aumento (Día 36, respuestas)
- **(A) Aceptar el reconocimiento:** **BARRERA:** Excelente actitud. *(REP +2; Beto: "¿Cuánto es el reconocimiento?" "Intangible.")*
- **(B) "El intangible no paga la renta":** **BARRERA:** *(un segundo largo)* Me gusta la franqueza. No cambia el presupuesto. *(REP −3, BARRERA_CONF +5)*
- **(C) Amenazar con renunciar:** *(30 %)* **BARRERA:** *(suspirando)* Trescientos pesos. No vuelva a hacerlo. *(70 %)* **BARRERA:** Las puertas son anchas, Montes de Oca. *(REP −10)*

### BA9 · Horas extra (respuestas)
- **(A) Aceptar:** **BARRERA:** El equipo se lo agradece. *(+$350 por bloque, REP +4, ENERGIA −20)*
- **(B) Rechazar:** **BARRERA:** Entiendo. *(sin expresión)* *(REP −1)*
- **(C) "Si me paga el taxi":** *(50 %)* **BARRERA:** Ciento cincuenta. *(50 %)* **BARRERA:** No es una cadena de favores. *(REP −2)*

### BA11 · Barrera humano (Día 66, respuestas)
- **(A) Honestidad ("mi papá es sastre y mi mamá murió"):** **BARRERA:** *(deja el tenedor)* Mi mamá murió cuando yo tenía veinte. Me dejó un reloj de plástico que digo que es titanio. *(pausa)* Mi miedo es que el sistema automático me haga un "oportunidad de mejora". *(BARRERA_CONF +15; REP +3)*
- **(B) Pose ("parte de mi imagen profesional"):** **BARRERA:** Claro. *(vuelve a la sopa)* Es una buena estrategia. *(BARRERA_CONF 0)*
- **(C) Burla ("algunos jefes se visten con pósters"):** **BARRERA:** *(un silencio largo)* Buenas noches, Montes de Oca. *(BARRERA_CONF −10)*

### SC1 · Don Anselmo, cliente insatisfecho (reescrita)
**CARMELO (voz de terciopelo):** Línea Directa Servicios, le atiende Carmelo. ¿En qué puedo ayudarle?
**DON ANSELMO:** Joven, quería hacer una queja.
**CARMELO:** Con todo gusto. ¿De qué se trata?
**DON ANSELMO:** Es por mi hijo. Este domingo no me llamó.
**CARMELO:** *(silencio)* …Papá.
**DON ANSELMO:** Mira, qué voz tan elegante. Es la voz de tu mamá cuando contestaba el teléfono de la sastrería. *(tose)* ¿Estás comiendo bien, Carmelo?
**CARMELO:** Sí, papá. *(pausa)* No. Más o menos.
**DON ANSELMO:** Entonces ven a la sastrería un día y te preparo algo.
**NARRADOR:** Barrera pasa por el pasillo. La llamada es de 11 minutos. El TPL, de luto.
- **(A) Seguir hablando, aunque sea Malo** → ANIMO +5, REP −3. **CARMELO:** Voy el domingo. *(Pista; PAPA_AYUDA +0.)*
- **(B) "Papá, estoy en el trabajo; te llamo luego."** → MENT +1, culpa persistente. **DON ANSELMO:** Claro, hijo. Anda. *(cuelga; el teléfono del piso queda un rato en el aire)* **CARMELO:** *(para sí)* Me dijo "hijo". Una vez.
*(La frase "Nomás quería oírte la voz" se reserva para D7.)*

### La señal de la confianza (BARRERA_CONF cruza 50)
**BARRERA (junto a su escritorio, sin mirarlo):** Montes de Oca… *(pausa)* Usted me cae menos mal. *(Es la señal visible para el jugador. Si BARRERA_CONF llega a 60: carta de recomendación el Día 74.)*

## §F · Romance: invitación, "esperemos", "hoy no", insistir, cuidado y "mañana siguiente"
> Tono: respeto, elipsis, humor sin burlarse del cuerpo ni de la persona. Ver [[juego-citas/docs/historia/14-romance-e-intimidad|14]].

### F1 · La invitación (tres tonos; ejemplo con Valeria)
**VALERIA:** *(con las llaves en la mano, en el lobby)* ¿Subes? Sin compromiso. Con compromiso, también.
- **(A) Respetuoso [CUIDADO]:** **CARMELO:** Solo si tú quieres. Y podemos parar cuando digas. **VALERIA:** Eso fue mejor que cualquier traje. *(AFI +2)*
- **(B) Bromista [NEUTRO]:** **CARMELO:** Siempre y cuando prometas no calificarme en una escala del uno al cinco. **VALERIA:** *(aguantando la risa)* Es del uno al diez. *(AFI +1)*
- **(C) Tímido [NEUTRO]:** **CARMELO:** Es que… no sé si… **VALERIA:** Carmelo. *(le toma la mano)* Respira. Subimos y vemos.

### F2 · "Esperemos" (cuando la chica estaba nerviosa)
**LILA:** *(con las manos en el regazo)* No sé si estoy lista.
**CARMELO:** Esperemos. Yo me quedo a ver una película contigo.
**LILA:** …¿Neta?
**CARMELO:** Neta.
**LILA:** *(se acomoda a su lado)* Gracias. *(AFI +3 por el respeto; si la chica no estaba nerviosa, no hay efecto)*

### F3 · "Hoy no" y respetarlo [AFI +3; reintento en 7 días]
**DALIA:** *(sentada en el taburete, sin mirarlo)* Hoy no.
**CARMELO:** Está bien. *(pausa)* ¿Quieres que me quede un rato o que me vaya?
**DALIA:** Un rato. Pero con ropa.
**CARMELO:** *(riendo, y ella también)* Con ropa.
**NARRADOR:** El Dandy se queda en el taburete a ver cómo ella dibuja un bigote en una servilleta. No pasa nada. Pasa todo.

### F4 · Insistir (la primera vez: PRESION_x = sí; AFI −15; 14 días de bloqueo)
**LILA:** *(bajito)* Hoy no, de verdad.
**CARMELO:** Es que pensé que… ¿Seguro? Si quieres, podemos…
**LILA:** *(se pone de pie)* Dije que no. *(no lo mira)* Me voy a casa.
**NARRADOR:** El cárdigan pastel se va con ella. El cuarto queda con un tinaco y un foco amarillo.
**BETO (más tarde):** Esto no te lo voy a perdonar rápido, Melo. Un caballero respeta un "no" a la primera.
*(Segunda vez, tras PRESION: **CERRADA_x = sí**; la ruta se cierra. Si la elige en D18, final Malo (Frío).)*

### F5 · Cuidado por embriaguez (≥ 3 rondas; la escena íntima no ocurre) [AFI +5]
**NARRADOR:** Garibaldi, 1:30 a. m. Rosy canta "Mi ciudad" sobre una mesa y el mariachi la aplaude. Se baja. Se tambalea.
**ROSY:** *(riendo, con la voz pastosa)* Llévame a tu casa.
**CARMELO:** Te llevo a la tuya. Ahorita. En taxi de app.
**ROSY:** ¿No quieres…?
**CARMELO:** Quiero que mañana te acuerdes de todo. *(le pone su saco en los hombros)*
**ROSY:** *(mirándolo, ya más sobria de golpe)* …Eso fue lo más galán que te he visto hacer.
**BETO (mensaje al día siguiente):** "Eso sí es ser caballero."
*(Misma estructura con Dalia en la Roma y con Valeria, que no toma en cita; Lila y Cami casi no beben.)*

### F6 · La mañana siguiente: opciones A, B y C (la D, a Beto, está en 14)
- **(A) Cuidado:** **CARMELO:** Hay café en la cocineta. Y yo no tengo nada que hacer hasta las diez. → INTIM = CUIDADO, AFI +10
  **CHICA:** *(sonriendo)* Quédate.
- **(B) Neutra:** **CARMELO:** Tengo que irme a trabajar, pero te escribo. → INTIM = NEUTRA, AFI +3
  **CHICA:** Ok. Y escribe de verdad.
- **(C) Fría:** *(sale corriendo; deja la puerta abierta)* → INTIM = FRIA, AFI −15, MENT +1 si inventa una excusa
  **CHICA (al celular, sola):** Pues sí. Me quedé con la puerta abierta.

## §G · Beto: la consulta, el cumpleaños de Dieguito, las lágrimas y la corbata
### G1 · B8 · La consulta de don Reyes (Día 45, siempre ocurre; tres variantes)
**NARRADOR:** Sala de espera de una clínica del Centro. Don Reyes con el pie vendado. Beto, con la carpeta de estudios.
- **Variante 1 · DB1-A o BETO_DEUDA = 0 antes del Día 40 (deuda saldada):**
  **DON REYES:** Joven Carmelo, ¡usted por aquí! *(a Beto)* Pensé que me traías a un abogado.
  **BETO:** Viene de acompañante, apá. *(a Carmelo, bajito)* Ya sé que no era necesario. Gracias.
  **CARMELO:** *(entregando algo)* El pañuelo de tu mamá. Lo traje por si hace falta limpiar algo.
  *(Si pagó antes del Día 40: Beto le regala el pañuelo bordado "C. M." (ANIMO +2).)*
- **Variante 2 · DB1-D (lo acompaña; deuda se cancela hoy):**
  **DON REYES:** ¿Y usted, joven, de qué trabaja?
  **CARMELO:** De… atención a clientes, señor.
  **DON REYES:** ¡Ah, qué bueno! Yo atendí clientes treinta años, nomás que con volante.
  **NARRADOR:** Carmelo sostiene la carpeta de estudios de un hombre que ya lo trata de hijo. Tiene el celular en silencio y el saco arrugado. No lo nota. *(BETO_CONF +15; BETO_DEUDA = 0.)*
- **Variante 3 · BETO_DEUDA > 0 (abierta):**
  **BETO:** *(sin mirarlo)* Ya lo cubrí. Con una tanda adelantada. No pasa nada.
  **CARMELO:** Beto, yo…
  **BETO:** No me digas "ahorita lo resuelvo". *(BETO_CONF −10 si Carmelo no se había enterado.)*

### G2 · El cumpleaños de Dieguito (Día 69, sábado): la prueba de la amistad
> Beto **necesita algo** de Carmelo, y le cuesta pedirlo. Si Carmelo tiene una cita ese día, tiene que elegir.
**BETO (mensaje):** "Melo, el sábado es el cumple de Dieguito. Cuatro años. No tengo con quién cubrir a mi papá en el hospital si me voy a la fiesta. ¿Puedes…? Si tienes cita, no pasa nada."
- **(A) Ir al cumpleaños [BETO_CONF +10; la cita se cancela con aviso: AFI −2]**
  **CARMELO:** Voy. Llevo el pañuelo. *(Se pasa la tarde con una piñata y don Reyes en el hospital; llega a casa oliendo a mole.)*
  **DIEGUITO:** ¡Tío Melo, mira! ¡Me regalaron un gato!
  **BETO:** *(en voz baja)* Un caballero no deja a su amigo solo con el pastel.
- **(B) Ir tarde, a la hora del pastel [BETO_CONF +3; AFI −1]**
  **BETO:** Llegaste. Qué bueno. *(no pregunta por la cita)*
- **(C) Mandar un regalo y excusa [BETO_CONF −5]**
  **BETO:** Gracias, Melo. *(pausa)* Está bien. *(lo escribe con un punto)*
- **(D) Decir que sí y no llegar [BETO_CONF −15; MENT +1]**
  **BETO (sin enojo, con una tristeza muy tranquila):** Dieguito preguntó por ti.

### G3 · Una de las tres veces que Beto lo ha visto llorar (la que vemos)
> Se activa tras D7-C (colgó a su padre) o tras el despido. Regla 10 del Dandy: "nunca dejes ver que sufres".
**NARRADOR:** Azotea de la Narvarte, 11 p. m. El tinaco "Jacinto" gotea. Beto llegó con un six de refrescos y una bolsa de tamales.
**BETO:** No pregunto nada. Nomás vengo a comer.
**CARMELO:** *(de espaldas)* Colgué a mi papá, Beto. Colgué a mi papá porque estaba "en el trabajo".
**BETO:** Aja.
**CARMELO:** Él tosió. Y yo colgué.
**NARRADOR:** El Dandy se sienta en el piso (la Regla 7, rota por tercera vez). El saco queda arrugado a su lado. Llora sin ruido, como lloran quienes se enseñaron a llorar en la cocina.
**BETO:** *(sin mirarlo, pasándole un tamal)* No te lo voy a contar a nadie. Pero tampoco te voy a decir que no pasa nada. Sí pasa. Y se arregla.
**CARMELO:** ¿Cómo?
**BETO:** Llamándolo mañana. Y diciéndole que no tenías nada importante.

### G4 · La corbata de don Anselmo (empeño por orgullo o por ayudar)
> Carmelo conserva una corbata de su padre (la que usó en el entierro de doña Amparo). Si el termómetro está en Naranja o Rojo y BETO_CONF es bajo, el jugador puede **empeñarla** en la Casa de Empeño Santa Brígida ($500, 15 % mensual).
**DEPENDIENTE:** ¿De seda? Pasa. *(la mira)* Aquí pone "A. M." ¿Es suya?
**CARMELO:** Es de mi papá.
**DEPENDIENTE:** Entonces es para cuando se ofrezca.
- **(A) Empeñarla [+$500 efectivo, ANIMO −10; 30 días para recuperarla]** *(Regla 5 y regla del orgullo rotas a la vez.)*
  *(Si no la recupera: la pierde; PAPA_AYUDA −1 si don Anselmo lo nota.)*
  *(Si la recupera antes del Día 85: Final del Sastre incluye una línea: "Llevaba la corbata de su padre, la que había empeñado y recuperado." Y **DON ANSELMO:** "Esa corbata fue la de tu madre. Nunca se vende." Una lección dura y tierna.)*
- **(B) No empeñarla [sin cambio]**
  **CARMELO:** No. Hay cosas que no se venden.
  **NARRADOR:** Guarda la corbata en el bolsillo interior. La Regla 5 sigue sin perdón, pero la 12 (la que no dice nadie) se queda donde estaba.

## §H · Las ofertas y los cameos que faltaban (SC3, Yamero, tanda, SC4, SC5, SC7, SC8)
> Entradas de los caminos a la Ruina ([[juego-citas/docs/historia/05-finales|05 §2]]). Cada decisión tiene **tres opciones: rechazar / "solo por curiosidad" / aceptar**. Carmelo escribe estos guiones en el trabajo y los reconoce en el aire. Cifras de referencia ([[juego-citas/docs/historia/10-economia-y-deudas|10]]); balance: jugabilidad.

### H1 · SC3 · La oferta de Zafiro Contigo (Día 21, lunes, 14:20, en la comida)
**NARRADOR:** El celular vibra junto al plato. Número desconocido.
**VOZ (Financiera Zafiro):** Buenas tardes, le habla Karen de Financiera Zafiro. Le informo que su llamada puede ser monitoreada para fines de calidad.
**CARMELO:** *(para sí)* Esa es del manual.
**KAREN:** Por ser un cliente distinguido, tenemos para usted un aumento de límite de doce mil a dieciocho mil pesos, sin costo y sin trámite. ¿Le interesa?
**BETO (con la boca llena):** ¿Quién es?
**CARMELO:** *(tapando la bocina)* El cobrador de mi yo del futuro.
- **(A) Rechazar [sin cambio; ANIMO +2]**
  **CARMELO:** Gracias, Karen. No necesito más límite. Necesito pagar el que ya tengo.
  **KAREN:** *(pausa humana)* …Qué bien. Anoto que no desea el servicio. Que tenga buen provecho.
  **BETO:** Eso es lo más inteligente que has dicho desde que compraste el traje.
- **(B) "Solo por curiosidad" [sin deuda; la oferta vuelve el Día 36 por mensaje]**
  **CARMELO:** Solo por curiosidad: ¿cuánto es la tasa si no pago el total?
  **KAREN:** Cuatro punto cinco por ciento mensual sobre el saldo, que es un cincuenta y cuatro anual.
  **CARMELO:** Ajá. Y "sin costo"…
  **KAREN:** Es sin costo de apertura, joven. Lo otro cuesta lo que cuesta.
  **BETO:** Te dije que no preguntaras. Ya te están guardando en una lista.
  *(Efecto: aprende la tasa real; la oferta reaparece el Día 36 como mensaje de texto.)*
- **(C) Aceptar [LIMITE_ZAFIRO $18,000; MENT 0; se vuelve más fácil gastar y más caro salir]**
  **CARMELO:** Sí… acépteme el aumento.
  **KAREN:** ¡Excelente! Le confirmo que se aplicó. Que tenga un buen día, señor Montes de Oca.
  **BETO:** ¿Tú no escribes estos guiones?
  **CARMELO:** Precisamente por eso sé que los que dicen "sin costo" son los que más cuestan.
  **BETO:** …Entonces, ¿por qué dijiste que sí?
  **CARMELO:** Porque en el guion yo siempre sé qué pasa después. En la vida no.
  *(Efecto: habilita el camino de la condición (d) de Ruina.)*

### H2 · La oferta de Yamero (desde el Día 22, 22:47)
**NARRADOR:** Martes, 22:47. Carmelo, en su cuarto de la Narvarte, mira el techo. El celular se ilumina: **Yamero Crédito Express: "¡Carmelo, ya merito! Tiene un crédito preaprobado de hasta $8,000. Sin aval. Sin papeleo. Ya merito."**
**CARMELO:** Ya merito. Es el nombre del producto y de mi destino.
- **(A) Ignorar [sin cambio]** Borra el mensaje. Yamero insiste una vez más el Día 37, con una cifra mayor: "$10,000, ya merito". *(Sin efecto si no contesta.)*
- **(B) "Solo por curiosidad" [sin deuda; ANIMO −2]** Abre el simulador.
  **NARRADOR:** El simulador pregunta cuánto necesita. Carmelo teclea $5,000 y lee: "Pagarás $7,750 en 6 cuotas de $1,292".
  **CARMELO:** Cinco mil me cuestan siete mil setecientos cincuenta. Es el único sastre que me hace un traje a precio de salón de moda.
  **NARRADOR:** Cierra la aplicación. La cuenta, en el techo, sigue ahí.
  *(Efecto: aprende que el interés es ×1.55; el mensaje se repite una vez.)*
- **(C) Aceptar [DEUDA_YAMERO; elige el monto; depósito a BANCO al instante]**
  | Monto | Total a pagar | Cuotas |
  |---|---|---|
  | $2,000 | $3,100 | 4 quincenas |
  | $5,000 | $7,750 | 6 cuotas ($1,292 × 5 y $1,290) |
  | $8,000 | $12,400 | 8 cuotas ($1,550) |
  **CARMELO:** *(tecleando)* Tres mil… mejor cinco… ya que estamos.
  **YAMERO (mensaje):** ¡Felicidades, Carmelo! Tu dinero ya está en tu cuenta. ¡Gracias por confiar en nosotros!
  **NARRADOR:** El dinero llega a las 22:49. La primera cuota, con la quincena. Dos cuotas vencidas y el cobrador va al call center (REP −10).
  *(Si lo usa para pagar a Beto: BETO_CONF −5. Efecto: habilita el camino de la condición (d) de Ruina.)*

### H3 · La tanda de Beto (Día 29, en la comida de la quincena)
**BETO:** Oye, Melo. Si debes más de lo que ganas en una quincena, ya no es un traje; es una cárcel con corbata. Mi mamá arma una tanda de cinco: tú pones trescientos cada quincena y cobras mil quinientos cuando te toque. El turno no importa: cobras lo mismo; nomás cambia cuándo.
**CARMELO:** ¿Y por qué me la ofreces a mí?
**BETO:** Porque eres el único que conozco que se gasta la quincena antes de cobrarla.
- **(A) Rechazar [TANDA = no; BETO_CONF 0]**
  **CARMELO:** Gracias, Beto. Prefiero hacerlo solo.
  **BETO:** Ya lo sé. Pero la oferta se queda en la mesa.
- **(B) "Solo por curiosidad" [TANDA = no, pero queda abierta hasta el Día 44]**
  **CARMELO:** ¿Y si me toca el último turno?
  **BETO:** Cobras lo mismo. Nomás que más tarde. *(Sonríe.)* Piénsalo hasta la próxima quincena; después ya no hay lugar.
  *(Si no responde antes del Día 44, la tanda se cierra.)*
- **(C) Aceptar [TANDA = sí; DINERO −$300 por quincena; BETO_CONF +5; elige turno 1.º a 5.º]**
  **CARMELO:** Cuenta conmigo. Y tráeme la lista de las vecinas, no vaya a ser que me toque pagar y no cobrar.
  **BETO:** *(escribe en una servilleta)* Doña Mari lleva las cuentas con lápiz de ceja. No hay engaño.
  *(Cobro: $1,500 en su turno; en 5 quincenas aporta $1,500 y recupera $1,500. Es ahorro forzoso sin interés y baja la probabilidad de caer en los casos (b) y (d) de Ruina.)*

### H4 · SC4 · Soto llama al celular durante el turno (variable)
Es la escena de la cobranza: ver §A (las cuatro respuestas). Si Carmelo contesta en el piso, Barrera dice "¿Es personal?" (REP −3).

### H5 · SC5 · Tía Lupe llama al piso (Día 38, jueves)
**RECEPCIONISTA (por el intercomunicador):** Montes de Oca, una señora en la línea tres dice que es su tía.
**TÍA LUPE:** Carmelito, quería saludar a mi sobrino. ¿Ya comiste? ¿Cómo te va con las muchachas?
*(Si MENT ≥ 4 o GHOST ≥ 3: **TÍA LUPE:** Y mira, te tengo una muchacha muy trabajadora. Este domingo, a las dos. No me hagas quedar mal con ella. — Es la pista de la cita a ciegas del Día 41.)*
- **(A) Honesto:** "Tía, estoy en el trabajo; hoy te llamo en la noche." → sin efecto; ANIMO +1.
- **(B) Seguirle la corriente:** "Aquí andamos, tía, con mucha chamba." → si en BA5 dijo "mi tía está enferma", Barrera pasa por el pasillo: **BARRERA:** ¿No estaba enferma su tía? *(REP −10, MENT +0 porque ya estaba contada.)* Si no hubo esa mentira, no pasa nada.
- **(C) Mentir:** "Tía, se equivocó de número." → MENT +1, ANIMO −3 (la tía llora al teléfono: "ay, Dios, ya ni mi sobrino me contesta").

### H6 · SC7 · El padre de Valeria llama por un cargo (Día 61, viernes)
**SR. IBARRA:** Buenas tardes. Tengo un cargo que no reconozco y quiero que me lo expliquen con claridad.
**CARMELO:** Con gusto, señor Ibarra. ¿Me puede dar su número de cuenta?
**NARRADOR:** El cargo es de un restaurante de Lomas. Carmelo reconoce el nombre del lugar: ahí cenó con Valeria.
- **(A) Empatía:** "Debe ser desconcertante ver un cargo que no reconoce. Vamos a revisarlo." → Bueno. El cargo es de su hija; el señor lo entiende y cuelga con un "gracias, joven, tiene buena voz". *(Si ya cenó en Lomas: pista para D14b de Valeria; AFI +2.)*
- **(P) Protocolo:** "Para investigar, necesito que usted reconozca la cuenta." → Regular.
- **(I) Ingenio:** "Los cargos misteriosos suelen ser de gente que cenó bien." → Malo si el señor ya sospecha de su hija; Nancy lo anota.
*(Si la cena de Lomas se dio con la mentira de D9: el señor dice "mi hija cenó con un inversionista"; Carmelo se queda con el teléfono en la mano. MENT sin cambio; es pista, no mentira nueva.)*

### H7 · SC8 · Rosy olvidó la contraseña del banco (Día 70, lunes)
**ROSY (por la línea):** Buenas tardes, joven. Necesito recuperar mi contraseña del banco. Mi nombre es Rosy Valdés.
**CARMELO:** *(para sí)* Esa voz la reconoce hasta el eco.
- **(A) Profesional:** "Con gusto la ayudo, señora. ¿Me confirma su fecha de nacimiento?" → Regular; Rosy se ríe al final: "Qué serio, Dandy." *(AFI +2.)*
- **(B) Cómplice:** "Rosy, dime qué canción tenías de clave." → Bueno para la cuenta, malo para el expediente: Nancy anota que la conoce (REP −3); AFI_ROSY +4.
- **(C) Cantar:** tararea la melodía de su demo. → Rosy lo reconoce: "¡Eres tú!" Bueno. AFI +5, REP −3 (Nancy).
*(Si ACTIVA_ROSY = no: Rosy es solo una cliente que le cae bien, sin efecto en AFI.)*

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/historia/_indice|historia]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

