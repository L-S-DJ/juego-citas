---
tipo: nota
proyecto: juego-citas
actualizado: 2026-11-30
descripcion: Evento aleatorio de asaltos: probabilidad por zona, opciones, pérdidas (efectivo, teléfono, tarjetas), ánimo, recuperación y escenas. Borrador v0.5.
---
# 11 · Asaltos (evento aleatorio) · BORRADOR, NO APROBADO (v0.5)

> Cifras = referencia narrativa; el balance real lo fija jugabilidad. **Sin violencia gráfica**: el asalto es un golpe de comedia amarga y de aprendizaje, no un espectáculo. **No se estigmatizan colonias ni barrios**: los asaltos son fricción de juego, pueden ocurrir en cualquier zona y la probabilidad refleja multitudes, hora y ostentación, no el carácter de la gente del lugar. Economía en [[juego-citas/docs/historia/10-economia-y-deudas|10]].

## 1. Para qué sirve (diseño)
- **Obliga a administrar** EFECTIVO vs BANCO: lo que está en el banco está **a salvo**; lo que carga en la cartera se puede perder.
- Castiga la **ostentación** (reloj dorado a la vista, fajo de billetes, celular en la mano) y premia la prevención (depositar, no sacar el celular, ir acompañado).
- Es **cómico antes de ser trágico**: el ladrón se lleva el reloj "de oro" y descubre que es de fantasía; el Dandy pierde el pañuelo antes que el celular.
- Tiene **consecuencias en cadena**: dinero, teléfono, tarjetas, ánimo y romance (mensajes sin responder).

## 2. Reglas generales
- Se tira el evento **al entrar a una zona en un bloque de tiempo** (mañana, tarde o noche), cada vez que el jugador va allí.
- **Enfriamiento:** no más de 1 asalto cada **7 días**. **Tope: 3 por partida.** El cuarto "intento" se resuelve como casi-asalto (no pasa nada; susto y chiste).
- **Casi-asalto guiado** (Días 5–9, Metro Chapultepec, noche): un carterista intenta robarle y falla porque Beto le advirtió ("pega la cartera al cuerpo, güey"). Sirve de tutorial y no cuenta para el tope.
- **Piso 0 %, tope 35 %** de probabilidad por tirada.
- **Casi-asalto del tutorial:** escrito en [[juego-citas/docs/historia/15-escenas-pendientes|15 §C1]].

## 3. Probabilidad por zona (referencia)
| Zona | Día | Noche | Notas |
|---|---|---|---|
| **Plaza Garibaldi** | 5 % | **12 %** | Multitud, ostentación, cajeros callejeros |
| **Centro Histórico** (Madero, Zócalo, República de Uruguay) | 6 % | **14 %** | Mucha gente, turistas, vendedores |
| **Alameda Central** | 8 % | 10 % | Cruce de caminos, distracción |
| **Metro en hora pico** (Insurgentes, Chapultepec, Zapata, Balderas) | **6 %** | 5 % | Carteristas, empujones |
| **Ciudad Universitaria** (alrededores del Estadio, caminos largos) | 3 % | **11 %** | Poca gente de madrugada |
| **Tianguis del Chopo** | 7 % | — | Multitud, objetos de valor |
| **Mercado de Medellín** (Roma Sur) | 4 % | — | Conocido; Chela lo protege |
| **Central de Abasto** | 10 % | — | Gran escala, mucha gente y efectivo |
| **Basílica de Guadalupe** (Día 72) | **8 %** | — | Multitud de peregrinos |
| **Xochimilco** (Embarcadero) | 3 % | — | Alto efectivo; baja delincuencia |
| **Mixquic y panteones** (D8) | 2 % | 4 % | Multitud de noche |
| **Coyoacán** | 3 % | 6 % | |
| **Roma y Condesa** | 3 % | 8 % | |
| **Narvarte** (su casa) | 3 % | 7 % | Calles conocidas, ojo con el cajero |
| **Nápoles** (call center) | 2 % | 5 % | |
| **Polanco, Lomas de Chapultepec** | 1 % | 3 % | Asalto físico raro; su riesgo es **el fraude de la cena** (clonación o cargos duplicados con tarjeta de crédito): **2 %** por cena en restaurante de zona rica, sin violencia (15 §C4). Cada clase social tiene su asalto: efectivo en la calle, tarjeta en el restaurante |
> Los porcentajes no son una afirmación sobre esas zonas: son parámetros del juego para generar "sustos" distribuidos. El texto del juego usa **mensajes neutrales** ("Hay mucha gente aquí; cuide su cartera") y evita adjetivos de peligro para colonias específicas.

