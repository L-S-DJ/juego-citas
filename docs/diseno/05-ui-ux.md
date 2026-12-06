# 05 · UI/UX · pantallas y controles · BORRADOR, NO APROBADO

> Coherente con docs/01-diseno-juego.md (pantallas y recursos). Resolución de diseño **1920×1080 (16:9)**; adaptable a 16:10 y a Steam Deck (1280×800). Wireframes en ASCII; no son arte final.

## 1. Principios
1. **El diálogo manda**: retrato y texto siempre claros; la UI se aparta.
2. **Una decisión a la vez**: máximo 4 respuestas; cada una muestra su costo cuando lo hay (tiempo, dinero, energía) con iconos.
3. **Consecuencia visible, no spoiler**: se anuncian costos, no resultados.
4. **Fácil de guardar**: guardar, cargar y respaldar a máximo dos clics.
5. **Todo reversible hasta confirmar**: compras y citas piden confirmación.

## 2. Mapa de pantallas
```
Menú principal ─┬─ Nueva partida ─ Día (gestión)
                ├─ Continuar / Cargar
                ├─ Respaldos (exportar/importar)
                ├─ Galería (CG y finales)
                ├─ Opciones
                └─ Salir
Día (gestión) ─┬─ Diálogo / Elección
               ├─ Celular ─ Mensajes · Llamadas · Compras (regalos) · Banco
               ├─ Call center (llamada)
               ├─ Mapa de la ciudad (citas)
               ├─ Tienda de ropa ─ Inventario de ropa (maniquí)
               ├─ Perfiles (afinidad por chica)
               └─ Pausa (guardar, cargar, opciones)
```

## 3. Pantallas

### 3.1 Menú principal
Fondo: la ciudad al atardecer, silueta del Dandy en azotea mirando el Ángel; logotipo arriba a la izquierda. Menú vertical a la izquierda (6 botones). Versión del juego abajo a la derecha. Música suave, ligera animación de nubes.

### 3.2 Diálogo y elección
```
┌─────────────────────────────────────────────────────┐
│ [Día 14 · Mar]            [$ 2,340] [⚡ 68] [⏱ 3/5] │  ← HUD discreto
│                                                     │
│                 (retrato de la chica)               │
│                                                     │
│ ┌─────────────────────────────────────────────────┐ │
│ │ LILA                              [☺ ánimo]      │ │
│ │ "Ah… no sabía que venías… ¿te quedas?"          │ │
│ └─────────────────────────────────────────────────┘ │
│  ┌───────────────────────────────────────────────┐  │
│  │ 1 · Quedarme contigo.            [⏱1] [$0]    │  │
│  │ 2 · Tengo prisa; luego te escribo. [⏱0]        │  │
│  │ 3 · Mentir: "Tengo un compromiso."  [⚠]        │  │
│  └───────────────────────────────────────────────┘  │
│ [Auto] [Historial] [Saltar leídos] [Guardar] [Menú]│
└─────────────────────────────────────────────────────┘
```
- Caja de diálogo: 22 % inferior, panel crema con borde en color de la chica.
- Nombre en versalitas; **etiqueta de emoción** (icono de ánimo) opcional.
- Monólogo interior (Dandy): cursiva, panel azul marino.
- Respuestas: tarjetas numeradas; el icono ⚠ marca una **mentira** (opción moral), solo si el diseño narrativo lo permite (confirmar con historia si se anuncia).
- Cambio de afinidad: corazón pequeño con "+" o "−" sobre el retrato (sin cifras exactas por defecto; opción "mostrar números").
- Historial: lista de las últimas 100 líneas con las elecciones tomadas.
- Teclas: Espacio/Enter avanzar, 1 a 4 elegir, H historial, S guardar rápido, Esc pausa.

