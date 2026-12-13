---
tipo: nota
proyecto: juego-citas
actualizado: 2026-12-04
descripcion: Historia de juego-citas; la entrada más nueva arriba. Solo se añade.
---
# juego-citas · bitácora

Entrada nueva arriba. Estado actual: [[juego-citas/ultimo-avance|último avance]].

## 2026-12-13 · claude-code · arte nuevo desde la portada (T-055)
- Modelo: Opus 5.5 (+ agy Gemini 4 Hydrogen low para imágenes). Costo: no medido.
- Menú con la portada `IMG-inicio.jpeg` y degradado lateral (`Main.gd` `mostrar_menu`); portada vieja en `arte-anterior/ui/`.
- Mapa de hablantes ampliado con chela, anselmo y lupe (`_char_id`).
- Fichas y dirección de arte reescritas al estilo de la portada; `CLAUDE.md` actualizado.
- Herramientas en `herramientas/arte/`: recortes `ref_*.png`, `generar.sh`, `lote.sh`, `instalar.py`, `captura.gd` (captura del juego sin abrir el editor).
- Nano Banana (`generate_image` de agy) devolvió HTTP 500 en todos los intentos del 13-dic (00:00 a 00:10). Leonardo canceló el lote; la generación queda en pausa. Cambios subidos a GitHub para informar a la colaboradora.

## 2026-12-06 · claude-code · subida a GitHub
- Modelo: Haiku 5.5. Costo: no medido.
- Se instaló `.gitignore` (excluye `build/`, `.godot/`, `.claude/settings.local.json`) e inicializó git en `juego-citas`.
- Primer commit subido a repo **privado** `L-S-DJ/juego-citas` (rama `main`), con autor noreply de la cuenta de GitHub.
- Invitación enviada a `cremita222` con permiso de escritura. Pendiente de aceptación.
- Ejecutables grandes (`build/`) fuera del repo; posible Release más adelante.

## 2026-12-04 · claude-desktop · creación
- Se crea la bitácora y el primer `ultimo-avance.md`, armado con `CLAUDE.md`, reportes y archivos recientes.

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/_indice|juego-citas]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

