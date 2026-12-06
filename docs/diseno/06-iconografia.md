# 06 · Iconografía · recursos, ánimo y notificaciones · BORRADOR, NO APROBADO

> Recursos según docs/01-diseno-juego.md (dinero, tiempo, energía, afinidad) y variables de docs/historia/04 y 08 (deuda, REP, MENT, ESTILO, SASTRERIA, PAPA_AYUDA). Qué se muestra al jugador lo confirma jugabilidad.

## 1. Especificación general
- Cuadrícula 64 × 64 px (exportar también 32 y 24 px), trazo 3 px, esquinas redondeadas, silueta clara.
- Estilo: **dibujo de sastrería** (línea cálida con relleno plano y un toque dorado), coherente con la UI de tela.
- Cada icono existe en **color** y **monocromo**; nunca depende solo del color (accesibilidad).
- Variante de **alerta**: marco rojo y signo "!" pequeño.

## 2. Recursos principales
| Recurso | Icono | Color | Notas |
|---|---|---|---|
| Dinero | Moneda dorada con "$" | Dorado #C9A227 | Cifras con separador de miles ($2,340); en rojo y con icono "!" cuando < renta |
| Deuda | Moneda rota o pagaré | Rojo mate #C4423A | Solo visible si hay deuda |
| Tiempo | Reloj de bolsillo (cuadrante dividido en bloques) | Marino #1B2A49 | Se muestra "3/5 bloques" |
| Energía / ánimo | Rayo dentro de una taza de café | Verde jade #2F8F6B → ámbar → rojo | Estados: llena, media, baja (rojo y cara cansada) |
| Afinidad | Corazón | Color de la chica | 5 niveles con corazón lleno, mitad, vacío; en perfiles, barra con nombre |
| Reputación laboral (REP) | Insignia o gafete | Azul acero #3B5A7A | Visible en call center |
| Mentiras (MENT) | Nariz larga o hilo anudado | Violeta #6B3FA0 | Posiblemente oculto; icono reservado |
| Estilo | Percha o alfiler con medida | Dorado | Muestra puntos de 0 a 100 |
| Sastrería | Tijeras y cinta métrica | Burdeos #6B1F2A | Estado: salvada, en riesgo, perdida |
| Ayuda al papá (PAPA_AYUDA) | Mano con carrete de hilo | Crema y marino | Aparece tras el Día 30 |

## 3. Estados de ánimo de las chicas (retrato pequeño + icono)
| Estado | Icono | Color | Cuándo |
|---|---|---|---|
| Feliz | Cara sonriente | Amarillo cálido #F2C14E | Conversación positiva |
| Enamorada | Corazón con brillos | Rosa #E86A92 | Afinidad alta |
| Neutral | Cara con línea | Gris #8E9AA6 | Base |
| Nerviosa / ansiosa | Cara con gota | Azul claro #7DA7D9 | Lila en multitudes |
| Triste | Cara con lágrima | Azul #4A6FA5 | Pérdidas |
| Molesta | Cejas juntas | Naranja #E5833B | Mentira detectada |
| Enojada | Rayo sobre la cara | Rojo #C4423A | Traición (delación, deuda) |
| Cansada | Cara con ojeras | Gris verdoso | Cami en turno nocturno |
| Pícara | Guiño | Coral | Coqueteo de Rosy, Dalia |
| Sombra | Nube oscura con ojos | Verde azulado #2E4D52 | Modo tragedia |

El estado aparece junto al nombre en el diálogo (opcional) y como borde de color en el hilo del celular.

## 4. Estados del Dandy
Seguro (barbilla alta) · Fingiendo (sonrisa ensayada) · Cansado (ojeras) · Quebrado (bolsillos vacíos, volteados) · Sincero (mano en el pecho).

## 5. Notificaciones
| Tipo | Icono | Sonido (propuesta, definir con audio) | Duración | Prioridad |
|---|---|---|---|---|
| Mensaje nuevo (por chica) | Sticker de la chica (Gatito Nube, Sonrisón, micrófono, tarjeta, Panchito, taco) | "Tilín" breve | 4 s | Media |
| Llamada entrante | Teléfono con ondas | Timbre del celular | Hasta contestar | Alta |
| Llamada de don Anselmo | Aguja e hilo en teléfono | Timbre antiguo | Hasta contestar | Alta |
| Mensaje de trabajo | Gafete | Zumbido corto | 4 s | Media |
| Cargo o cuota | Moneda con flecha | Campanita grave | 4 s | Media |
| Cambio de afinidad | Corazón con +/− | Chasquido suave | 0.8 s | Baja |
| Fecha señalada | Estrella dorada | Campanilla | 6 s | Alta |
| Guardado automático | Disquete | Clic suave | 1.5 s | Baja |
| Logro | Medalla | Fanfarria corta | 5 s | Media |
| Advertencia (energía baja, renta cercana) | Triángulo rojo | Tono de alerta | 5 s | Alta |

Reglas: máximo 2 notificaciones simultáneas; pueden silenciarse por tipo; todas se guardan en el historial del celular.

## 6. Iconos de acciones y lugares
| Acción | Icono |
|---|---|
| Cita | Dos copas o dos asientos |
| Descanso | Almohada |
| Horas extra | Reloj con luna |
| Compras | Bolsa de mandado |
| Regalo | Moño |
| Mentir | Nariz o hilo |
| Decir la verdad | Corazón abierto |
| Guardar | Disquete |
| Respaldo | Disquete con flecha |
| Mapa | Pin |
Lugares en el mapa: ícono propio por colonia en su color-ciudad (04 §2).

## 7. Etiquetas de gusto (ropa y regalos)
| Valor | Icono | Color |
|---|---|---|
| +2 / +3 | Corazón lleno doble | Verde jade |
| +1 | Corazón | Verde claro |
| 0 | Círculo vacío | Gris |
| −1 | Corazón roto | Naranja |
| −2 / −3 | Corazón roto doble | Rojo mate |
Más texto ("le encanta", "le agrada", "indiferente", "le incomoda", "lo detesta") para accesibilidad.

## 8. Entregables previstos
Hoja de iconos en PNG y SVG por tamaño, versión color y monocromo, y una tabla de nombres de archivo (`ico_dinero.png`, `ico_energia.png`, `ico_estado_feliz.png`, etc.).

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/diseno/_indice|diseno]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