### 3.3 Gestión de día
Pantalla que se abre al comenzar el día y entre bloques.
```
┌──────────────────────────────────────────────────────┐
│ DÍA 14 · Martes · Mes de octubre      [$] [⚡] [🔒deuda] │
├──────────────┬───────────────────────────────────────┤
│ Calendario   │  Bloques de hoy                       │
│ (semana)     │  ▸ Mañana: Call center (obligatorio)  │
│ ★ fechas     │  ▸ Tarde: [Cita] [Descanso] [Compras] │
│   señaladas  │  ▸ Noche: [Horas extra] [Cita] [Casa]  │
│              │                                       │
│ Pendientes:  │  Chicas disponibles hoy: (retratos)   │
│ · Regalo Lila│  Lila ●  Dalia ○  Rosy ●  Valeria ○ … │
└──────────────┴───────────────────────────────────────┘
```
- **Bloques de tiempo** visibles (cuántos quedan) y su costo en energía.
- Fechas señaladas con estrella dorada (cumpleaños, Día de Muertos, Guadalupe, posada, aguinaldo, Nochebuena).
- Disponibilidad de cada chica con círculo lleno/vacío **y** texto ("ocupada: ensayo").
- Alerta de renta/cuotas en cinta roja con icono (no solo color).

### 3.4 Call center (llamadas)
Se juega con elecciones, no es un minijuego aparte.
```
┌──────────────────────────────────────────────────────┐
│ LÍNEA DIRECTA SERVICIOS      Cola: 4 · Tiempo: 02:10  │
│ ┌────────────────┐  ┌────────────────────────────────┐ │
│ │ Cliente: sra.  │  │ "¡Me cobraron dos veces!"      │ │
│ │ Ibarra  [😠]   │  │                                │ │
│ │ Paciencia ▮▮▯▯ │  │ 1 · Disculpa y verificación    │ │
│ └────────────────┘  │ 2 · Culpar al sistema          │ │
│  Barrera (post-it): │ 3 · Prometer "ahorita lo…"     │ │
│  "Meta del día 18"  │                                │ │
└──────────────────────────────────────────────────────┘
```
- Medidor de **Paciencia del cliente** (corazones o gotas de sudor) y **Cola** de llamadas.
- Mensajes de Barrera como post-its animados.
- Resultado: pantalla de **desempeño** (bono, REP, energía) con icono y texto.
- Reducir la tensión: la pantalla es más fría (modo Oficina) para que el jugador sienta el cambio al salir.

### 3.5 Celular interactivo
Se abre con **Tab** o con el botón de teléfono. Es un panel vertical que ocupa el 40 % derecho; el juego se pausa.
```
┌─────────────┐
│ 12:40  ▮▮▮  │
│ [💬][📞][🛒][🏦]│  ← Mensajes · Llamadas · Compras · Banco
│ Lila  ·  2  │  ← lista con burbuja de no leídos
│ Dalia ·  1  │
│ Barrera ·!  │
└─────────────┘
```
- **Mensajes**: hilos por contacto con color propio; tres botones de respuesta (sincero · evasivo · mentiroso, rotulados).
- Indicador "visto" y "escribiendo…" para dar tensión (comedia y tragedia).
- **Llamadas**: pantalla de llamada con foto de la chica, botones Contestar, Ignorar, Mandar a buzón (ignorar cuesta afinidad).
- **Compras**: catálogo de regalos con las **etiquetas de gusto** (ver §3.7).
- **Banco**: saldo, deuda, cuotas del traje a crédito, historial de gastos.
- El teléfono de don Anselmo suena en los peores momentos: tono y vibración distintos (ver 06).

### 3.6 Mapa de la ciudad (elegir cita)
Mapa ilustrado de la CDMX con las colonias en su color-ciudad (04 §2). Cada lugar: nombre, chica sugerida, tiempo de traslado (bloques) y costo. Se elige la chica y luego el lugar; las compatibilidades se marcan con corazones.

