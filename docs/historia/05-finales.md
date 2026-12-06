---
tipo: nota
proyecto: juego-citas
actualizado: 2026-11-30
descripcion: Los 22 desenlaces, sus condiciones y la cascada de resolución del Día 90, alineada con deudas (10), Serpiente (13) y romance (14); tabla de verificación rehecha. Borrador v0.8.
---
# 05 · Desenlaces (22) y regla de resolución · BORRADOR, NO APROBADO (v0.8)

> Cada final tiene: condición, qué pasa, tono y epílogo del 31 de diciembre. Cifras = referencia; balance final: jugabilidad.
> v0.5: alinea la cascada con 10 (Ruina por mora y por deuda alta), 13 (ACTA_3) y 14 (INTIM_x: Bueno, REPARADO y R2) y con DB1/BETO_DEUDA (09). Aplica C6, C7 y C8 de la crítica del 30-nov.

## 1. Entradas de la resolución (Día 90)
- **DESTINO** (de D18, ver 04): una chica X, Chela, o Solo. Si el tiempo se agota se calcula automáticamente (04 D18).
- Variables: DESPEDIDO, EMPLEO_TEMP, DINERO (= EFECTIVO + BANCO), **DEUDA_TOTAL** (en 04 se llama DEUDA; son la misma variable), MORA_x, DESCUBIERTO, DISCULPA_GENERAL, DISCULPA_x, CONFESADA_x, AFI_x, CHELA_AFI, EV_x, EV3_x, **INTIM_x, CERRADA_x, EXCL_x**, MENT, SASTRERIA.
- **Valores por defecto:** EV_x y EV3_x = NEUTRO cuando el evento no se jugó. INTIM_x = NO si no hubo escena. **Si hubo varias mañanas siguientes, INTIM_x guarda el peor valor registrado** (INDISCRETO > FRIA > NEUTRA > CUIDADO). AFI nunca baja de 0.

## 2. Cascada global (de arriba hacia abajo; el primero que se cumple gana)
| Paso | Final | Condición exacta |
|---|---|---|
| 1 | **Ruina** (R1 o R2) | **Cualquiera** de estas cuatro, evaluada solo el Día 90: **(a)** DESPEDIDO = sí **y** EMPLEO_TEMP = no; **(b)** DINERO < 0 **y** DEUDA_TOTAL ≥ $4,000; **(c)** MORA ≥ 30 días en **≥ 2 acreedores**; **(d)** DEUDA_TOTAL ≥ $20,000 aun con DINERO ≥ 0 |
| 2 | **Chela (C)** | DESTINO = Chela. En D18 solo se permite con CHELA_AFI ≥ 70; **aplica aunque DESCUBIERTO = sí** (Chela nunca le mintió y nunca estuvo en el grupo de capturas) |
| 3 | **Secreto (S)** | DESCUBIERTO = sí **y no** se cumple la excepción de reparación (§3) **y no** se cumple la excepción "Solo asumido" (§3) |
| 4 | **Final de una chica** | DESTINO = X (una chica). Se resuelve con la cascada por chica (§4) |
| 5 | **Solo con crecimiento (G1/G2/G3)** | DESTINO = Solo (y, si DESCUBIERTO = sí, DISCULPA_GENERAL = sí) |

**Garantía de cobertura.** DESTINO solo toma tres valores: X, Chela, Solo.
- Chela → paso 2 (o paso 1 si hay Ruina). Si por algún error DESTINO = Chela con CHELA_AFI < 70, pasa a Solo (paso 5).
- X → paso 1 si hay Ruina; si no, paso 3 solo si DESCUBIERTO = sí y no reparado; si no, paso 4.
- Solo → paso 1 si hay Ruina; paso 3 si DESCUBIERTO = sí sin DISCULPA_GENERAL; si no, paso 5.
No existe combinación fuera de esos caminos.

