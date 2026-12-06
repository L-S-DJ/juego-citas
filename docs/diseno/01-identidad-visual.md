# 01 · Identidad visual · El Dandy · BORRADOR, NO APROBADO

## 1. Logotipo (concepto, sin dibujar aún)
- Wordmark **EL DANDY** en mayúsculas con serifa de contraste alto (aire de sastrería y cartel de teatro).
- Sello: un **pañuelo de bolsillo** doblado en triángulo sobre la "A", en dorado #C9A227.
- Versiones: principal (marino sobre crema), invertida (crema sobre marino), monocromo, ícono cuadrado (pañuelo solo) para Steam y la barra de tareas.
- Prueba de legibilidad: debe leerse a 120 px de ancho (cápsula pequeña de Steam).

## 2. Tipografías (verificar la licencia antes de incluir)
Solo fuentes de licencia libre (por ejemplo SIL OFL). Todas deben soportar **á é í ó ú ñ ü ¿ ¡**.
| Uso | Candidata | Razón |
|---|---|---|
| Títulos y logo | Playfair Display | Serifa elegante, aire "dandy" |
| Texto de diálogo y UI | Source Sans 3 o Inter | Muy legible a tamaños pequeños |
| Nombres de personaje | Playfair Display en versalitas | Coherencia con el logo |
| Notas manuscritas del celular, post-its | Caveat | Aspecto humano, solo en textos cortos |
| Cifras de dinero | Inter con cifras tabulares | Alineación de columnas |

Escala (a 1080p): diálogo **30 px** · nombre del personaje 26 px · opciones de respuesta 28 px · etiquetas de HUD 22 px · mínimo absoluto 20 px. Interlineado 1.35. Máximo 62 caracteres por línea.

## 3. Estilo gráfico de la interfaz
- **Metáfora**: la UI es un **taller de sastrería** (cartón crema, hilvanes, alfileres, cinta métrica), con el celular como único objeto "moderno".
- Paneles: papel crema #F4EBDD con costura punteada en el borde, sombra suave.
- Botones: etiquetas de tela con esquinas redondeadas 10 px; en foco, alfiler dorado y leve elevación.
- Ornamento mínimo: la historia ya es visualmente rica; la UI no debe competir con los retratos.
- Marcos de personaje: color de la paleta personal (00 §4) en el nombre y el borde del globo.

## 4. Movimiento
| Elemento | Animación | Duración |
|---|---|---|
| Aparición de caja de diálogo | Subida suave con fundido | 0.2 s |
| Texto | Revelado por letra, **velocidad ajustable** (3 niveles + instantáneo) | 30 / 60 / 120 cps |
| Elección | Las opciones entran escalonadas 0.08 s | 0.3 s total |
| Cambio de afinidad | Corazón pequeño que sube y se disuelve | 0.8 s |
| Cambio de modo (Día → Sombra) | Fundido y viñeta | 0.6 s |
| Notificación del celular | Vibración corta de 3 oscilaciones | 0.4 s |
Opción "Reducir movimiento" desactiva sacudidas y fundidos largos.

## 5. Audio (solo coordinación)
La música y los efectos los define otro rol. Aquí solo se anota: un sonido por tipo de notificación (ver 06) y cambio de ambiente al cambiar de modo (00 §5).

## 6. Accesibilidad (obligatorio)
- Contraste mínimo **4.5:1** para texto normal y 3:1 para elementos de UI.
- **Nunca solo color**: afinidad, estado y alerta tienen icono y texto además de color.
- Modo **alto contraste** y modo **daltónico** (deuteranopía y protanopía: sustituir rojo/verde por naranja/azul con iconos distintos).
- Tamaño de texto escalable 100 %, 125 %, 150 %.
- Opacidad ajustable de la caja de diálogo (60 % a 100 %).
- Control total por teclado, ratón y mando.
- Aviso de contenido (ansiedad, duelo, deudas) antes de empezar; coordinar con historia.

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/diseno/_indice|diseno]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

