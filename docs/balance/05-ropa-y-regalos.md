# 05 · Ropa, accesorios y regalos: precios y valores · v0.1 BORRADOR, NO APROBADO

> Fuente: docs/historia/08-gustos-ropa-regalos.md (valores internos y ocultos) y GDD §7. Los precios de 08 se adoptan como definitivos de este borrador. Sin marcas.
> Escalas: ropa −2 a +2; regalos −3 a +3 (× 3 = AFI). Chela se incluye como columna.

## 1. Ropa y accesorios
Valor por chica = puntos de ropa al usarla en una cita. **Ranura** = lugar del atuendo (una prenda por ranura). **ESTILO** = `mín(25, ⌊precio ÷ 100⌋)`.
| Prenda | Ranura | Precio | ESTILO | Lila | Dalia | Rosy | Valeria | Cami | Chela |
|---|---|---|---|---|---|---|---|---|---|
| Traje entallado azul marino | Principal | $4,500 | +25 | 0 | −1 | **+2** | **+2** | −1 | −1 |
| Saco de cuadros | Principal | $1,800 | +18 | +1 | +1 | 0 | 0 | 0 | +1 |
| Cárdigan pastel | Principal | $800 | +8 | **+2** | 0 | −1 | 0 | +1 | 0 |
| Hoodie o chamarra | Principal | $700 | +7 | +1 | +1 | −1 | −2 | **+2** | +1 |
| Chaleco | Capa | $900 | +9 | 0 | +1 | +1 | +1 | −1 | 0 |
| Gabardina | Capa | $2,200 | +22 | 0 | 0 | +1 | +1 | 0 | 0 |
| Corbata de moño | Cuello | $350 | +3 | **+2** | +1 | +1 | 0 | −1 | +1 |
| Pañuelo de bolsillo | Cuello | $150 | +1 | +1 | 0 | +1 | +1 | −1 | 0 |
| Sombrero de fieltro | Cabeza | $700 | +7 | 0 | +1 | **+2** | +1 | 0 | +1 |
| Zapatos bicolor | Calzado | $1,600 | +16 | 0 | +1 | +1 | **+2** | −1 | 0 |
| Tenis blancos | Calzado | $900 | +9 | +1 | **+2** | −1 | −2 | **+2** | +1 |
| Calcetines estampados | Detalle | $150 | +1 | +1 | **+2** | 0 | −1 | +1 | **+2** |
| Pin esmaltado | Detalle | $120 | +1 | **+2** | **+2** | 0 | −1 | +1 | +1 |
| Mancuernillas | Fino | $600 | +6 | 0 | 0 | **+2** | **+2** | **−2** | 0 |
| Reloj fino | Fino | $2,500 | +25 | −1 | −1 | +1 | **+2** | **−2** | 0 |
| **Total del catálogo** | | **$17,970** | **+158** | | | | | | |

El traje a crédito cuesta $6,000 en total (ver 01 §2.3) y aporta el mismo ESTILO (+25).

## 2. ESTILO
`ESTILO = mín(100, 40 + Σ ESTILO de las prendas poseídas)`. Otras fuentes: D2-B +10, D14-C +5, D16-D +20.
| Meta | Qué se necesita | Costo mínimo |
|---|---|---|
| **ESTILO ≥ 60** (REP +1 por semana) | +20 en prendas | **$2,000** (p. ej. sombrero $700 + hoodie $700 + mancuernillas $600 = +20) |
| ESTILO ≥ 65 | Traje (+25) | $4,500 |
| ESTILO 100 | Catálogo completo (40 + 158 → tope) | $17,970 (no alcanzable por completo, ni se pretende) |

Con ≈ 10 semanas restantes, ESTILO ≥ 60 da hasta **+10 REP**; es una inversión de ≈ $2,000 con retorno en reputación, no en afinidad.