## 4. Modificadores
| Factor | Modificador |
|---|---|
| Reloj dorado a la vista | +4 |
| ESTILO ≥ 70 (traje que "se nota") | +3 |
| Compra en efectivo en la calle (sacó billetes) | +5 |
| Retira efectivo en cajero callejero de noche | **+6** (y el cajero cobra comisión) |
| Camina mirando el celular | +3 |
| Va acompañado de una chica | −4 |
| Va con **Beto** en Centro o Garibaldi | −5 |
| Va con **Chela** en mercados o tianguis | **−8** ("aquí todos la conocen") |
| Va con Rosy en Garibaldi | −8 ("¡Conmigo no! Aquí me conocen") |
| Taxi de app en vez de Metro de noche | −3 |
| Lleva cinturón o bolsillo oculto (accesorio de $300) | −3 y la pérdida baja a 50 % |
| Lleva ≤ $100 en efectivo | La pérdida es mínima, pero la probabilidad no cambia (ver §6) |
| **Susto** (3 días tras un asalto) | −2 (más precavido) |

## 5. El evento paso a paso (flujo)
```mermaid
flowchart TD
    A[Entra a una zona] --> B{Tirada de asalto}
    B -- no --> Z[Sigue su día]
    B -- sí --> C[Escena: lo abordan]
    C --> D{Decisión}
    D -- A. Entregar con calma --> E[Pierde efectivo y quizá teléfono]
    D -- B. Esconder parte --> F{50 por ciento}
    D -- C. Hacerse el valiente --> G{10 por ciento, gag}
    D -- D. Pedir auxilio --> H{Hay gente?}
    F -- éxito --> I[Conserva la mitad]
    F -- fallo --> J[Pierde todo y ENERGIA]
    G -- éxito --> K[El ladrón huye, comedia]
    G -- fallo --> J
    H -- sí 50 por ciento --> L[Pierde 25 por ciento]
    H -- no --> J
    E --> M[Consecuencias]
    I --> M
    J --> M
    K --> M
    L --> M
    M --> N[Bloquear tarjetas, reponer teléfono, avisar a las chicas]
```

## 6. Opciones y resultados
| Opción | Qué pasa | Efecto |
|---|---|---|
| **A. Entregar con calma** | El ladrón recibe lo que traiga | Pierde **100 % del EFECTIVO** y, con 60 % de probabilidad, el **teléfono**; ENERGIA −5; ANIMO −15 |
| **B. Esconder parte** (billete doblado en el zapato) | 50 %: conserva la mitad del efectivo | Si falla: pierde todo, ENERGIA −15, ANIMO −25 |
| **C. Hacerse el valiente** ("Con todo respeto, no") | **10 %**, atado a un **gag no violento** (el mariachi desafina y el ladrón se distrae; 15 §C2): el ladrón se queda con las manos vacías | Si falla (90 %): pierde todo, **teléfono, reloj y pañuelo**, ENERGIA −30 (golpe leve), ANIMO −30 |
| **D. Pedir auxilio / correr** | En zonas con gente (mercado, tianguis, Garibaldi con mariachis): 50 % de que alguien intervenga y pierde solo el 25 % del efectivo. En CU de noche: 20 % | Si falla: igual que C pero sin valentía: ENERGIA −20, ANIMO −25 |