### 3.7 Tienda de ropa
```
┌──────────────────────────────────────────────────────┐
│ [Todo][Saco][Cuello][Detalles][Calzado][Muñeca]  $ 2,340│
├───────────┬──────────────────────────────────────────┤
│ Catálogo  │  (maniquí del Dandy con prenda probada)  │
│ ▢ Cárdigan│  Cárdigan pastel · $800                  │
│ ▢ Chaleco │  Le gusta a: ☺ Lila (+2)  ☺ Cami (+1)     │
│ ▢ Mancuern│  Le resta: ☹ Rosy (−1)                    │
└───────────┴──────────────────────────────────────────┘
```
- Textos de venta con "usted".
- **Etiquetas de gusto**: aparecen solo para las chicas cuyo gusto el jugador ya descubrió (el resto muestra "?"), de modo que explorar vale la pena. Confirmar con jugabilidad cómo se descubren.
- Botones: Probar · Comprar · Comprar a crédito (traje) con aviso de cuota.
- Precios y balance: de jugabilidad.

### 3.8 Inventario de ropa
Maniquí de cuerpo completo a la derecha; a la izquierda, ranuras por capa (torso, cuello, detalles, cabeza, muñeca, pies). Se arrastra o se elige con teclado; **vista previa** con la chica seleccionada para ver sus reacciones (iconos de gusto). Guardar **conjuntos** (hasta 6 "looks").

### 3.9 Perfiles y afinidad
Tarjetas de cada chica: retrato, nombre, **barra de afinidad** (5 niveles con nombre: Desconocida, Conocida, Amiga, Cercana, Pareja), últimos eventos, gustos descubiertos, regalo del día. Chela aparece como **tarjeta cómica** al desbloquearse.

### 3.10 Guardado, carga y respaldos
- Ranuras con **captura de pantalla, día, dinero y chica favorita**.
- Autoguardado marcado con icono de disquete y etiqueta "Auto".
- **Respaldos**: botón "Exportar respaldo" (archivo `.dandy`) y "Importar respaldo"; confirmación con advertencia clara; indicador de Steam Cloud (sincronizado / pendiente).
- Mensaje de confirmación con fecha y hora; nunca sobrescribir sin confirmar.

### 3.11 Opciones
Audio (música, efectos, voz si existe), texto (velocidad, tamaño, opacidad), pantalla (ventana, completa, escala UI), accesibilidad (alto contraste, daltónico, reducir movimiento), controles (reasignar), idioma (es; otros en el futuro).

### 3.12 Pantalla de final
CG del final, título del final ("Tinta compartida"), resumen de decisiones clave, **logros desbloqueados**, botones: Galería, Reiniciar, Menú.

## 4. Controles
| Acción | Teclado/ratón | Mando |
|---|---|---|
| Avanzar | Espacio / Enter / clic | A |
| Elegir respuesta | 1 a 4 / clic | D-pad + A |
| Historial | H / rueda arriba | LB |
| Celular | Tab | Y |
| Guardar rápido | F5 | Start+X |
| Cargar rápido | F9 | Start+Y |
| Pausa | Esc | Start |
| Saltar texto leído | Ctrl | RB |
| Auto | A | X |

Compatible con Steam Input; sin acciones que exijan reflejos.

## 5. Legibilidad (listas de verificación)
- Texto ≥ 28 px (a 1080p) para diálogo; ≥ 24 px a 800p.
- Texto nunca sobre zonas con detalle sin panel.
- El panel de diálogo no tapa la **cara** de la chica.
- Iconos con texto en tooltips.
- HUD: máximo 5 indicadores a la vista (dinero, energía, tiempo, día, deuda si > 0); el resto, en el celular y en perfiles.
- Notificaciones: máximo 2 a la vez, 4 s cada una, apilables en el historial.

## 6. Pendientes con otros roles
- **jugabilidad**: qué variables se muestran al jugador (MENT, REP, ESTILO, SASTRERIA, PAPA_AYUDA) y si las mentiras se marcan en las opciones.
- **historia**: advertencias de contenido y nombres de niveles de afinidad.
- **mapas**: lista final de ubicaciones para el mapa de la ciudad.

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/diseno/_indice|diseno]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

