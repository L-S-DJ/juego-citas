# ESTADO ACTUAL · El Dandy (juego de citas 2D)

> Última actualización: 2026-12-06. Este archivo concentra TODO para retomar sin el chat.

## Qué es
Juego de citas 2D **El Dandy**, comedia+tragedia, ambientado en la CDMX, para **Steam**. Motor **Godot 4.7**. Arte **estilo Ghibli** (aprobado por Leonardo).

## Estado (jugable)
- **Ejecutable**: `build/ElDandy.exe` (~164 MB). Menú (Jugar · Cargar 3 ranuras · Cómo jugar · Créditos · Salir), motor de **elecciones**, HUD (Día/Dinero/Energía), **personajes visibles en el diálogo**, **botones con estilo**, **portada** de menú, 3 ranuras de guardado.
- **Versión web**: `build/ElDandy.html` (doble clic en navegador).
- **Arte COMPLETO**:
  - 60 fondos Ghibli: `game/assets/fondos/bg_<loc>_<variante>.png` (día/noche/lluvia/tormenta/atardecer/amanecer…).
  - 48 retratos: `game/assets/personajes/ch_<char>_<expr>.png` (8 personajes × 6 expresiones: neutral, feliz, triste, enojado, sorprendido, sonrojado).
  - Portada: `game/assets/ui/portada.png`.
  - Todos cuadrados 640×640, estilo Ghibli.
- **Historia v0.8**: 44 escenas en `game/historia.json` (~30-45 min, **muestra**). 3 finales: bueno "Sin máscaras", solo "El sastre de sí mismo", malo "Todas se enteran".

## Reparto
- Protagonista: **Carmelo** ("El Dandy", call center).
- Chicas: **Lila** (Coyoacán, ilustradora), **Dalia** (Roma, tatuadora), **Rosy** (Garibaldi, cantante), **Valeria** (Polanco, ejecutiva), **Cami** (Narvarte, colega del call center).
- Otros: **Beto** (amigo), **Barrera** (jefe). + chica "castigo" (Chela).

## Pipeline de arte (para retomar)
- **ComfyUI Desktop (Windows)** en `127.0.0.1:8188`. Modelo **ghibli-diffusion-v1.ckpt** (install "ComfyUI (1)").
- Workflows por imagen: `C:\ClaV1.1-tools\wf\<id>.json` (ids en `ids.txt`).
- Scripts: `C:\ClaV1.1-tools\batch3.py` (auto-sanador), `queue_all.py` (encola todo). Salidas de ComfyUI en O1/O2 → copiar a game/assets.
- Fondos: txt2img 640×640. Personajes: img2img desde fotos `docs/diseno/referencias/chicas/chica-01..05.png` (copiadas al input de ComfyUI como lila/dalia/rosy/valeria/cami.png) + Carmelo/Beto/Barrera por txt2img.
- **GPU: RTX 2050 4GB** → lento/inestable; conviene usar la **cola server-side de ComfyUI** + copia por archivo de salida.
- **Export**: `C:\ClaV1.1-tools\godot --headless --path game --export-release "Windows Desktop" ../build/ElDandy.exe` (templates 4.7.2 ya instaladas en ~/.local/share/godot/export_templates).

## Reglas de modelos (Leonardo)
- **Cero OpenAI y cero Fable.** Usar solo **Claude Pro** (Claude Code, Sonnet) + **DeepSeek** (Gea/OpenClaw) + **ComfyUI local** (gratis). Estilo arte = Ghibli (no hiperrealista).

## Pendiente para Steam
1. Ampliar historia de "muestra" a **1.5h+** (más días/rutas con las 5 chicas, más finales) e integrar en historia.json.
2. **Página de Steam** + tráiler + demo (Next Fest).
3. Audio + pulido/transiciones.
4. Opcional: parallax/partículas para fondos con movimiento, y AnimateDiff.

## Ubicaciones
- Proyecto: `C:\Users\lykcu\Desktop\ClaV1.1\juego-citas`
- Docs: docs/ · Código: game/ · Builds: build/ElDandy.exe y build/ElDandy.html

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/_indice|juego-citas]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

