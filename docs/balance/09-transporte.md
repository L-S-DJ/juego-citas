# 09 · Costos de transporte · v0.1 BORRADOR, NO APROBADO

> Fuente: docs/mapas/03-rutas-y-costos.md (propuesta de mapas) y GDD §4.3. Aquí quedan **confirmados como balance de prueba**.
> **Tarifas de referencia: verificar vigentes antes de publicar.** Pasar de Metro a Metrobús = otro pago; los transbordos dentro del Metro no cobran de nuevo.

## 1. Tarifas por modo
| Modo | Costo por trayecto | Energía | Notas |
|---|---|---|---|
| Caminar | $0 | −3 si > 25 min | **Opción por defecto sin costo** |
| Metro | **$5** | 0 (≤ 30 min), −3 (31–50), −5 (> 50) | Cierra ≈ 00:00 |
| Metrobús | **$6** | igual | Hora pico lleno |
| Camión / microbús | **$8** | −2 | Cubre tramos sin Metro |
| Tren Ligero | **$3** | igual | Solo Xochimilco |
| Taxi corto / medio / largo | **$70–120 / $120–220 / $220–350** | 0 | −35 % de tiempo vs. Metro |
| Taxi extremo (Mixquic) | ≈ **$450** | 0 | |
| Camión nocturno (regreso) | $8 | −5 | Lento |

Parámetros: `LLUVIA_PROB = 15 %` de los días (jug.; mapas dice "algunos días"); con lluvia: **+10 min** en superficie y **taxi +25 %**.

## 2. Costo del traslado al trabajo
| Concepto | Valor |
|---|---|
| Casa → trabajo (camión + Metrobús) | $6 por trayecto, 20 min |
| Por día laborable (ida y vuelta) | **$12** |
| Por semana de 5 días | **$60** |
| En 90 días (59 laborables) | **$708** |
| Caminando (35 min) | $0 y ENERGIA −3 por trayecto (−6 al día) |
| Taxi al trabajo | $70 |

## 3. Reglas de tiempo
| Duración del trayecto | Regla | ENERGIA |
|---|---|---|
| ≤ 30 min | Se absorbe en el bloque | 0 |
| 31–50 min | Se absorbe | −3 |
| **> 50 min (viaje largo)** | **Ocupa el bloque entero**; no se encadena otra actividad | −5 |
| Entre semana | Solo destinos con ida ≤ 40 min desde el trabajo | |
| Metro cierra 00:00 | Regreso en taxi (≈ $150) o camión nocturno | |
| Llegar tarde | D4-B: ambas chicas −6; con Valeria se **duplica** | |

## 4. Matriz desde casa (Narvarte): ida, costo (un sentido) y taxi
| Destino | Min | Metro/Bus | Taxi (min / $) | Cita completa ida y vuelta (transporte) |
|---|---|---|---|---|
| Coyoacán / Viveros | 20–22 | $5 | 25 / $120 | **$10** |
| Roma Norte / Doctores | 20 | $5 | 15–20 / $90–100 | $10 |
| Medellín | 25 | $5 | 15 / $90 | $10 |
| Parque México | 30 | $5 | 20 / $100 | $10 |
| CU | 25 | $5 | 30 / $140 | $10 |
| Cineteca | 35 | $5 | 25 / $120 | $10 |
| Alameda / Bellas Artes | 25–30 | $5 | 30 / $140 | $10 |
| Madero / Zócalo / Sastrería | 35 | $5 | 35 / $150 | $10 |
| Chapultepec / Ángel | 30 | $5 | 25 / $110–120 | $10 |
| Garibaldi | 35 | $5 | 35 / $150 | $10 + regreso nocturno en taxi |
| Polanco / Masaryk | 45 | $5 | 30 / $150 | $10 |
| Lomas de Chapultepec | 65 | $13 | 40 / $200 | **$26** (o $400 en taxi ida y vuelta) |
| Basílica (Día 72) | 55 | $5 | 40 / $200 | $10 (viaje largo) |
| Terminal de autobuses (D14b Rosy) | 45 | $5 | 35 / $200 | $10 + taxi de regreso opcional |
| Xochimilco (D9 Lila) | 85 | $8 | 60 / $330 | **$16** (viaje largo) |
| Mixquic (D8 Dalia) | 120 | $17 | 75 / $450 | $34, o **$17 + taxi $450** de regreso |