**Con una chica presente:**
| Reacción | Efecto |
|---|---|
| Se pone adelante de ella y entrega todo con calma | AFI +10 con ella; pérdida normal |
| Corre y la deja | AFI −20, MENT +1 por la excusa posterior |
| Hace el payaso con tono de dandy | Depende de la chica: Dalia ríe (+5), Lila se asusta (−10), Rosy se enoja (−15), Valeria lo congela (−10), Cami lo defiende y él la abraza (**+8**, valor único; ella dice "no hagas el payaso" y aun así se conmueve) |

## 7. Pérdidas (qué se lleva)
| Objeto | Se lleva | Notas |
|---|---|---|
| **EFECTIVO** | Todo el que traiga | **El BANCO está a salvo.** Lo guardado en la alcancía de casa también |
| **Teléfono** | 60 % si lo traía a la vista o en bolsillo exterior; 30 % si estaba en bolsillo interior | Estado **SIN_CEL** |
| **Cartera con tarjetas** | Casi siempre | Estado **SIN_TARJETA** |
| **Reloj dorado de fantasía** | Si lo trae a la vista | Chiste: el ladrón lo revisa y lo devuelve con cara de decepción (a veces) |
| **Pañuelo de bolsillo** | Frecuente | Rompe la **Regla 2 del Dandy** |
| **Zapatos** | Nunca | "Hay límites" |

## 8. Estados derivados
### SIN_CEL (sin teléfono)
- **Duración:** mínimo 1 día; típico 3 días hasta reponerlo.
- **Efectos:** los mensajes y llamadas **no se pueden ver ni contestar**. Cada **2 días** sin avisar a una chica, **GHOST +1** (se acumulan). Si Carmelo avisa (desde la PC del call center, con el teléfono de Beto, de Chela o de Tía Lupe, o por recado), **no suma GHOST**. Sin el **respaldo del teléfono**, **pierde el historial**: olvida detalles de lo que prometió y cada chica con promesas pendientes recibe **AFI −2** ("¿no te acuerdas de lo que me dijiste?").
- **Cómo repone el teléfono:**
| Opción | Costo | Efecto |
|---|---|---|
| **Teléfono nuevo en tienda** | $4,500 (puede pagarse con tarjeta Zafiro a seis meses, "sin interés solo en apariencia") | Recupera el servicio mañana |
| **Teléfono usado de tianguis** | $1,200 en **efectivo** | Barato; 30 % de que "salga fallón" (−ANIMO); **5 %**: ¡es el suyo! (gag opcional) |
| **Prestado** (Beto, Chela, Tía Lupe) | $0 | Solo llamadas; sin chats |
| **No lo repone** | $0 | Se queda incomunicado; Beto tiene que avisar a todas |
- **Respaldo del teléfono:** acción semanal gratuita. Con respaldo, repone **chats y contactos** al reponer el aparato.

### SIN_TARJETA (sin tarjetas)
- **Duración:** 3 días hábiles hasta que llegue la reposición.
- **Efecto:** no se puede retirar en cajero ni pagar con débito/crédito. Solo **efectivo**, que ya perdió. Es el momento de **pedir prestado a Beto** (hasta $300 sin interés) o a Chela.
- **Bloqueo:** **bloquear tarjetas** (una llamada de 1 minuto; Carmelo conoce el guion del call center). Si **no bloquea en 24 horas**: **cargos no reconocidos** hasta $3,500 en Zafiro. Se aclaran y se reversan a los **10 días** (comedia: Carmelo, que atendió a Valeria por un "cargo duplicado", debe ahora levantar su propia aclaración). Mientras tanto, esos cargos generan intereses.
- **Identificación:** si se llevó la identificación oficial, un trámite de **1 bloque** (en una oficina pública, sin nombre) para reponerla.

### SUSTO (3 días)
- ANIMO bajo; **no quiere ir de noche solo** a la zona del asalto. Si va: ANIMO −5 y +5 % de nuevo asalto.
- **Citas** en esa zona: AFI −1 (está nervioso).

