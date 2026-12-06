# 03 · Rutas y costos de traslado · BORRADOR, NO APROBADO

> Propuesta del subagente mapas para jugabilidad. El GDD (docs/01-diseno-juego.md) **aún no fija** costos de moverse: aquí se proponen números de referencia y jugabilidad los confirma en docs/balance/. Escala consistente con 04: DINERO inicial $3,000; sueldo ≈ $6,800 por quincena; renta $4,500; horas extra ≈ $350 por bloque.
> **Tarifas de referencia (verificar vigentes antes de publicar):** Metro $5 (los transbordos dentro del Metro no cobran de nuevo) · Metrobús $6 · camión/microbús $8 · Tren Ligero $3 · taxi/app por bandas (abajo). Pasar de Metro a Metrobús = otro pago.

## 1. Modos de moverse
| Modo | Dinero | Tiempo | Energía | Ventajas / riesgos |
|---|---|---|---|---|
| **Caminar** | $0 | Lento (ver §4) | −3 si > 25 min | Gratis. Es la **opción por defecto sin costo** (regla anti-callejón 04 §5.1) |
| **Metro** | $5 por trayecto | Medio, estable | 0 (≤ 30 min), −3 (31–50), −5 (> 50) | Predecible. **Cierra ~00:00** (noche); retraso por lluvia/falla |
| **Metrobús** | $6 | Medio | Igual | Cómodo en Insurgentes y Reforma; hora pico lleno |
| **Camión / microbús** | $8 | Variable | −2 | Cubre tramos sin Metro (Polanco↔Lomas). Hora pico lento |
| **Tren Ligero** | $3 | Medio | Igual | Solo a Xochimilco |
| **Taxi / app** | Bandas: corto $70–120, medio $120–220, largo $220–350, extremo (Mixquic) ≈ $450 | Rápido (−35 % vs. Metro), pero **tráfico/lluvia** pueden igualar | 0 | Permite llegar impecable y a tiempo; "cuando quiere impresionar" (01). Propuesta: **+1 AFI con Valeria y Rosy** si llega en taxi a una cita de noche; con Cami/Lila no suma (le parece ostentoso) |

## 2. Reglas de tiempo (puente con 04 §6 y 00 §4)
1. **Un trayecto ≤ 30 min se absorbe** dentro del bloque de la actividad (no consume bloque extra).
2. **31–50 min:** también se absorbe, con ENERGIA −3.
3. **> 50 min por trayecto ("viaje largo"):** el bloque completo se dedica al destino; no se puede encadenar otra actividad en el mismo bloque; ENERGIA −5.
4. **Entre semana** (Noche 1 de 19:30 a 22:00 o Noche 2) solo son viables destinos con **ida ≤ 40 min** desde el trabajo (ver tabla 3b). Los demás aparecen "lejos" y requieren fin de semana.
5. **Metro cierra a las 00:00:** si la actividad termina después (Noche 2: Garibaldi, taquería), el regreso es **taxi (≈ $150) o camión nocturno ($8, lento, ENERGIA −5)**. Es un costo real y fuente de comedia.
6. **Madrugada de Cami (2:00 a. m.):** sin Metro hasta ~05:00. Se camina por la Narvarte o se toma taxi corto; el desayuno al amanecer coincide con la reapertura del Metro.
7. **Lluvia de la tarde (algunos días):** +10 min a trayectos en superficie (Metrobús, camión, caminar); taxi +25 % de precio. El jugador ve el aviso en el celular al empezar la noche.
8. **Llegar tarde:** si el jugador sale del trabajo con ENERGIA baja o encadena dos destinos sin margen, aplica la regla D4-B de 04 (llega tarde y ambas chicas −6). Con Valeria (puntualidad) la penalización se **duplica**.

