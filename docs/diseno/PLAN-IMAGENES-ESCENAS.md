# Plan de assets visuales · fondos, escenas y personajes (a aprobar)

> Estilo: **Ghibli-Diffusion** (aprobado) vía **ComfyUI local** (RTX 2050). Este documento PLANEA; no se genera nada hasta tu OK.

## 1. Inventario de FONDOS (escenarios) — con variante de hora/clima y movimiento
| id | Locación | Variantes | Movimiento (cómo animarlo) |
|---|---|---|---|
| callcenter | Oficina de call center | día | parpadeo de luces fluorescentes, gente difusa, ventilador |
| calle | Calle CDMX | día / noche / lluvia | carros, neones, lluvia, vapor |
| cantina | Cantina tradicional | noche | neón, humo, luz cálida tenue |
| oficina | Oficina del jefe Barrera | día | luz, polvo flotando, reloj |
| mercado | Tianguis / mercado | día | papeles picados, gente, sol |
| cafe | Café | día / tarde | vapor de café, luz de ventana, plantas |
| antro | Expo/antro Roma | noche | neones, luces de color |
| banco | Banco / cajero | día | luz fría, gente |
| parque | Parque (Chapultepec) | día / atardecer | hojas al viento, nubes, pájaros |
| recamara | Recámara | noche → amanecer | cortina, luz tenue, polvo |
| casa | Cuarto de Carmelo | noche | luz de TV, lámpara |
| transporte | Metro / camión | día/noche | movimiento de fondo, luces |
| azotea | Azotea CDMX | atardecer / noche | cielo, luces de ciudad, viento |
| sastreria | Sastrería del papá | día | telas, polvo, luz de ventana |
| final_* | 3-4 fondos de final | según final | según escena |

## 2. Inventario de PERSONAJES
Protagonista: **Carmelo**. Chicas: **Lila, Dalia, Rosy, Valeria, Cami**. Secundarios: **Beto, Barrera, don Anselmo (papá), Tía Lupe, Chela (castigo)**.
Por personaje:
- **Pose base** de conversación (busto) en Ghibli.
- **Expresiones**: neutral, feliz, triste, enojada, sorprendida, sonrojada, pensativa.
- **Capas para "hablar/vivir"**: ojos (abierto/medio/cerrado → parpadeo) y boca (cerrada/medio/abierta → lip-flap al avanzar texto).
- **Outfits**: 2-3 por chica (casual, elegante, trabajo/casa).
- **Variante de ánimo**: postura relajada/tensa (opcional).

## 3. Fondos CON MOVIMIENTO — cómo se hace
**Opción A (recomendada): parallax por capas + efectos en Godot.**
- Cada fondo se separa en capas: cielo / lejano / medio / cerca / primer plano.
- En Godot: leve paneo/zoom (Ken Burns), parallax al mover cámara, y **partículas** (lluvia, hojas, humo, neón, luces). Ligero, nítido, editable, cabe en Steam.
**Opción B: AnimateDiff** (video-loop generado con IA).
- Más pesado, menos control, archivos grandes; útil solo para tomas clave (intro, finales).

## 4. Personajes con vida (hablar/parpadear)
- Retrato Ghibli por **img2img** (desde foto/hoja) para fidelidad.
- Separar **cuerpo + ojos + boca** (capas). En Godot: parpadeo aleatorio + boca animada al pasar el diálogo (lip-flap). Emoción → swap de cejas/boca.
- (Krita sirve para retoques finos de capas si hace falta.)

## 5. Pipeline
1. **Fondos**: ComfyUI txt2img (Ghibli) → 1 imagen por locación/variante → capas para parallax (o Ken Burns + partículas en Godot).
2. **Personajes**: ComfyUI img2img (foto/hoja) → retrato → capas ojo/boca (script/Krita) → Godot.
3. **UI**: menú/fondo, botones, iconos (dinero, energía, afinidad, reloj), ranuras.
4. **Integración**: `historia.json` referencia cada asset; Godot los carga; prueba jugable.

## 6. Almacenamiento (listo para usar al ejecutar)
```
game/assets/fondos/<loc>_<hora>_<clima>.png  (+ <loc>_<capa>.png para parallax)
game/assets/personajes/<char>/<pose>_<exp>.png, ojos_*.png, boca_*.png
game/assets/ui/...
```
El motor busca estos archivos por id; si falta, placeholder.

## 7. Estimado y fases
- **Fondos**: ~15 locaciones × 1-3 variantes ≈ 25-40 imágenes (+ 3-5 capas c/u para parallax).
- **Personajes**: ~9 × 6 expresiones × 2 outfits ≈ 100+ retratos (+ capas ojo/boca).
- **Fases**: A) fondos estáticos → B) parallax/efectos → C) retratos personajes → D) capas anim (hablar/ojos) → E) UI → F) integración y prueba.

## 8. Decisiones que necesito aprobar
1. **Movimiento de fondos**: ¿**A) parallax + partículas en Godot** (recomendado) o **B) AnimateDiff** (video)? ¿O A + B solo para tomas clave?
2. **Variantes**: ¿cuántas por fondo (día/noche/lluvia) o solo la principal?
3. **Personajes animados**: ¿capas ojo/boca (hablar/parpadear) para todos, o solo las 5 chicas?
4. **Orden**: ¿empiezo por **fondos** (todos) y luego personajes, o por **Lila completa** como piloto?

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/diseno/_indice|diseno]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