## 5. Matriz desde el trabajo (Nápoles) · citas entre semana (Noche 1, 19:30)
| Destino | Min | $ (un sentido) | Viable entre semana |
|---|---|---|---|
| Roma Norte / Medellín | 15–20 | $6 | Sí |
| Narvarte (Cami) | 20 | $6 | Sí |
| CU | 25 | $6 | Solo en horas extra o cuando Cami libra |
| Coyoacán / Doctores | 30 | $11 | Sí (cita corta) |
| Centro | 35 | $11 | Sí |
| Polanco | 40 | $11 | Sí; regreso en Metro hasta 23:30 |
| Garibaldi | 45 | $11 | Marginal; regreso en taxi |
| Chapultepec / Ángel | 30 | $6–12 | Solo Noche 1 |
| Lomas | 40 | $200 (taxi) | Solo cena especial (Día 48) |
| Xochimilco, Basílica, Mixquic, Terminal | > 50 | — | **No** (solo fin de semana o evento fijo) |

## 6. Costos de traslado de los eventos fijos
| Evento | Día | Ruta | Costo de transporte | Energía | Total del evento (con gastos de mapas) |
|---|---|---|---|---|---|
| D4 Doble agenda | 12 | Coyoacán → Roma (Metro) | **$10** (taxi entre las dos: $120) | −30 | $10 + citas |
| D8 Mixquic con Dalia | 31 | L12 + camión; regreso taxi | **$17 + $450** (o camión nocturno $8) | −10 en camión nocturno | ≈ $467 |
| D9 Xochimilco con Lila | 40 | Metro + Tren Ligero | **$16** pasajes (ida y vuelta) | −5 viaje, −10 pánico | **≈ $640** (+$500 trajinera, +$120 comida) |
| D9 Cena en Lomas con Valeria | 48 | Taxi $200 (ida) | $200 | 0 | **≈ $1,400** (taxi + traje rentado $1,200) |
| D14b Rosy: central | 62–76 | Metro | $5 (+ taxi de regreso opcional) | −3 | $5–$205 |
| D15 Basílica | 72 | Metro L3 → L6 | $5 ida ($10 total) | −5 | $10 |
| D6 Horas extra → Cami | 22 | Caminata 35 min o taxi | $0 o $70 | −3 caminando | $0–70 |

## 7. Presupuesto de transporte por semana
| Concepto | Frecuencia | Costo semanal |
|---|---|---|
| Casa ↔ trabajo | 5 días | **$60** |
| Una cita entre semana (Metro, ida y vuelta) | 1 | $10–22 |
| Dos citas en fin de semana | 2 | $20–40 |
| Regreso nocturno en taxi | 0–1 | $0–150 |
| **Total típico** | | **≈ $90–280** |

Equivalente mensual: **≈ $400–1,100**. En 13 semanas (90 días): **≈ $1,200–3,600**, de los cuales $708 son trabajo.
**Picos que aprietan:** Lomas ($1,400), Xochimilco ($640), Mixquic ($467), regresos nocturnos ($150 c/u). Los Días 31–48 concentran ≈ $2,500 de gastos de viaje y citas fijas.

## 8. Parámetros exportables
`METRO=5; METROBUS=6; CAMION=8; TREN_LIGERO=3; TAXI_CORTO=70-120; TAXI_MEDIO=120-220; TAXI_LARGO=220-350; TAXI_MIXQUIC=450; TRASLADO_TRABAJO_TRAYECTO=6; VIAJE_LARGO_MIN=50; VIAJE_MEDIO_MIN=30; ENERGIA_LARGO=-5; ENERGIA_MEDIO=-3; LLUVIA_PROB=0.15; LLUVIA_MIN=10; LLUVIA_TAXI=1.25; METRO_CIERRA=00:00; REGRESO_TAXI=150`

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/balance/_indice|balance]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