### Ruta de empleo temporal y despido
Se es DESPEDIDO si REP < 20 en la revisión del Día 50 o del Día 74 (< 15 con la defensa de Barrera), **o si ACTA_3 = sí antes de la revisión del Día 74** (el despido ocurre en esa revisión; 13 §5; la defensa de Barrera **no** anula ACTA_3). **Si ACTA_3 ocurre después del Día 74 (Días 75 a 90), NO hay despido: es suspensión sin sueldo de 1 quincena, DESPEDIDO sigue en "no" y no se activa la condición (a) de Ruina** (solo pierde esa quincena, lo que puede empujar a (b), (c) o (d)). Escena y tres variantes en [[juego-citas/docs/historia/15-escenas-pendientes|15 §B]]. El despedido puede tomar "chambas" (repartidor, mesero, vendedor en el Metro). **EMPLEO_TEMP = sí** si hizo ≥ 4 chambas desde el despido (≥ 3 si Barrera le dio la carta) y ≥ 1 en los últimos 14 días. Con EMPLEO_TEMP = sí no cae en Ruina por la condición (a); las condiciones (b), (c) y (d) se evalúan aparte.

### Ruina por deuda: cómo es alcanzable (con la aritmética de 10)
**DEUDA_TOTAL = suma de saldos de todos los acreedores, intereses incluidos.** La deuda **crece sola**: Zafiro cobra 4.5 % mensual y sus mínimos (8 % del saldo) no la bajan; Yamero devuelve ×1.55; Baltazar suma $250 por cuota vencida más 4 % mensual de mora. Ejemplos:
- **Despido sin empleo temporal:** despedido el Día 50 con traje a crédito, quedan $3,600 + $500 de Beto = $4,100; con las cuotas vencidas de los Días 59, 74 y 89 ($750) y la mora, **supera $5,000 y Baltazar queda en mora de más de 30 días**. Si, además, Zafiro o Yamero también se atrasan, se cumple la condición (c).
- **Camino de las ofertas (condición d):** exige **aceptar la oferta de Zafiro (SC3, Día 21) o la de Yamero** ([[juego-citas/docs/historia/15-escenas-pendientes|15 §H]]). Ejemplo con la aritmética de 10: Zafiro pagando solo mínimos llega a **$6,993** al Día 90; Yamero $8,000 (a $12,400, con el saldo sin abonar) suma $19,393; el traje a crédito ($1,200 abiertos tras seis cuotas) suma $20,593; Don Chucho ($1,500 abiertos) suma **$22,093**. DEUDA_TOTAL ≥ $20,000 y se cumple (d) aun con DINERO ≥ 0. Sin aceptar ninguna oferta, el tope práctico de DEUDA_TOTAL es ≈ $9,700 (Zafiro $6,993 + traje $1,200 + Chucho $1,500) y (d) **no** se alcanza: se necesita decidir endeudarse.
- **Camino de salvación:** depositar, pagar a Beto, rechazar las ofertas de Zafiro (Día 21) y de Yamero (Día 22) y saldar con el aguinaldo (D16-C): DEUDA_TOTAL baja de $4,000 y no hay mora. No hay Ruina aunque DINERO esté cerca de cero.

## 3. Excepciones a Secreto (DESCUBIERTO = sí)
Ser descubierto **no cierra la historia**; el jugador tiene dos vías de salida:
1. **REPARADO** (cuando DESTINO = X): cuando se cumple **alguna** de estas y además **AFI_X ≥ 60 el Día 90 (≥ 70 si INTIM_X ≠ NO)**:
   - DISCULPA_GENERAL = sí (D13-A), o
   - DISCULPA_x = sí (D14-A paso 3, disculpa en persona), o
   - CONFESADA_x = sí (se lo confesó antes, D12-A).
   Con REPARADO el final de X **sale rebajado: máximo Neutro** (con la línea "te perdono, pero no se me olvida"). **CERRADA_X = sí** nunca se repara: el final es Malo (Frío).
2. **Solo asumido** (cuando DESTINO = Solo): DISCULPA_GENERAL = sí. Va a G1/G2/G3 (asumió las consecuencias en vez de huir).
- Si DESTINO = Chela, se resuelve en el paso 2 y no hace falta reparación.
- En cualquier otro caso con DESCUBIERTO = sí, el final es **S**.

## 4. Cascada por chica (paso 4; se evalúa de arriba hacia abajo)
| Orden | Final | Condición exacta |
|---|---|---|
| 1 | **Malo** | AFI_X < 40 **o** EV_X = FALLO **o** CERRADA_X = sí |
| 2 | **Bueno** | AFI_X ≥ 75 **y** EV_X = OK **y** EV3_X ≠ FALLO **y** MENT ≤ 3 **y** no REPARADO **y INTIM_X ∉ {FRIA, INDISCRETO}** |
| 3 | **Neutro** | Todos los demás casos |