## 3a. Matriz desde casa (Narvarte, ESC-01) · tiempo de ida en minutos y costo del trayecto
| Destino | ID | Ruta de juego | Min | $ | Taxi (min / $) | Notas |
|---|---|---|---|---|---|---|
| Call center | ESC-02 | Camión + Metrobús L1 (o caminar 35 min) | 20 | 6 (0 si camina) | 10 / 70 | Rutina diaria |
| Coyoacán, Jardín Centenario | ESC-23/24 | Metro L3 Etiopía → Coyoacán | 20 | 5 | 25 / 120 | **Eje principal**, corto |
| Viveros | ESC-25 | Metro L3 → Viveros | 22 | 5 | 25 / 120 | |
| CU | ESC-35 | Metro L3 → Universidad | 25 | 5 | 30 / 140 | Cami |
| Cineteca | ESC-20 | L3 → Coyoacán + caminar 15 | 35 | 5 | 25 / 120 | |
| Roma Norte, Plaza Río de Janeiro | ESC-14 | L3 Centro Médico + caminar 10 | 20 | 5 | 15 / 90 | |
| Parque México (Condesa) | ESC-19 | L3 Centro Médico → L9 Patriotismo | 30 | 5 | 20 / 100 | |
| Mercado de Medellín (Roma Sur) | ESC-18 | L3 Centro Médico → L9 Chilpancingo | 25 | 5 | 15 / 90 | |
| Doctores, taller de Dalia | ESC-21 | L3 Niños Héroes | 20 | 5 | 20 / 100 | |
| Alameda / Bellas Artes / Torre | ESC-08/06/09 | L3 Hidalgo (transbordo L2) | 25–30 | 5 | 30 / 140 | |
| Madero, Zócalo | ESC-06/07 | L3 Hidalgo → L2 Zócalo | 35 | 5 | 35 / 150 | |
| Sastrería (Rep. de Uruguay) | ESC-05 | L3 → L1 Balderas → Isabel la Católica + caminar 5 | 35 | 5 | 35 / 150 | |
| Plaza Garibaldi | ESC-11 | L3 Balderas → L1 Salto del Agua → L8 Garibaldi | 35 | 5 | 35 / 150 | Ojo: regreso de noche, ver regla 5 |
| Santa María la Ribera / Chopo | ESC-13/22/37 | L3 Hidalgo → L2 San Cosme o Revolución + caminar | 35 | 5 | 30 / 130 | Tianguis solo sábado |
| Chapultepec: Bosque y Antropología | ESC-30/31 | L3 Balderas → L1 Chapultepec + caminar | 30 | 5 | 25 / 120 | |
| Polanco / Masaryk | ESC-28/29 | L3 → L9 Tacubaya → L7 Polanco | 45 | 5 | 30 / 150 | |
| Lomas de Chapultepec | ESC-32 | Metro a Polanco + camión, o taxi directo | 65 | 13 | 40 / 200 | **Cena familiar en taxi** (si va en Metro llega tarde y sudado, comedia) |
| Ángel de la Independencia | ESC-33 | L1 Sevilla/Insurgentes + caminar 12 | 30 | 5 | 25 / 110 | |
| Xochimilco | ESC-34 | L3 → Tasqueña (transbordos) + Tren Ligero | 85 | 8 | 60 / 330 | **Viaje largo**: ocupa el bloque; Lila agradece que no vaya en taxi caro (ostentación) |
| Basílica | ESC-38 | L3 Deportivo 18 de Marzo → L6 La Villa | 55 | 5 | 40 / 200 | Día 72 (peregrinación, hay filas) |
| Terminal de autobuses | ESC-40 | L1 Observatorio (o Terminal Norte por L5/L6) | 45 | 5 | 35 / 200 | D14b de Rosy |
| Mixquic | ESC-36 | L12 Tláhuac + camión | 120 | 17 | 75 / 450 | Solo con Dalia en D8; regreso nocturno = taxi o camión nocturno |

## 3b. Matriz desde el trabajo (Nápoles, ESC-02) para citas entre semana (Noche 1, 19:30)
Es lo que realmente usa el jugador de lunes a viernes. Todos los tiempos suponen salir a las 19:00.
| Destino | Ruta | Min | $ | Viable entre semana |
|---|---|---|---|---|
| Roma Norte / Medellín | Metrobús L1 | 15–20 | 6 | Sí |
| Coyoacán | Metrobús L1 + Metro/ camión | 30 | 11 | Sí (cita corta, 1 h) |
| CU | Metrobús L1 | 25 | 6 | Sí (cena con Cami; ella entra a las 18:00, así que **solo en horas extra o cuando ella libra**) |
| Narvarte (casa, Cami) | Camión | 20 | 6 | Sí |
| Doctores | Metrobús + Metro | 30 | 11 | Sí |
| Centro (Alameda, Madero) | Metrobús + Metro | 35 | 11 | Sí (Noche 1) |
| Garibaldi | Metrobús + Metro | 45 | 11 | Marginal: llega 20:15; regreso en taxi |
| Polanco | Metrobús + Metro | 40 | 11 | Sí (cafetería, cena); regreso en Metro hasta 23:30 |
| Chapultepec / Ángel | Metrobús | 30 | 6–12 | Solo Noche 1 (parque de noche: poco) |
| Lomas | Taxi | 40 | 200 | Solo en cena especial (Día 48) |
| Xochimilco, Basílica, Mixquic, Terminal | — | > 50 | — | **No** (solo fin de semana o evento fijo) |

