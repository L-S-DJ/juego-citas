---
tipo: nota
proyecto: juego-citas
actualizado: 2026-11-30
descripcion: Minievento de la Serpiente (Snake) en la PC de Carmelo: beneficios, riesgo de ser descubierto, castigo de tiempo extra, escenas y torneo. Borrador v0.5.
---
# 13 · La Serpiente (minievento en el call center) · BORRADOR, NO APROBADO (v0.5)

> **Idea:** en los "tiempos muertos" entre llamadas, Carmelo puede **distraerse jugando a la Serpiente** (el clásico juego de la culebrita que crece al comer) en su PC. Es un alivio de ánimo con riesgo. Si el jefe lo descubre, lo ponen a trabajar **tiempo extra** (consecuencias en dinero, citas y reputación). **No se escribe código**: este documento define la **regla narrativa**; jugabilidad decide el minijuego. El juego se llama en la ficción **"la Culebrita"** (ficticio); aquí "la Serpiente (Snake)" es el término de Leonardo. Relacionado: [[juego-citas/docs/historia/12-call-center-y-barrera|12]].

## 1. Motivo narrativo
- **Comedia:** el dandy más elegante del piso, con saco y pañuelo, jugando una culebrita de pixeles verdes en la PC.
- **Tragedia:** es su forma de aguantar la monotonía y la angustia (deuda, sastrería). La serpiente que **crece sin parar** y termina **mordiéndose la cola** es la metáfora de sus **mentiras** (MENT): cada vez que miente, la serpiente es más larga en la pantalla final.
- **Dato oculto:** **Barrera tiene el récord de la oficina (1,248)**; lleva once años. Descubrirlo es una de las mejores escenas del juego (ver §7).

## 2. Cuándo se puede jugar
- **Tiempos muertos:** en un día laborable hay **hasta 3** huecos entre llamadas. El jugador puede dejar la pantalla en la cola o abrir "culebrita.exe" (en una carpeta de "Reportes").
- **No se puede** cuando hay una **llamada activa** ni durante la junta de arranque.
- Cada **ronda** consume un tiempo muerto (≈ 10 min de juego); **máximo 3 por día**.

## 3. Beneficios
| Beneficio | Efecto |
|---|---|
| **Ánimo** | +5 por ronda (alivia estrés, cobranza, culpa) |
| **Energía** | +2 por ronda |
| **Récord personal** | Mejora con la práctica; se compara con Beto, Cami y Barrera |
| **Afinidad con Cami** | Si AFI_CAMI ≥ 15, ella lo reconoce como "jugador" y se une (+2 por vez que comparten ronda en el cambio de turno) |
| **Torneo secreto** (Día 39, viernes) | Ver §7 |
| **Desahogo cómico** | Mensajes de la serpiente ("¡Qué hambre!", "No te muerdas la cola") |

## 4. Riesgo de ser descubierto (por ronda)
**Riesgo base: 12 %** por ronda. Modificadores aditivos: **la suma nunca baja de 0 % (piso) ni pasa de 45 % por ronda** (no por día; el máximo diario son 3 rondas). Con Beto, Cami y señales, un jugador prudente llega al piso de 0 %, pero no a un riesgo negativo:
| Factor | Modificador |
|---|---|
| **Cola de espera > 0** (clientes esperando) | +8 |
| **Ronda de Barrera** programada (lunes 9:30, miércoles 11:00, viernes 17:00) | +10 |
| Volumen alto (sonido de la serpiente) | +6 |
| Rondas consecutivas el mismo día (por cada una previa) | +5 |
| **Alt-Tab rápido** (accesorio: teclado de membrana silencioso) | −5 |
| **Beto de campana** (BETO_CONF ≥ 50) | −6 |
| **Cami cubre** (AFI_CAMI ≥ 30, en el traslape de 18:00–19:00 o en horas extra) | −6 |
| REP ≥ 70 (Barrera confía) | −4 |
| BARRERA_CONF ≥ 60 | −4 |
| **Señales de aviso** (sonido de pasos, perfume dulce, sombra) | permiten al jugador reaccionar: si responde, −10 |
**Señales** (pistas diegéticas): olor a perfume dulce, el golpeteo del bolígrafo, la voz "a ver, a ver, a ver" a lo lejos. Beto, de campana, grita "¡Semáforo!" y Carmelo cambia la pantalla.