Sin solapes: el orden decide. Sin huecos: todo lo que no es Malo ni Bueno es Neutro. (Una **[TRAMPA]** en D9/D14b deja EV/EV3 = NEUTRO: no impide el Bueno por EV3, pero sí por EV si fue en D9.)
**Casos que caen en Neutro "rebajado"** (cada uno con una línea extra de epílogo):
| Caso | Línea de epílogo |
|---|---|
| AFI ≥ 75, EV = OK, pero MENT > 3 (mentiras) | "Te quería, pero ya no te creo del todo." |
| AFI ≥ 75, EV = OK, pero EV3 = FALLO | "Estuviste cuando era fácil. Cuando no, no." |
| AFI ≥ 75, EV = OK, pero **INTIM_X = FRIA o INDISCRETO** | "Esa mañana me dolió más de lo que te dije." |
| REPARADO | "Te perdono. Pero no se me olvida." |
| AFI ≥ 75 y EV = NEUTRO | Falta el gesto clave: "Faltó algo, no sé qué." |
| AFI 40–74 con EV = OK | Buen final, aunque el cariño no creció lo suficiente |

**Dos causas del Malo.** Cada final Malo tiene una variante por causa: **(FALLO)** el evento clave salió mal; **(Frío)** AFI < 40 con EV ≠ FALLO, **o ruta CERRADA por presión (14 §7)** (la relación se enfrió y él insistió en D18 con la advertencia en pantalla). Los textos de abajo marcan ambas. *(La variante CERRADA agrega al texto: "Una vez dije que no. Dos veces. Ya no hubo tercera.")*

### Epílogo variable de la sastrería (se agrega a cualquier final de chica, a Chela, a Secreto y a Solo)
| SASTRERIA | Línea final de epílogo |
|---|---|
| SALVADA | En el Centro, la cortina de la sastrería sube a las 10 y don Anselmo silba. |
| TRASPASADA | La sastrería tiene otro nombre en el letrero, pero don Anselmo todavía corta el hilo con los dientes. |
| PERDIDA | En República de Uruguay hay una tienda de maletas donde antes estaba la mesa de corte. El Dandy sigue guardando un botón. |

---

### Epílogo ensamblado (orden y tope)
El epílogo del 31 de diciembre junta **como máximo 4 líneas**, en este orden de prioridad; si hay más candidatas, se descartan las últimas:
1. Línea de sastrería (tabla de arriba; siempre).
2. Beto: línea según BETO_CONF y BETO_DEUDA ([[juego-citas/docs/historia/09-beto|09 §11]]).
3. Barrera, solo si BARRERA_CONF ≥ 60 (la tarjeta de Navidad: "La serpiente es paciente.").
4. Una sola de estas, la primera que aplique: recuerdo íntimo o de D17 (con la chica del final), corbata recuperada ([[juego-citas/docs/historia/15-escenas-pendientes|15 §G4]]) o cierre de la Serpiente (SP7).

## LILA
| Final | Título | Descripción |
|---|---|---|
| Bueno | **Tinta compartida** | Lila firma su obra con su nombre en una feria de ilustración; el Dandy la espera con un cárdigan pastel y un moño torcido. Montan un puesto juntos. Ella le dice "no me sueltes la mano en el Metro". **Grieta:** su ansiedad no desaparece, pero ya no está sola. Epílogo: Jardín Centenario, 31 dic, ella dibuja el primer sticker de los dos. + línea de sastrería |
| Neutro | **Amigos de tinta** | No funcionó como pareja, pero ella le dibuja su retrato de "dandy cansado" y lo titula "Dandy en modo ahorro de batería". Él lo enmarca con un marco que no puede pagar. Siguen tomando café los domingos en Coyoacán. Tono: agridulce con remate cómico |
| Malo | **Borrón** | **(FALLO)** Ella cancela todo: "prefiero que me abandonen antes". **(Frío)** Ella deja de contestar y él llega a una feria donde ya no está. En ambos casos: él ve su sticker en el Chopo con un texto que le pega. **Ternura:** doña Ofelia le manda un pan de dulce con un recado ("no te lo tomes tan a pecho"). Epílogo: llueve en Coyoacán y el Dandy se queda sin paraguas; el paraguas se rompe |