## 3. Regalos
`AFI = valor × 3` (−9 a +9). Una vez por chica cada 7 días; tope +30 por chica con regalos normales. Cumpleaños ×2 (Lila Día 18; Rosy Día 44).
Se muestra el **AFI resultante**; el jugador no ve estos números (los descubre por reacciones, ver 04 historia §4.5.5).
| Regalo | Precio | Lila | Dalia | Rosy | Valeria | Cami | Chela |
|---|---|---|---|---|---|---|---|
| Libreta y plumines | $250 | **+9** | +3 | 0 | 0 | +3 | 0 |
| Suculenta | $120 | +6 | +3 | 0 | +3 | 0 | +3 |
| Peluche de gato | $200 | **+9** | +6 | 0 | −3 | 0 | +3 |
| Figura de arte-juguete | $900 | +3 | **+9** | 0 | +3 | +3 | 0 |
| Ramo de rosas | $600 | +3 | 0 | **+9** | +6 | −3 | 0 |
| Perfume | $1,200 | 0 | −3 | **+9** | **+9** | −3 | 0 |
| Joyería | $1,500 | −3 | 0 | **+9** | **+9** | **−6** | −3 |
| Entradas a concierto o museo | $500 | +3 | +6 | +6 | **+9** | +3 | 0 |
| Videojuego o tarjeta de juego | $600 | +3 | +3 | 0 | −3 | **+9** | 0 |
| Tacos para llevar | $150 | +3 | +6 | +6 | −6 | **+9** | **+9** |
| Serenata | $800 | −3 | 0 | **+9** | +3 | −6 | +6 |
| Libro ilustrado | $350 | **+9** | +6 | 0 | +3 | +3 | 0 |
| Café de olla en termo | $100 | +6 | +3 | 0 | −3 | +6 | +6 |

### 3.1 Mejor regalo por chica y su costo por punto de AFI
| Chica | Regalo ideal | Precio | AFI | $ por punto | Alternativa barata |
|---|---|---|---|---|---|
| Lila | Libro ilustrado / libreta / peluche | $350 / $250 / $200 | +9 | $39 / $28 / **$22** | Café de olla $100 (+6, $17) |
| Dalia | Figura de arte-juguete | $900 | +9 | $100 | Tacos $150 (+6, $25); peluche $200 (+6, $33) |
| Rosy | Ramo de rosas / serenata / perfume | $600 / $800 / $1,200 | +9 | $67 / $89 / $133 | Tacos $150 (+6, $25) |
| Valeria | Entradas / perfume / joyería | $500 / $1,200 / $1,500 | +9 | **$56** / $133 / $167 | Rosas $600 (+6, $100) |
| Cami | Tacos / videojuego | $150 / $600 | +9 | **$17** / $67 | Café de olla $100 (+6, $17) |
| Chela | Tacos | $150 | +9 | **$17** | Café de olla $100 (+6) |

### 3.2 Peores regalos (comedia y costo real)
| Regalo | Chica | AFI | Precio perdido |
|---|---|---|---|
| Joyería | Cami | **−6** | $1,500 |
| Serenata | Cami | **−6** | $800 |
| Tacos | Valeria | **−6** | $150 |
| Perfume | Dalia | −3 | $1,200 |
| Peluche | Valeria | −3 | $200 |
| Joyería | Lila / Chela | −3 | $1,500 |

### 3.3 Cuántos regalos para el tope
Tope +30 con regalos normales. Un regalo "ideal" da +9: bastan **4 regalos** (36, el último se recorta a +3) o **5 regalos** de +6. Con un regalo por semana, el tope se alcanza en ≈ 4 semanas.
Presupuesto máximo de regalos para una chica: ≈ **$1,400** (4 ideales baratos) a ≈ **$3,000** (caros).

## 4. Atuendo de una cita
`Ropa = redondear( suma de valores de las prendas puestas ÷ 3 )`, limitado de **−2 a +2**, una prenda por ranura (7 ranuras).
| Suma de valores | Ropa |
|---|---|
| ≤ −5 | −2 |
| −4 a −2 | −1 |
| −1 a +1 | 0 |
| +2 a +4 | +1 |
| ≥ +5 | **+2** |

Las ranuras son opcionales: no hace falta llenar las siete.

