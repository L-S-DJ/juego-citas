# El Dandy · juego de citas 2D (proyecto de Leonardo)

## Resumen
- Novela visual / juego de citas 2D por elección de respuestas, para **PC, distribuido en Steam**.
- Título: **El Dandy** (confirmado por Leonardo).
- Motor propuesto: **Godot 4** (pendiente de confirmar viabilidad; ver docs/01-diseno-juego.md).
- Ambientado en la **Ciudad de México**: colonias, metro, comida y referencias reales.
- Protagonista: **"El Dandy"** (nombre real por definir), un hombre elegante que trabaja en un call center.
- Reparto: **5 chicas** (las 5 imágenes de referencia) + 1 "chica castigo" cómica. Nombres provisionales.
- **Tono: comedia y tragedia** (tragicomedia).
- **Jugabilidad central: elegir respuestas**; según la respuesta, avanza la siguiente acción de la historia. Las decisiones administran dinero, tiempo, energía y atención con las chicas.
- Elemento clave: **celular interactivo** (mensajes y llamadas con las chicas).
- **Compras esporádicas** (regalos) y **ropa/accesorios** que suben la afinidad con una chica u otra según sus gustos.
- Historia con **múltiples ramas y desenlaces**.
- **Respaldos (backups)**: el jugador debe poder guardar, cargar y respaldar su partida.
- **Arte**: anime semirrealista ilustrado (contorno negro, cel-shading, colores saturados), tomado de la portada `imagenes/IMG-inicio.jpeg` (2026-12-13). Ver docs/diseno/00-direccion-de-arte.md §2.

## Documentos
- docs/00-historia.md · biblia narrativa: premisa, personajes, ramas y finales. La desarrolla historia.
- docs/01-diseno-juego.md · GDD: elección de respuestas, economía, afinidad, celular, compras y ropa, guardado/backups, versiones. Lo desarrolla jugabilidad.
- docs/02-marketing.md · plan de marketing y lanzamiento en Steam. Lo desarrolla marketing.
- docs/03-monetizacion.md · monetización (compra única + DLC, a confirmar).
- docs/04-plan-desarrollo.md · roadmap, fases e hitos hasta Steam.
- docs/05-flujo-desarrollo.md · diagrama de flujo del desarrollo (Mermaid).
- docs/06-equipo-subagentes.md · roles de los subagentes y flujo de trabajo.
- docs/00-referencias-visuales.md · diagrama de Leonardo y las imágenes de las chicas.

## Subagentes (carpeta .claude/agents/)
- historia · escribe y amplía la biblia narrativa (comedia + tragedia).
- juez-historia · revisa coherencia, ramas y finales.
- jugabilidad · mecánicas de elección, economía, guardado y balance.
- diseno · arte hiperrealista-anime, UI/UX, fichas visuales.
- mapas · escenarios y ubicaciones de la CDMX.
- marketing · página de Steam, wishlists y campaña.

## Estado
- Ver **ESTADO.md** (resumen completo, jugable y pendiente).

## Reglas
- Nada se publica, se paga, se sube a Steam ni se envía a terceros sin aprobación explícita de Leonardo.
- No guardar llaves, contraseñas, tokens, cuentas de Steam ni datos de pago en ningún archivo de esta carpeta.
- Antes de cambiar código, explicar el plan y esperar el OK de Leonardo.
- Documentos en español. Textos visibles en la tienda y en anuncios: tono formal "usted" por defecto.
- Referencias a la CDMX: usar nombres reales de lugares públicos; no usar marcas registradas ni personas reales.
- El arte se genera en el estilo de la portada (Nano Banana vía `agy`, `herramientas/arte/`); no copiar material con derechos.

## Enlaces
- [[juego-citas/docs/00-historia|Biblia de historia]]
- [[juego-citas/docs/01-diseno-juego|Diseño de juego]]
- [[juego-citas/docs/revisiones/revision-historia-2-2026-11-29|Segunda revisión de historia]]