## DALIA
| Final | Título | Descripción |
|---|---|---|
| Bueno | **Tinta y aguja** | Con honestidad total, Dalia le tatúa en la muñeca el hilo de un carrete. Cierran el taller viejo y abren uno nuevo en la Roma. **Grieta:** el taller viejo deja deudas heredadas que ella sigue pagando, y no deja de pensar en su madre. Epílogo: Tianguis del Chopo, su peluche sonriente con corbata de moño. (Un "rincón de sastrería-arte" solo aparece si SASTRERIA no es PERDIDA; si es PERDIDA, el rincón es un maniquí que ella rescató del local de don Anselmo.) |
| Neutro | **Cómplices** | Se quieren, pero ella necesita irse a Oaxaca a "no pensar". Dejan la puerta abierta. Remate: ella le manda una foto de un alebrije con su mismo bigote y la leyenda "no es personal". Tono: agridulce |
| Malo | **Cuenta saldada** | **(FALLO)** Ella descubre la mentira del call center por otra persona. **(Frío)** Ella siente que él "ya no está" y se lo dice sin pelear. En ambos casos le entrega su peluche roto como despedida. Epílogo: él lo cose y no sabe a quién devolverlo. Tono: tragedia con puntada |

## ROSY
| Final | Título | Descripción |
|---|---|---|
| Bueno | **Dueto** | Ella graba su demo y el Dandy hace los coros mal. Firma un contrato y no deja la ciudad. Cena en la Torre Latinoamericana. **Grieta:** la deuda del instrumento de su padre sigue sin pagarse y su hermano Chuy quiere dejar la escuela para tocar. Epílogo: Plaza Garibaldi, mariachi tocando una versión torpe del Dandy |
| Neutro | **Pista de baile** | Ella se va de gira; quedan como amigos y se mandan notas de voz. Remate: la nota más larga llega cuando él está en una junta con el altavoz abierto, y se oye a Rosy cantándole "ándale, contesta". Tono: dulce y nostálgico |
| Malo | **Telón** | **(FALLO)** Ella cree que él no estuvo cuando importó (la excusa falsa del "no tengo"). **(Frío)** Ella siente que él nunca estuvo del todo. Se va sin voltear, pero **paga la cuenta de los dos** y deja en la servilleta: "pa' que no digas que me debes". Él se queda con el sombrero. Tono: comedia amarga con ternura |

## VALERIA
| Final | Título | Descripción |
|---|---|---|
| Bueno | **Sin máscaras** | Los dos se quitan la pose. Ella ayuda a su padre a vender la casa; él le enseña a coser un botón. **Grieta:** el padre no lo perdona del todo; la cena de Navidad sigue incómoda. Primera cita real: una torta en el Bosque de Chapultepec. Epílogo: el Ángel de la Independencia al amanecer |
| Neutro | **Contactos** | Ella lo recomienda para un puesto mejor; la relación queda en respeto elegante. Remate: intercambian tarjetas de presentación idénticas y cada vez que se ven se saludan con "mucho gusto". Tono: frío-cálido |
| Malo | **Cuenta cancelada** | **(FALLO)** Ella descubre la farsa (inversionista falso). **(Frío)** Ella decide que "no encajan". Le deja un recibo a nombre de "mentiroso". **Ternura:** al reverso del recibo escribió "el saco sí te quedaba bien", y la cuenta ya estaba pagada. Epílogo: él ve el Ángel desde el Metrobús de Reforma bajo la lluvia |

## CAMI
| Final | Título | Descripción |
|---|---|---|
| Bueno | **Turno compartido** | Cami se gradúa en CU; el Dandy llega con tenis y hoodie. Los dos renuncian a Barrera y arman algo propio (un servicio de atención "de verdad"). **Grieta:** el miedo a quedarse sin sueldo fijo no se le quita; en la primera quincena sin nómina se quedan dos días a base de tortas. Epílogo: amanecer en la Narvarte, tacos de canasta y su risa |
| Neutro | **Compañeros** | Se quedan de amigos; ella se va a otra chamba en la misma ciudad y se escriben a diario. Remate: se mandan memes del licenciado Barrera con filtro de perro. Tono: tierno |
| Malo | **Renuncia** | **(FALLO)** Él la delató por el bono. **(Frío)** La amistad se enfrió y ella se sintió sola entre tanto turno. Ella renuncia sin explicación y le deja su pulsera roja en el escritorio. Epílogo: él se queda en el piso del call center con su silla vacía al lado. Tono: tragedia |

---