### 4.1 Atuendo mínimo (más barato) por chica para +1 y +2
Calculado con la tabla de §1 y la regla de arriba (una prenda por ranura).
| Chica | Para **+1** (suma ≥ 2) | Costo | Para **+2** (suma ≥ 5) | Costo |
|---|---|---|---|---|
| Lila | Pin (+2) | **$120** | Cárdigan + pin + pañuelo (2+2+1) | **$1,070** |
| Dalia | Pin (+2) | **$120** | Pin + tenis + corbata (2+2+1) | **$1,370** |
| Rosy | Mancuernillas (+2) | **$600** | Mancuernillas + sombrero + pañuelo (2+2+1) | **$1,450** |
| Valeria | Mancuernillas (+2) | **$600** | Mancuernillas + zapatos + pañuelo (2+2+1) | **$2,350** |
| Cami | Hoodie (+2) | **$700** | Hoodie + tenis + pin (2+2+1) | **$1,720** |
| Chela | Calcetines (+2) | **$150** | Calcetines + corbata + sombrero + hoodie (2+1+1+1) | **$1,900** |

Lectura: un atuendo de +1 cuesta $120–700; uno de +2, $1,070–2,350. Cada cita con +2 en vez de 0 rinde +2 AFI, es decir, **≈ $500–1,000 por punto extra la primera vez**, y es gratis en las citas siguientes. Cuanto más citas con la misma chica, más barata sale la ropa (pero ver repetición abajo).

### 4.2 Atuendos de ejemplo (verificados con §1)
| Chica | Prendas | Suma | Ropa | Costo |
|---|---|---|---|---|
| Lila | Cárdigan (+2), corbata (+2), pin (+2), tenis (+1) | 7 | **+2** | $2,170 |
| Valeria | Traje (+2), mancuernillas (+2), zapatos (+2), pañuelo (+1) | 7 | **+2** | $6,850 |
| Cami con el atuendo de Valeria | Traje (−1), mancuernillas (−2), zapatos (−1), pañuelo (−1) | −5 | **−2** | — |

**Intención de diseño:** un atuendo no sirve para todas. Entre Valeria y Cami **ninguna prenda** tiene valor positivo para ambas (verificado en §1), así que no existe un atuendo "universal" para ese par.

### 4.3 Regla anti-abuso de repetición
El mismo atuendo más de **4 citas seguidas** con la misma chica pierde **1** punto de ropa.

## 5. Dónde comprar
| Canal | Costo | Entrega | Extras |
|---|---|---|---|
| Tienda física | Precio | Inmediata (gasta 1 bloque) | Probador: un consejo sobre una chica (Amiga o más); en Modo Dandy, 25 % de consejos equivocados |
| Línea (celular) | Precio + **$40** de envío | Regalos 1 día · ropa 2 días | 0 bloques |

## 6. DLC cosmético (sin pay-to-win)
Las prendas de pago **reutilizan** los valores de una prenda base equivalente, no añaden ranuras ni superan el valor máximo de su categoría. Toda prenda de pago se puede igualar sin pagar. No hay regalos, dinero ni energía a la venta.

## 7. Fechas con oportunidad de regalo
| Día | Ocasión | Quién | Regalo típico | Efecto |
|---|---|---|---|---|
| 18 | Cumpleaños de Lila (D5) | Lila | Libro ilustrado | **+18** (×2) |
| 31–32 | Día de Muertos | Una chica | Ofrenda | Según D8 |
| 44 | Cumpleaños de Rosy (D9) | Rosy | Serenata | **+18** (×2) |
| 72 | Virgen de Guadalupe (D15) | Rosy y el Dandy | Sin regalo | Rosy canta si es ACTIVA y va con él |
| 80 | Aguinaldo (D16) | Cualquiera | Regalo grande ($2,500) | Sin tope (D16-B) |
| 84 | Nochebuena (D17) | Una chica | Cena | +8 |

Corrección de 08 §4: Día de Muertos es **31–32**, no 32–33.

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/balance/_indice|balance]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

