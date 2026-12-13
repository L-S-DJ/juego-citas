# 00 · Dirección de arte · El Dandy · BORRADOR, NO APROBADO

> Autor: diseno. Insumos: 5 imágenes de referencia (chica-01 a 05), estilo-ejemplo.png, docs/historia/02, 07 y 08, docs/01-diseno-juego.md.
> Estado: guía previa al código. Nada de esto se publica sin aprobación de Leonardo.

## 1. Concepto en una frase
**"Un cuadro viejo con celular"** (frase de Dalia): elegancia de sastrería sobre una CDMX real, con rostros realistas de ojos expresivos de anime y una luz que pasa de la comedia cálida a la tragedia azul verdosa.

## 2. Estilo: anime semirrealista ilustrado (actualizado 2026-12-13)
> **Fuente única del estilo:** `imagenes/IMG-inicio.jpeg` (portada del menú, Leonardo, 2026-12-12). Sustituye al estilo "hiperrealista-anime" y al "Ghibli" anteriores. Recortes por personaje en `herramientas/arte/ref_*.png`.

| Elemento | Regla |
|---|---|
| Proporciones | Realistas (cabeza 1/7). Ojos anime grandes y expresivos, iris con brillo doble; narices y bocas sencillas. Adultos siempre. |
| Línea | **Contorno negro limpio y marcado** en todo: rostro, pelo, ropa y fondo. Grosor medio y uniforme. |
| Color y sombra | *Cel-shading* suave: base + una sombra + un brillo. Colores **saturados y cálidos**; rubor rosado en mejillas. |
| Luz | Día claro, cielo azul con nubes blancas; luz cálida lateral. La tragedia (modo Sombra, §5) cambia la luz, no el trazo. |
| Cabello | Firma de cada personaje: mechones grandes con banda de brillo y contorno negro. |
| Fondos | CDMX detallada e ilustrada con el mismo contorno: edificios de cristal, Reforma, el Ángel, árboles. Sin fotos, sin marcas, sin letreros reales. |
| Cámara | Retrato de cintura arriba en 3/4 (diálogo), plano abierto (lugares). |
| Generación | Nano Banana (`generate_image` de Antigravity `agy`), siempre con la portada y el recorte del personaje como referencias. Script: `herramientas/arte/lote.sh`. |

### 2.1 Qué tomamos de estilo-ejemplo.png
Ilustración de tono melancólico: paleta **verde azulado apagado + ocre crema**, línea suelta, sombras densas y un "monstruo" de pelo oscuro que representa lo que la persona esconde mientras sonríe. Es la referencia del **modo Sombra** (sección 5): se activa en escenas de tragedia (ataque de pánico de Lila en Xochimilco, la sastrería, rupturas). Comedia y tragedia en la misma imagen: la chica sonríe, el fondo no.

## 3. Reglas de fidelidad y de legalidad (obligatorias)
1. **Fidelidad = paleta, peinado, accesorios y actitud**. Las imágenes de referencia son fotografías de personas reales: **no se reproduce su rostro ni su identidad**. Cada chica se rediseña con rasgos faciales propios (forma de mandíbula, nariz, ceja y boca distintas) y se verifica lado a lado que no se parezca a la foto.
2. **Sin marcas ni derechos**: la calcomanía de la nariz de Lila (chica-01) y la del bikini de Cami (chica-05) son un personaje de marca registrada; se sustituyen por mascotas originales (ver fichas). El peluche de Dalia (chica-02) se rediseña como personaje propio. La marca de agua de chica-03 no se usa. Sin logos reales, sin fondos con marcas.
3. **Todas son adultas** (23 a 29 años) y se dibujan así, sin rasgos infantiles.
4. **Vestuario de juego no explícito**. Las referencias 03 y 05 muestran corsé y ropa de playa; el vestuario base del juego es de calle y de cita (blusa-corsé con cobertura, hoodie, camiseta). Sin desnudez ni poses sexualizadas. **Pendiente de Leonardo**: confirmar este criterio (también importa para clasificación por edad en Steam).
5. **Tatuajes**: se conservan como rasgo de identidad de Dalia, Rosy y Cami con diseños **originales** (no copiar el diseño de la foto).
6. **Chela**: la ficha no usa rasgos negativos; el humor recae en sus modales y en la vanidad del Dandy (ver 02-fichas-chicas).
7. Lugares reales públicos solo (docs/historia/07). Letreros genéricos o ficticios.

## 4. Paleta maestra
| Rol | Nombre | HEX |
|---|---|---|
| Base El Dandy | Azul marino sastre | #1B2A49 |
| Acento El Dandy | Dorado de fantasía (reloj) | #C9A227 |
| Papel / diálogo | Crema | #F4EBDD |
| Tinta | Casi negro tibio | #1E1A1D |
| Alerta / dinero en rojo | Rojo mate | #C4423A |
| Éxito | Verde jade | #2F8F6B |
| Tragedia (modo Sombra) | Verde azulado | #2E4D52 |
| Tragedia ocre | Ocre apagado | #D9C08A |
| Ciudad (cielo CDMX) | Gris lluvia | #8E9AA6 |