## RUINA (paso 1)
| Final | Título | Condición | Descripción |
|---|---|---|---|
| R1 | **Ruina en soledad** | Hay Ruina **y no** se cumple R2 | Pierde el cuarto de la Narvarte; duerme en el piso de la sastrería (si aún existe; si no, **en el sofá de Beto si BETO_CONF ≥ 40; si no, con la Tía Lupe** en Santa María la Ribera). El traje de moda termina en la casa de empeño. Epílogo: Nochevieja con un tamal en el Centro, solo. Tono: tragedia con un chiste final |
| R2 | **Ruina con compañía** | Hay Ruina **y** existe una chica x con ACTIVA_x = sí, AFI_x ≥ 75, EV_x = OK, **INTIM_x ∉ {FRIA, INDISCRETO}**, CERRADA_x = no, y (DESCUBIERTO = no, o DISCULPA_x = sí, o DISCULPA_GENERAL = sí, o CONFESADA_x = sí) | Todo se cae, pero ella aparece con un tupper de arroz. "Con lo que tengas, el traje te queda bien." Epílogo: calentando tortillas en la azotea. Tono: tragicómico, esperanza |

## SECRETO (paso 3)
| Final | Título | Condición | Descripción |
|---|---|---|---|
| S | **Capturas de pantalla** | Ver §3 | **Las chicas que lo conocen (ACTIVA_x = sí)** arman un grupo en el celular del Dandy llamado "Los Archivos del Dandy". (Una chica con ruta cerrada, o con la que nunca habló, no aparece.) Lo citan en la Alameda Central; cada una le suelta una frase que corresponde **solo a la mentira que él le dijo**. Se van juntas a cenar y él paga la cuenta de todas. Epílogo: Nochevieja, solo con 48 mensajes sin leer. Tono: comedia con puñalada. + línea de sastrería |

## CHELA (paso 2)
| Final | Título | Condición | Descripción |
|---|---|---|---|
| C | **El taco de la justicia** | DESTINO = Chela con CHELA_AFI ≥ 70 (aun con DESCUBIERTO = sí); alcanzable con las escenas de [[juego-citas/docs/historia/03-chica-castigo|03 §Escenas]] (mínimo: las tres escenas C1 a C3 en buen tono, 60, + D14-D, +10 = 70) | El Dandy descubre que ella es la única que nunca le mintió. **Cena de fin de año en el puesto del Mercado de Medellín** (el recalentado de Nochebuena, porque la elección cae entre el 28 y el 30 de diciembre). Chela eructa en el brindis. Él decide quedarse. Si DESCUBIERTO = sí, las chicas pasan frente al puesto y ella les ofrece tacos "pa' que lo regañen con la panza llena". Epílogo: ella le regala una corbata de moño hecha de papel de estraza. Tono: comedia con corazón. + línea de sastrería |

## SOLO CON CRECIMIENTO (paso 5)
Condición de entrada: DESTINO = Solo (y, si DESCUBIERTO = sí, DISCULPA_GENERAL = sí). Se resuelve por SASTRERIA y MENT, **cubriendo todas las combinaciones**:
| Final | Título | Condición | Descripción |
|---|---|---|---|
| G1 | **El Sastre** (verdadero) | SASTRERIA = SALVADA **y** MENT ≤ 1 | Vuelve a la sastrería con su padre; **atiende a sus clientes en la sastrería, con un traje que él mismo cosió**. Epílogo: abre un hilo con las chicas, un pañuelo para cada una. Tono: esperanzador |
| G2 | **Sastre a medias** | SASTRERIA = TRASPASADA, **o** (SASTRERIA = SALVADA y MENT ≥ 2) | La sastrería pasa a manos de otro dueño (o, si la salvó con mentiras a cuestas, don Anselmo la conserva pero ve que su hijo todavía no cambia): don Anselmo se queda de empleado o de maestro regañón. El Dandy aprende a coser en las tardes. Tono: agridulce |
| G3 | **El último botón** | SASTRERIA = PERDIDA | El local cierra; el Dandy recoge el último botón del suelo. Se va con el maniquí a la azotea y empieza de cero. Tono: tragedia con ternura |

Los tres cubren SASTRERIA = SALVADA (con MENT ≤ 1 o ≥ 2), TRASPASADA y PERDIDA, sin huecos.

---