## 9. Ánimo (ANIMO, 0–100, inicia en 70)
| Rango | Efecto |
|---|---|
| ≥ 60 | Normal |
| 30–59 | Opciones de "ingenio" en llamadas bloqueadas; AFI +0 en citas (−1 si es una cita nocturna) |
| < 30 | **Mal día**: llamadas con peor resultado; ENERGIA no se recupera completa; Beto lo manda a "descansar" |
Sube con: Serpiente (+5 por ronda), descanso, tacos con Beto (+3), citas buenas (+2 a +5), pagar deudas (+5). Baja con: asalto (−15 a −30), cobranza (−3 a −10), pelea con una chica (−5), mal día de llamadas (−3).

## 10. Escenas completas
### Escena A · Garibaldi, noche (con efectivo)
**NARRADOR:** Son las 11:40 p. m. en la Plaza Garibaldi. El mariachi toca "El rey". Carmelo trae el saco de siempre, el reloj dorado y $1,100 en efectivo para pagar tres canciones y los tacos de Rosy.
**TIPO (a su espalda, bajito):** Joven, no se asuste. Nomás necesito que me ayude con una cosita.
**CARMELO (sin voltear):** ¿Con qué se le ofrece?
**TIPO:** Con la cartera. Y el celular. Y ese reloj tan bonito.
**NARRADOR:** El Dandy contempla su plaza favorita con los ojos de quien ve su dinero caminar solo.
**Opciones:**
- **(A)** *"Tome. No me haga daño, por favor."* → entrega todo con calma.
- **(B)** *(billete doblado en el zapato)* "Es todo lo que traigo." → 50 %.
- **(C)** "Con todo respeto, no le voy a dar mi saco." → el tipo se queda sin saber qué decir (10 %, con el gag del mariachi); si falla: pierde todo.
- **(D)** *(grita; un mariachi desafina)* → a ver quién viene.
> Los desenlaces de **B, C y D** están escritos en [[juego-citas/docs/historia/15-escenas-pendientes|15 §C2]]. Las reacciones de las cinco chicas, en 15 §C5 (con Lila: le toma la mano y le pide que respire).
**Si A:** **TIPO:** Con permiso. *(revisa el reloj, lo mira, lo mira otra vez)* Joven… esto no es de oro. **CARMELO:** Es una inversión. **TIPO:** *(devolviéndoselo)* Pues invirtió mal.
**NARRADOR:** El tipo se va con la cartera, el efectivo y el pañuelo. Carmelo se queda con el reloj falso. La tragedia tiene un acento cómico.
**ROSY (llegando con un mariachi detrás):** ¿Qué pasó? ¿Dónde está tu cartera?
**CARMELO:** Se fue a cantar con otro.
**ROSY:** Tonto. *(lo abraza; su perfume huele a rosa y a trabajo)* Ven. Aquí se cuida a los que vienen conmigo. Te acompaño a bloquear las tarjetas.

### Escena B · CU, madrugada (con Cami)
**NARRADOR:** Las 2:30 a. m. Cami y Carmelo caminan hacia la parada tras su turno. Alrededor del Estadio Olímpico Universitario hay más árboles que gente.
**VOZ:** Ey. Prestado.
**CAMI (sin dejar de caminar):** Es mi celular y es de los viejos, no te va a gustar.
**VOZ:** Entonces dame el del señor.
**CARMELO:** *(se interpone entre los dos con el pañuelo en la mano)* Con todo respeto, no.
**CAMI (susurrando):** Güey, no hagas el payaso.
**NARRADOR:** El pañuelo vuela por el aire como un trapo de rendición. A cuarenta metros, un vigilante enciende una linterna.
**VOZ:** Ya valió.
**NARRADOR:** El ladrón corre. Carmelo se queda con el pañuelo y con Cami, que lo mira como se mira a un perro que ladró a un tren.
**CAMI:** ¿Qué te pasa?
**CARMELO:** Me falló el protocolo.
**CAMI:** (riendo, temblando) Eres un imbécil. Pero eres mi imbécil.
*(Si hizo esto: AFI_CAMI +8. El ladrón huye sin llevarse nada: no se pierde efectivo ni pañuelo. Corregida en 15 §C3.)*

