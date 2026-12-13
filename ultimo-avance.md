---
tipo: nota
proyecto: juego-citas
actualizado: 2026-12-13
descripcion: Estado de El Dandy: estilo nuevo desde la portada (menú listo, fichas actualizadas); generación de modelos en pausa por error 500 de Nano Banana.
---
# El Dandy · estado actual

## Dónde estamos
- **Arte nuevo (T-055, 2026-12-13):** la portada `imagenes/IMG-inicio.jpeg` define el estilo (anime semirrealista, contorno negro, cel-shading).
  - Menú: usa `game/assets/ui/portada.jpg` a pantalla completa con degradado a la izquierda. Verificado con captura en Godot 4.7.2.
  - Fichas actualizadas (fila "Diseño 2026-12"): [[juego-citas/docs/diseno/02-fichas-chicas|chicas]], [[juego-citas/docs/diseno/03-protagonista|protagonista]], [[juego-citas/docs/diseno/00-direccion-de-arte|dirección de arte]] §2.
  - Reparto en la portada: Carmelo (frente), Lila (pelo lila/rosa), Cami (lentes redondos), Rosy (pelo negro largo), Valeria (pelo azul marino, saco), Dalia (ondulado, señal de paz), Chela (manchas, manos en mejillas).
  - **Generación en pausa (cancelada por Leonardo el 13-dic):** `generate_image` de `agy` respondió HTTP 500 en todos los intentos (servicio de Google). No se generó ninguna imagen; los personajes y fondos del juego siguen siendo los anteriores.
  - Para retomar: `cd herramientas/arte && ./lote.sh` (necesita `agy` con sesión), luego `python herramientas/arte/instalar.py` (quita el fondo verde y archiva lo viejo en `arte-anterior/`).
  - Alcance aprobado: 1 modelo por personaje (11: 7 principales + Beto, Barrera, don Anselmo, Tía Lupe) + primer fondo (`bg_callcenter_dia`). Expresiones y demás fondos: después.
- **Repositorio:** https://github.com/L-S-DJ/juego-citas (privado). `build/` y `game/.godot/` fuera.
- **Biblia narrativa:** aprobada con cambios; 3 parciales (C4, C6, C8). GDD sin variables nuevas.

## Pendientes
1. Retomar la generación de las 12 imágenes cuando Nano Banana responda, e instalarlas (T-055, en pausa).
2. Leonardo: aprobar los modelos antes de generar expresiones (6 por personaje) y fondos.
3. Leonardo: confirmar que cremita222 aceptó la invitación.
4. `historia`: cerrar R1, R3, R4 y C4/C6/C8. `jugabilidad`: variables nuevas al GDD.
5. Documentar el prototipo `game/` (T-012).

## Relacionado
- [[juego-citas/bitacora|Bitácora]] · [[_agentes/TABLERO|Tablero]]

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/_indice|juego-citas]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