### Paleta personal de cada chica (se usa en retrato, cajas de nombre, mensajes y marcos)
| Chica | Principal | Secundario | Acento | Fondo característico |
|---|---|---|---|---|
| Lila | Lila #9B7FD1 | Rosa #E083B0 | Verde menta #6FBF9A | Gris nube #B8BDC6 |
| Dalia | Negro tinta #15131A | Naranja #F28A3B | Verde neón #1FD8A0 | Degradado naranja a verde |
| Rosy | Rosa palo #E8A6A0 | Rojo #C2272D | Dorado #D9A93B | Azul marino y amarillo |
| Valeria | Negro terciopelo #1C1A1F | Coral #EE7F78 | Plata #C9CED6 | Coral liso |
| Cami | Negro #232227 | Rojo hilo #D23B3B | Azul cuadro #5A7FC4 | Pared blanca cálida #EDE7DD |
| Chela | Mostaza #D9A02B | Rojo lucha #B5342B | Verde mercado #5E9E4B | Colores de puesto de mercado |

## 5. Iluminación y modos visuales
| Modo | Cuándo | Luz | Paleta | Línea |
|---|---|---|---|---|
| **Día** (comedia) | Citas, ciudad, mercados | Luz suave de ventana o sol alto, rebote cálido | Saturada y amable | Fina |
| **Noche neón** | Cantinas, Garibaldi, call center nocturno, Cami | Neón rosa/azul, fuentes de luz coloreada en el rostro | Alto contraste, magenta y cian | Fina |
| **Hora dorada** | Finales buenos, Ángel al amanecer | Contraluz anaranjado | Ámbar y rosa | Fina |
| **Oficina** | Call center | Fluorescente frío, verdoso, plano | Gris azulado, ocre de escritorio | Media |
| **Sombra** (tragedia) | Pánico de Lila, sastrería, finales malos | Luz dura lateral, fondo hundido | Verde azulado #2E4D52 + ocre | Gruesa y suelta (estilo-ejemplo) |

Regla de montaje: el cambio de modo ocurre con un fundido de 0.6 s y un cambio de música; el jugador debe **sentir** el paso de comedia a tragedia.

## 6. Dirección de cada personaje (resumen; detalle en 02 y 03)
| Personaje | Silueta clave | Elemento memorable |
|---|---|---|
| El Dandy | Saco entallado y pañuelo | Reloj dorado de fantasía, zapatos bicolor |
| Lila | Melena partida en dos colores, lentes redondos | Calcomanía en la nariz |
| Dalia | Fleco recto negro, peluche rosa | Tatuajes en hombros y arcoíris |
| Rosy | Cabello larguísimo con raya al centro | Labios rojos, rosa tatuada |
| Valeria | Ondas con luces rubias, hombro girado | Tachuelas brillantes sobre terciopelo |
| Cami | Pelo corto recogido, lentes cuadrados | Arete nasal, pulsera roja de hilo |
| Chela | Presencia grande, ceja que se alza | Sudadera de lucha libre, mochila de mandado |

## 7. Producción de arte (para el equipo futuro)
- **Formato de retratos**: 2048 × 2048 base por expresión, recortes PNG con transparencia; 6 expresiones por chica (neutral, feliz, triste, enojada/molesta, sorprendida, coqueta/tímida) más 1 expresión de **Sombra**.
- **Vestuario**: capas intercambiables (base, ropa, accesorios) para citas distintas.
- **Fondos**: 3840 × 2160 con variantes Día / Noche / (Sombra donde aplique).
- **CG (imágenes especiales)**: una por final (bueno, neutro, malo por chica = 15) más Chela y finales globales; lista en docs/diseno/04-escenarios.md §3.
- **Generación**: sea ilustración manual o asistida por IA, cada pieza se revisa contra el §3 (parecido con foto, marcas, edad aparente, vestuario). Registrar origen y licencia de cada recurso.
- **Fuentes y sonidos**: solo con licencia libre (por ejemplo OFL); anotar la licencia.

## 8. Pendientes para Leonardo
1. Aprobar el criterio de rediseño (no reproducir rostros de las fotos) y el de vestuario no explícito (§3.4).
2. Confirmar si se desea una chica con piel más oscura / diversidad en el reparto; las 5 referencias son de piel clara. Se sugiere ampliar con Chela y secundarios (don Anselmo, Tía Lupe, Beto, Barrera) para reflejar la CDMX.
3. Confirmar la ficha cómica de Chela y su rediseño sin adjetivos negativos.
4. Decidir si el protagonista se ve de frente (retrato) o solo en silueta/perfil. Recomendación: **se ve**, para mostrar el vestuario que compra el jugador.

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/diseno/_indice|diseno]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