## 4. Caminatas (distancias cortas entre puntos)
| Entre | Min a pie | Nota |
|---|---|---|
| Plaza Río de Janeiro ↔ Parque México / Condesa | 20 | Agradable con Dalia |
| Plaza Río de Janeiro ↔ Mercado de Medellín | 20 | |
| Jardín Centenario ↔ Mercado de Coyoacán | 5 | |
| Jardín Centenario ↔ Viveros | 12 | |
| Viveros ↔ Cineteca | 20 | |
| Bellas Artes ↔ Torre Latinoamericana | 3 | |
| Bellas Artes ↔ Alameda ↔ Madero | 2–5 | |
| Madero ↔ Zócalo | 12 | |
| Zócalo ↔ Sastrería (Rep. de Uruguay) | 10 | |
| Chapultepec (Metro) ↔ Antropología | 15 | |
| Ángel ↔ Metro Chapultepec | 20 | |
| Polanco (Masaryk) ↔ Antropología | 15 | |
| Metro Universidad ↔ Estadio Olímpico | 20 | Hay ruta interna de CU gratuita (genérica) |
| Metro Etiopía ↔ casa en Narvarte | 8 | |

## 5. Presupuesto de transporte por semana (referencia)
| Concepto | Frecuencia | Costo semanal |
|---|---|---|
| Casa ↔ trabajo (camión + Metrobús, ida y vuelta) | 5 días | $60 (o $0 caminando; ENERGIA −3 por trayecto) |
| Una cita entre semana (ida y regreso, Metro) | 1 por semana | $10–$22 |
| Dos citas en fin de semana (Metro) | 2 por semana | $20–$40 |
| Regreso nocturno en taxi (Noche 2 + Garibaldi/taquería) | 0–1 | $0–$150 |
| **Total típico** | | **≈ $90–$280 por semana** (≈ $400–$1,100 al mes) |
El transporte pesa menos que la renta ($4,500) y que la ropa, pero **la cena de Lomas, Xochimilco, Mixquic y los regresos nocturnos son picos** de $150–$450 que aprietan el dinero en las semanas de D8–D9.

## 6. Ejemplos de recorridos clave
**D4 · Doble agenda (Día 12, sábado)** Lila en Coyoacán (tarde) y Dalia en la Roma (noche): Narvarte → Coyoacán (20 min, $5) → Centro Médico → Plaza Río de Janeiro (25 min, $5) = **45 min de trayectos entre las dos, $10, ENERGIA −30** (04). Si ENERGIA < 60 al empezar: llega tarde. Alternativa: un taxi entre las dos ($120) reduce el retraso pero no el costo de ENERGIA (comedia: se le arruga el pañuelo).
**D9 · Valeria, cena en Lomas (Día 48, domingo)** Taxi desde Narvarte ($200, 40 min) o Metro + camión ($13, 65 min, llega tarde con 40 % de riesgo). Traje rentado $1,200 (LOC-28). Total en taxi: $1,400.
**D9 · Lila en Xochimilco (Día 40, sábado)** Metro + Tren Ligero ($8, 85 min), trajinera ≈ $500 por hora (en juego: 1 hora, $500), comida $120, regreso otra vez 85 min. **Bloque completo + ≈ $640 (16 de pasajes + 500 + 120) + ENERGIA −15** (viaje −5, ataque de pánico −10).
**D8 · Día de Muertos, Mixquic con Dalia (Día 31)** Noche. L12 + camión ($17, 120 min), regreso en taxi ($450 o camión nocturno $8 con ENERGIA −10). El jugador gasta bloques de Noche 1 y 2. Alternativa económica: quedarse en casa (04).
**D14b · Rosy, la lleva a la central (Día 62–76)** Narvarte → Terminal de autobuses ($5, 45 min) + taxi de regreso opcional.
**D15 · Basílica (Día 72)** Metro L3 → L6 ($5, 55 min); filas y multitud; Lila no es buena compañía aquí (ruido).
**Doble turno: Cami (D6)** Salir del call center a las 23:00 (horas extra), caminata de 35 min a la Narvarte o taxi de $70. Con Cami: caminan juntos a la Narvarte.

## 7. Variables de ruta que usa jugabilidad (a confirmar)
| Variable | Rango | Uso |
|---|---|---|
| COSTO_MOV | $ | Se descuenta de DINERO al elegir el modo |
| TIEMPO_MOV | min | Se compara con el bloque (reglas 1–3) |
| ENERGIA_MOV | 0 a −5 | Se resta de ENERGIA |
| LLUVIA | sí/no por día | +10 min y +25 % en taxi |
| LLEGADA_TARDE | sí/no | ENERGIA bajo o sin margen |
| MODO_DEFECTO | caminar | Opción gratis siempre disponible |

## Enlaces
- [[juego-citas/docs/balance/09-transporte|Transporte]]

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/mapas/_indice|mapas]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