### Escena C · Después, en el call center (con SIN_CEL) · **fusionada con B6 de 09; la escena única está en [[juego-citas/docs/historia/15-escenas-pendientes|15 §C7]]**
**BETO:** Toma. Es el mío. Llama a quien tengas que llamar.
**CARMELO:** No me sé ningún número de memoria.
**BETO:** Normal. Los números son para los que no se mudan de sentimientos.
**CARMELO:** ¿Y eso qué quiere decir?
**BETO:** Que tienes la cabeza llena de nombres y el celular lleno de números. Pregúntale a tu corazón y a tu respaldo.
**NARRADOR:** Si hizo respaldo: **recupera los contactos**. Si no: tiene que pedirle a Cami el de Cami, a Dalia el de Dalia (por otro medio) y descubrir quién le contesta primero.

## 11. Frases del ladrón (ejemplos de tono)
- "Joven, no se ponga nervioso, que el nerviosismo se huele."
- "Ay, qué traje tan bonito. ¿Es prestado?"
- "No me mire así, que yo también tengo cuentas que pagar."
- "Tranquilo. Lo que no se lleva uno, se lo lleva el banco."
*(Evitar frases que glorifiquen la violencia o que hagan chiste del miedo de las personas; el humor recae en Carmelo.)*

## 12. Reacciones de personajes tras un asalto
| Personaje | Reacción |
|---|---|
| **Beto** | "Te lo dije, pero con cariño." Presta teléfono y lo acompaña a bloquear |
| **Chela** | "¿Quién fue? Dime cómo era. Aquí nadie toca a mi güerito." (comedia; ofrece tacos) |
| **Rosy** | Se enoja por él; conoce a la gente del barrio, pero **no promete lo imposible** |
| **Cami** | Se asusta; lo regaña; lo cuida con café |
| **Dalia** | Ofrece prestarle un teléfono viejo y se ríe de su pañuelo perdido: "te iba a quedar mejor sin pañuelo" |
| **Lila** | Se angustia (ansiedad); le pide que le avise; si no lo hace (SIN_CEL), siente abandono |
| **Valeria** | Frialdad práctica: "¿Bloqueaste las tarjetas? Dame el número de tu banco." |
| **Barrera** | "Un asalto no justifica un mal TPL. ¿Qué tal si lo ve como una oportunidad de mejora?" (cómico y cruel) |
| **Don Anselmo** | Si se entera: guarda silencio y luego le manda un pañuelo de la tienda |

## 13. Cómo se conecta con deudas y romance
- **Efectivo perdido** → la cuota de la semana se paga con banco; si BANCO es insuficiente, **sobregiro** (comisión $250).
- **Teléfono** → reponerlo con la tarjeta Zafiro es una deuda nueva; con Yamero, más cara.
- **Tarjetas sin bloquear** → cargos no reconocidos y aclaración (10 días).
- **Sin celular** → GHOST sube; si Valeria o Rosy estaban en una cita pendiente, **la cita se cancela** (AFI −3 a −5).
- **Asaltado con una chica** → ver §6.
- **Curva de aprendizaje:** el jugador que depositó el primer día pierde poco; el que cargó un fajo, mucho. **El juego nunca quita el banco.**

## 14. Mensajes de interfaz (ejemplos, tono de tienda con "usted")
- "Cuide su cartera: en esta zona hay mucha gente."
- "Saldo en cartera: $1,100. Saldo en banco: $2,400. ¿Desea depositar?"
- "Usted acaba de perder su cartera. ¿Desea bloquear sus tarjetas ahora?"

## 15. Variables (para 04 §1)
EFECTIVO, ASALTOS (contador, tope 3), ULTIMO_ASALTO (día), SIN_CEL (días), SIN_TARJETA (días), SUSTO (días), ANIMO, RESPALDO_CEL (sí/no), CARGOS_FRAUDE (monto).

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/historia/_indice|historia]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