## 5. Consecuencias si lo descubren (escalera)
Cada vez que lo descubren, **ACTAS** sube y la reacción empeora. **EXTRA_FORZOSO** = bloques de tiempo extra asignados por Barrera.
| Veces | Reacción de Barrera | Tiempo extra forzoso | REP | Otros |
|---|---|---|---|---|
| **1.ª** | "Charla de equipo" y llamada de atención verbal | **2 noches** (hasta las 11 p. m.) | −5 | Sin paga adicional ("reposición de productividad") |
| **2.ª** | **Acta administrativa 1** | **3 noches + 1 sábado** | −10 | ANIMO −10; si Beto cubrió, él también recibe amonestación |
| **3.ª** | **Acta 2** y suspensión de bono | **4 noches** | −15 | Pierde el bono de $300 por 2 quincenas |
| **4.ª** | **Acta 3** (último aviso) | **5 noches** | −20 | **ACTA_3**: DESPEDIDO automático en la siguiente revisión (D50/D75). Si ya pasaron las dos revisiones: **suspensión sin sueldo de 1 quincena** |

### Reglas del tiempo extra forzoso
- Barrera asigna **bloques libres de las próximas 7 días**, **nunca encima de eventos ★** (para evitar callejones).
- Si el jugador tiene citas planeadas, **se cancelan**: AFI −3 por cita (−5 con Valeria y Rosy). **Máximo 2 citas canceladas por descubrimiento** (primero la de la chica con menor AFI): la 2.ª descubierta no borra a la vez las citas de Valeria y Rosy.
- **Negociar:** con **honestidad** (BARRERA_CONF ≥ 40) puede reducir 1 noche (REP −1); con **mentira** (MENT +1) la reduce 1 noche, pero si lo descubren: +1 noche.
- **Cami coincide** con sus noches extra: su turno va de las 18:00 a las 2:00 a. m. y **las noches forzosas se extienden hasta las 11 p. m.** (como las horas extra voluntarias), así que él y ella comparten el piso vacío; Cami se queda a "apoyar" hasta la medianoche. Lado bueno: **AFI_CAMI +2 por noche** (café, memes, risas) y la **Escena de la madrugada de castigo** (escrita en [[juego-citas/docs/historia/15-escenas-pendientes|15 §D1]]). Es el único "premio de consolación".
- **Sin paga:** las noches forzosas no se pagan. Las horas extra voluntarias sí ($350 por bloque, ver 12).
- **Ánimo y ENERGIA:** cada noche forzosa baja ENERGIA −15.

## 6. Escenas de la Serpiente
### SP1 · La primera vez
**NARRADOR:** Las 11:32 a. m. Cola de espera: 0. El Dandy mira la carpeta "Reportes" como quien mira un pastel en una dieta. Dentro hay un archivo: **culebrita.exe**.
**CAMI (mensaje de texto en su celular, la noche anterior):** "Si te aburres, hay algo en Reportes. No lo abras. O sí."
**CARMELO:** *(para sí)* Un caballero no juega en horas de trabajo.
**NARRADOR:** Un cuadrito verde se mueve por una pantalla negra. Come un punto. Crece. Come otro. El Dandy olvida la métrica, la deuda y la sastrería. Dura 90 segundos. Se siente como un bautizo.
**BETO (susurrando):** ¿Qué haces?
**CARMELO:** Análisis de datos.
**BETO:** Ajá. Pásame el teclado.

### SP2 · Primera vez descubierto
**BARRERA:** ¡Montes de Oca!
**CARMELO:** *(tapando la pantalla)* Estoy analizando datos, licenciado.
**BARRERA:** Una serpiente no es un dato.
**CARMELO:** Es un… indicador de crecimiento.
**BARRERA:** *(mirando la pantalla, serio)* Se murió en la pared. Mala técnica.
**CARMELO:** Con todo respeto, es la tercera vez que…
**BARRERA:** Esta noche y mañana, hasta las once. Reposición de productividad. Y por favor, **no coma tan rápido**. La serpiente es paciente.
**NARRADOR:** Beto, desde su silla: "La serpiente es paciente". Lo anota para su micrófono abierto.

### SP3 · Segunda vez (Acta)
**BARRERA:** Esto ya es un hábito. *(le entrega un papel con membrete)* Acta administrativa número uno.
**CARMELO:** Licenciado, no hay necesidad…
**BARRERA:** La culebra se muerde la cola. Usted también.
**NARRADOR:** El Dandy firma. El papel dice "falta de ética digital". Es la primera vez que un documento lo describe como poeta.

### SP4 · La madrugada de castigo (si Cami coincide)
Escrita completa en [[juego-citas/docs/historia/15-escenas-pendientes|15 §D1]]. Las descubiertas 2.ª, 3.ª y 4.ª (Acta 1, Acta 2 con suspensión de bono, Acta 3 con último aviso) están en 15 §D2 a D4.

## 7. Eventos especiales
### SP5 · El torneo secreto (Día 39, viernes 9 de nov, 18:30)
**Cami organiza** un torneo en la cocineta: seis jugadores, un monitor viejo, un premio de $200 en una bolsita. Carmelo puede **entrar o no**.
- **Entrar y ganar** (probabilidad según su récord): AFI_CAMI +8, ANIMO +10, premio $200 en **EFECTIVO**.
- **Entrar y perder:** AFI_CAMI +3 (por participar), ANIMO +3.
- **No entrar:** sin cambios.
- **Riesgo:** un torneo en el cambio de turno tiene 20 % de descubrimiento por Nancy (calidad); si pasa: ACTAS +1 para todos los jugadores. *(Movido al Día 39 para descongestionar los Días 40–50; ya no choca con la consulta de don Reyes del 45 ni con la cena de Lomas del 48.)*

