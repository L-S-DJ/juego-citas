# Segunda revisión de la biblia narrativa · 2026-11-29

**Revisor:** juez-historia · **Versión revisada:** biblia v0.4 (docs/00-historia.md y docs/historia/01 a 08) contra docs/01-diseno-juego.md y la primera revisión (docs/revisiones/revision-historia-2026-11-29.md).

## Veredicto: APROBADO CON CAMBIOS MENORES (sin bloqueantes)

Los huecos y solapes de finales **quedaron resueltos** y **no encontré ramas muertas ni finales inalcanzables**. Los 8 puntos críticos de la primera revisión (#1 a #6, #17, #18) están corregidos. Quedan 12 observaciones medias o menores, sin ningún crítico. Ninguna impide pasar la biblia a jugabilidad. Conviene que historia las aplique antes de enviarla a Leonardo.

**Limitación:** igual que en la primera revisión, no comparé las descripciones físicas de 02 con las imágenes de referencia. Eso queda para diseno.

Leyenda: **M** = medio (corregir antes de pasar a Leonardo), **m** = menor.

---

## A. Verificación de los críticos de la primera revisión

| # | Tema | Estado | Evidencia |
|---|---|---|---|
| 1 | Hueco y solape Bueno/Neutro/Malo | **Resuelto** | 05 §4: cascada Malo, Bueno, Neutro. Todo lo que no es Malo ni Bueno cae en Neutro. EV por defecto = NEUTRO (05 §1, 04 §1) |
| 2 | G1 con SALVADA y MENT ≥ 2 | **Resuelto** | 05: G1 = SALVADA y MENT ≤ 1; G2 = TRASPASADA, o SALVADA y MENT ≥ 2; G3 = PERDIDA. Cubre todo el rango de PAPA_AYUDA (0–5) |
| 3 | Hueco entre R1 y R2 | **Resuelto** | R1 = Ruina y no R2 |
| 4 | D14-B, riesgo y tiempo | **Resuelto** | D10 pasa al Día 54; D14-B activa la posada del Día 78 (D15b); D12-A tiene efecto real (CONFESADA, −5 en vez de −20); Abierto se cierra en la posada o en D18 |
| 5 | Secreto anulaba todo | **Resuelto** | 05 §3: reparación (DISCULPA_GENERAL, DISCULPA_x o CONFESADA_x, con AFI_X ≥ 60) y "Solo asumido". S solo incluye a las ACTIVA_x |
| 6 | AFI < 40 en D18 | **Resuelto** | D18 lo permite con advertencia; 05 lo resuelve como Malo (Frío) |
| 17 | Cami y la pausa de comida | **Resuelto** | "Cena de cambio de turno" en 01, 02, 04 D3 y 06 §6. Cami Malo ya no habla de turno nocturno del Dandy |
| 18 | Dalia "cantante" | **Resuelto** | 06 §14: "consultor" |

Los medios y menores #7 a #42 también están aplicados en lo esencial. Los que quedaron incompletos se listan en la sección C.

## B. Verificación de la cascada de 05 (huecos, solapes, callejones)

Comprobé la cascada (Ruina, Chela, Secreto, chica, Solo) con DESTINO en {X, Chela, Solo}, DESCUBIERTO en {sí, no} y reparado o no:
- **Sin huecos:** todas las combinaciones llegan a un final. G1/G2/G3 cubren los tres estados de SASTRERIA con MENT ≤ 1 o ≥ 2. La cascada por chica cubre todo AFI, EV, EV3 y MENT.
- **Sin solapes:** el orden decide; Bueno excluye REPARADO.
- **Finales alcanzables (22):** los 15 de chicas (el Bueno exige AFI ≥ 75, EV = OK, EV3 ≠ FALLO, MENT ≤ 3 y no estar reparado; es posible, por ejemplo con D12-B, que baja MENT a un máximo de 1), R1, R2, S, C, G1, G2 y G3. Ruina es alcanzable por despido (REP < 20 sin EMPLEO_TEMP) y por deuda: despedido hacia el Día 50 con traje a crédito llega a 500 + 6,000 − 3 × 800 = $4,100, sobre el umbral de $4,000.
- **Calendario:** Día 1 = 2 oct, Día 30 = 31 oct, Días 31–32 = 1–2 nov, Día 60 = 30 nov, Día 72 = 12 dic, Día 78 = 18 dic, Día 84 = 24 dic, Día 90 = 30 dic. Correcto, salvo el Día 75 (ver C.1).
- **Tono:** todos los finales Buenos tienen grieta, todos los Malos tienen ternura y todos los Neutros tienen remate cómico.

---

## C. Correcciones pendientes (numeradas)

**1. [M] 04 §2, calendario: Día 75 = "13 dic".**
- El Día 72 es el 12 de dic, así que el Día 75 es el **15 de dic**.
- Corrección: cambiar "13 dic" por "15 dic".

**2. [M] 08 §4: Día de Muertos en "32–33".**
- Residuo de la corrección #21 de la primera revisión. 04 ya lo pone en los Días 31–32 (1 y 2 de nov).
- Corrección: cambiar "32–33" por "31–32" en 08 §4.

**3. [M] 04 D14 y D14-D: ciclo sin tope y sin valor por defecto.**
- "D14 se repite" cuando Chela lo manda a pensar no tiene límite. Si D14 (Días 61–72) expira sin respuesta, CAMINO no tiene valor definido (D18 solo contempla Abierto, Pendiente, chica, Chela y Solo).
- Corrección: limitar a 2 repeticiones y definir que si D14 expira sin elección, **CAMINO = Pendiente** (se resuelve en D18, igual que tras la posada).

**4. [M] 04 D9-Valeria contra 06 §11: la opción B no coincide en el descubrimiento.**
- 04: solo la opción C se descubre si MENT ≥ 3. 06 §11 dice "si C, o si B y MENT ≥ 3", y que el mesero escucha siempre en C.
- Corrección: unificar. Propuesta: B y C se descubren si MENT ≥ 3 tras sumar (AFI −20); si MENT < 3, B da AFI +3 y C da AFI −5. En 06 §11 condicionar el narrador al mismo umbral.

**5. [M] CHELA_AFI ≥ 70: no hay presupuesto de puntos.**
- 03 y 04 dan las fuentes (tres citas y D14-D +10) pero ningún valor por cita. D14-D basta con CHELA_AFI ≥ 40 para fijar CAMINO = Chela, pero D18 pide ≥ 70. Un jugador puede quedar en CAMINO = Chela con 40–69; al final ella lo rechaza y las demás ya tienen AFI −15.
- Corrección: dar valores a las tres citas de 03 (por ejemplo +15 cada una si la trata bien) y avisar en D14-D "ella te dice que lo pienses" cuando CHELA_AFI < 70, sin aplicar el −15 a las otras. Alternativa: bajar el umbral de D18 a 60. Que jugabilidad confirme el cálculo.

**6. [M] 04 D15b y 05 §3: la reparación tras la posada depende solo de la reacción A.**
- Si el jugador es descubierto en la posada (Día 78) y elige B o C en la reacción, ya no existe D14-A paso 3 (la disculpa en persona), porque D14 ocurrió antes. Con DESTINO = X o Solo el final es S sin remedio, aunque falten 12 días.
- No es una rama muerta (D18 sigue siendo jugable), pero contradice el principio 7 de 04 §5 ("ser descubierto no cierra la historia").
- Corrección: añadir en D17 (Nochebuena) una opción "Ir a pedirle perdón a X en persona" que dé DISCULPA_x = sí (Energía −15, AFI +10), disponible solo si DESCUBIERTO = sí y aún no hay disculpa.

**7. [m] 05 §5 (tabla de verificación): fila "REPARADO … o Malo si AFI < 40".**
- REPARADO exige AFI_X ≥ 60, así que "Malo si AFI < 40" es imposible en esa fila. Solo es alcanzable el Malo por EV = FALLO.
- Corrección: quitar "AFI < 40" de esa fila. Documentar que con DESCUBIERTO = sí y AFI_X entre 40 y 59 el final es S (umbral intencional), o suavizarlo bajando REPARADO a AFI_X ≥ 50.

**8. [m] 05 §2, garantía de cobertura.**
- Dice "si DESTINO = Chela con CHELA_AFI < 70, pasa a Solo (paso 5)", pero el paso 5 exige DESTINO = Solo. Es una defensa ante error, no una ruta jugable.
- Corrección: escribir "DESTINO se reasigna a Solo y se reevalúa desde el paso 1". Aclarar también qué pasa tras 3 intentos fallidos con Chela en D18 (aplicar la regla "Sin responder").

**9. [m] 04 D8 · hasta 5 opciones.**
- La lista tiene Zócalo con una chica, Mixquic con Dalia, ofrenda con Lila, visitar a papá y quedarse en casa. El GDD §3 fija 2 a 4 respuestas.
- Corrección: dos pasos (¿con alguien o con papá o en casa? y luego el destino), o mostrar solo las opciones válidas según ACTIVA_x.

**10. [m] 04 D2-B y D14-C · ESTILO.**
- 04 §7 define ESTILO = 40 + 1 por cada $100 gastados en prendas (tope +25 por prenda). D2-B da ESTILO +10 con −$200 (la fórmula daría +2) y D14-C da ESTILO +5 "por crecimiento", sin gasto.
- Corrección: dejar la fórmula para compras y marcar D14-C y D2-B como "bonos narrativos" aparte, o recalcularlos.

**11. [m] 04 §1 y 05 · CONFESO sin consumidor.**
- D12-B dice "sube la sinceridad" y CONFESO se guarda, pero no aparece en ninguna condición de 05 ni en un epílogo.
- Corrección: usarla en epílogos (por ejemplo una línea de reproche más suave) o eliminarla de las variables y del pedido a jugabilidad (04 §8).

**12. [m] 04 §4, diagrama Mermaid: la posada va antes que la Basílica.**
- El diagrama traza P2 (Día 78) → Q0 (subtramas) → O (Día 72) → R0 (Día 75). La posada debería ir después del Día 75 y antes del Día 80.
- Corrección: N → Q0 → O → R0 → (si Abierto) P2 → P. La nota de orden bajo el diagrama ya es correcta; el diagrama no.

---

## D. Observaciones sin acción obligatoria
- **Ruina por deuda:** funciona, pero con empleo depende de que DINERO < 0, algo raro con renta y compras bloqueadas. 05 §2 dice que "con el préstamo la deuda supera el umbral aun con empleo si DINERO queda negativo". Sugerencia para jugabilidad: cuota automática de Don Chucho (por ejemplo $600 por quincena) para que esa vía sea alcanzable de verdad.
- **Cami en el Día 3:** la cena de cambio de turno (6–7 p. m.) cae dentro del horario de oficina del Dandy (hasta las 7 p. m.). Es coherente, pero jugabilidad debe decidir si consume un bloque libre.
- **Rosy Bueno y D14b:** el final Bueno fija que ella no deja la ciudad, mientras que D14b dice "la apoya sea cual sea su elección". Es aceptable, pero conviene una línea que aclare que ella elige quedarse porque él la apoya.
- **03, primera línea:** cita el encargo de Leonardo con adjetivos físicos negativos. Está bien como registro, pero diseno debe usar solo la sección "Ficha" (que ya evita los adjetivos).
- **07:** el Mercado de Medellín aparece en dos filas. Fusionarlas (cosmético).

## E. Pendientes que no son errores (para registro)
- Leonardo: nombres definitivos, nombre real del Dandy y tono de la chica castigo (el concepto "AIM3P" sigue sin confirmar; el final de Chela vuelve el "castigo" una recompensa).
- jugabilidad: crear docs/balance/, incorporar las variables al GDD §4 (lista en 04 §8), confirmar con un cálculo que AFI ≥ 75 es alcanzable por ruta (04 §6) y definir los bloques por día.
- Confirmar que "Línea Directa Servicios" y "Sastrería Montes" no existen antes de publicar.
- diseno: rediseño estilizado y comparación con las imágenes de referencia.

## F. Siguiente paso
1. historia aplica las correcciones 1 a 6 (las medias) y, si hay tiempo, 7 a 12.
2. Revisión rápida de juez-historia solo sobre esos puntos; no hace falta una tercera revisión completa.
3. Después, pasar a Leonardo (aprobación de premisa y tono) y a jugabilidad (balance).

## Enlaces
- [[juego-citas/docs/revisiones/revision-historia-2026-11-29|Primera revisión]]

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/revisiones/_indice|revisiones]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