## 5. Tabla de verificación (sin callejones)
> Rehecha en v0.8 (C6 y C8): una fila por cada condición de la cascada, con la variable renombrada a **DEUDA_TOTAL**. Se lee de arriba hacia abajo; la primera fila que se cumple gana. "R1 / R2" = R2 si existe una chica x con ACTIVA_x = sí, AFI_x ≥ 75, EV_x = OK, INTIM_x ∉ {FRIA, INDISCRETO}, CERRADA_x = no y sin descubrimiento sin reparar (§2, tabla de Ruina); si no, R1.
| Estado del jugador el Día 90 | Final |
|---|---|
| **Ruina (a)** · DESPEDIDO = sí (REP bajo, o ACTA_3 **antes** de la revisión del Día 74) y EMPLEO_TEMP = no | R1 / R2 |
| **Ruina (a)** · DESPEDIDO = sí y EMPLEO_TEMP = sí | No hay Ruina por (a); sigue la cascada y se evalúan (b), (c), (d) |
| **ACTA_3 = sí después del Día 74** (suspensión de 1 quincena, no despido) | DESPEDIDO = no; **no** hay Ruina por (a). Sigue la cascada (la quincena perdida puede activar (b), (c) o (d)) |
| **Ruina (b)** · DINERO < 0 y DEUDA_TOTAL ≥ $4,000 | R1 / R2 |
| **Ruina (c)** · MORA ≥ 30 días en ≥ 2 acreedores | R1 / R2 |
| **Ruina (d)** · DEUDA_TOTAL ≥ $20,000 aun con DINERO ≥ 0 (exige haber aceptado la oferta de Zafiro o de Yamero) | R1 / R2 |
| Ninguna de (a) a (d) pero DINERO cerca de cero y DEUDA_TOTAL < $4,000 | Sin Ruina; sigue la cascada |
| DESTINO = Chela con CHELA_AFI ≥ 70 | C (aun descubierto) |
| DESTINO = Chela con CHELA_AFI < 70 | No puede ocurrir: en D18 ella lo rechaza y se vuelve a elegir; con el tiempo agotado, Solo |
| DESCUBIERTO = sí, DESTINO = X, sin reparación | S |
| DESCUBIERTO = sí, DESTINO = X, con reparación y AFI_X ≥ 60 | Final de X, máximo Neutro (o Malo si AFI < 40 o EV = FALLO) |
| DESCUBIERTO = sí, DESTINO = Solo, sin DISCULPA_GENERAL | S |
| DESCUBIERTO = sí, DESTINO = Solo, con DISCULPA_GENERAL | G1/G2/G3 |
| DESCUBIERTO = sí, DESTINO = X, REPARADO pero AFI_X < 60 (o < 70 si INTIM_X ≠ NO) | S (la reparación no alcanza) |
| DESTINO = X, AFI_X < 40 (confirmó la advertencia) | Malo de X (Frío) |
| DESTINO = X, EV_X = FALLO | Malo de X |
| DESTINO = X, **CERRADA_X = sí** (D18 con presión previa, 14 §7) | Malo de X (Frío): "Una vez dije que no. Dos veces. Ya no hubo tercera." |
| DESTINO = X, AFI_X ≥ 75, EV = OK, EV3 ≠ FALLO, MENT ≤ 3, sin reparación, INTIM_X ∉ {FRIA, INDISCRETO} | Bueno de X |
| DESTINO = X, AFI_X ≥ 75, EV = OK, EV3 ≠ FALLO, MENT ≤ 3, **INTIM_X = FRIA o INDISCRETO** | Neutro rebajado ("Esa mañana me dolió más de lo que te dije") |
| DESTINO = X, AFI_X ≥ 75, EV = OK, pero MENT > 3 | Neutro rebajado |
| DESTINO = X, AFI_X ≥ 75, EV = OK, pero EV3 = FALLO | Neutro rebajado |
| DESTINO = X, cualquier otro caso con AFI ≥ 40 | Neutro |
| DESTINO = Solo, SASTRERIA = SALVADA, MENT ≤ 1 | G1 |
| DESTINO = Solo, SASTRERIA = SALVADA, MENT ≥ 2 | G2 |
| DESTINO = Solo, SASTRERIA = TRASPASADA | G2 |
| DESTINO = Solo, SASTRERIA = PERDIDA | G3 |
| CAMINO = Abierto o Pendiente y sin responder | Solo (G1/G2/G3) |

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/historia/_indice|historia]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