### SP6 · El récord de Barrera (Día 81, convivio navideño)
> Las opciones B y C, el reto de A y el cierre SP7 (variantes por N) están escritas en [[juego-citas/docs/historia/15-escenas-pendientes|15 §D5 y §D6]]. Si el jugador fue despedido, Beto o Cami le cuentan el récord por mensaje (15 §B).
**NARRADOR:** El piso está decorado con esferas de plástico y un nacimiento pequeño. En la oficina de Barrera hay un monitor encendido.
**BETO (susurrando):** Ve a ver qué es eso.
**CARMELO:** Es la oficina del jefe.
**BETO:** Por eso.
**NARRADOR:** En la pantalla, una serpiente verde que ocupa todo el tablero. Un número: **1,248**. Arriba, en letra pequeña: "R. B. 2007".
**BARRERA (entrando con una charola de tamales):** ¿Qué hace en mi oficina, Montes de Oca?
- **(A) Confesar y felicitar:** "Es un récord impresionante, licenciado." → BARRERA_CONF +20; **escena de reto**: Barrera lo desafía a una partida; si Carmelo no se deja ganar (o si pierde con elegancia): +10 más. **ACTAS −1** (borra una; "tregua de Navidad").
- **(B) Mentir:** "Buscaba un corrector." → MENT +1, BARRERA_CONF −5.
- **(C) Delatarlo en el chat del piso:** BARRERA_CONF −40; REP −10; Beto y Cami lo miran con asco. **Nunca recomendado.**
**BARRERA (suave):** Es lo único que sé hacer sin que nadie me diga que lo hago mal.
**NARRADOR:** El Dandy asiente. Por un segundo, los dos hombres no son jefe y empleado. Son dos tipos que tienen una pose y un juego.

### SP7 · El final de la serpiente (metáfora)
**Cierre de partida (pantalla de resumen):** la serpiente de Carmelo es un dibujo con tantos segmentos como **MENT_HISTORICO**. En el epílogo, un guiño cómico: "Tu serpiente midió **N** cuadros. La de Barrera, 1,248."

## 8. Alternativas del jugador
- **No jugar nunca:** sin riesgo, sin ánimo extra, sin Torneo ni récord. Camino "puro" (no hay castigo por no jugar).
- **Jugar con prudencia:** 1 ronda en cola vacía, con campana. Riesgo ≈ 6 %.
- **Jugar descaradamente:** hasta 3 rondas por día con cola, sonido y ronda de Barrera: **hasta 45 % por ronda** (tope); casi garantiza el despido a largo plazo. Es una apuesta consciente: la escalada total (REP −50 en cuatro descubiertas) solo ocurre si el jugador insiste tras tres avisos.

## 9. Relación con otras mecánicas
| Mecánica | Relación |
|---|---|
| **Deuda** | Un cobrador en el piso (BA10) + descubierto = REP −10 + ACTAS +1 (Barrera junta todo) |
| **Cami** | Cubre; si Carmelo la delata: AFI_CAMI −25 (ella es "no soplones") |
| **Beto** | Campana; si lo delata: BETO_CONF −40 |
| **Romance** | El tiempo extra cancela citas (−3 AFI) |
| **Finales** | ACTA_3 → DESPEDIDO (**la defensa de Barrera no lo anula**; 04 D11, 05 §2); EMPLEO_TEMP y Ruina en 05 |
| **Asalto** | Un mal día (ANIMO < 30) reduce el rendimiento y aumenta la tentación |

## 10. Variables (04 §1)
SERP_RECORD, ACTAS (0–3), ACTA_3 (sí/no), EXTRA_FORZOSO (bloques), SERP_DESCUBIERTO (veces), TORNEO (sí/no), BARRERA_CONF.

## 11. Diagrama
```mermaid
flowchart TD
    A[Tiempo muerto] --> B{Jugar Serpiente?}
    B -- no --> Z[Sigue el día]
    B -- sí --> C[Ronda: ánimo +5]
    C --> D{Tirada de riesgo}
    D -- no descubierto --> Z
    D -- descubierto --> E{Cuántas veces?}
    E -- 1 --> F[Charla + 2 noches]
    E -- 2 --> G[Acta 1 + 3 noches + sábado]
    E -- 3 --> H[Acta 2 + 4 noches + sin bono]
    E -- 4 --> I[Acta 3: despido en revisión]
    F --> J[Citas canceladas y noches con Cami]
    G --> J
    H --> J
    I --> J
```

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/historia/_indice|historia]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

