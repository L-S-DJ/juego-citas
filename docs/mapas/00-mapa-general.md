# 00 · Mapa general de la CDMX jugable · BORRADOR, NO APROBADO

> Autor: subagente mapas. Fecha: 2026-11-29. Solo lugares públicos reales; negocios ficticios y genéricos (sin marcas). Tiempos y precios son **estimaciones de juego**, no horarios ni tarifas oficiales.
> Fuentes: docs/00-historia.md, docs/historia/07-cdmx-lugares.md, 02, 04, 08, y docs/01-diseno-juego.md.

## Índice de docs/mapas/
| Archivo | Contenido |
|---|---|
| 00-mapa-general.md | Este archivo: zonas, red de Metro, mapa Mermaid, reglas de horario |
| 01-fichas-escenarios.md | Ficha por escenario (ID ESC-xx): colonia, uso, hora, personajes |
| 02-locales-y-puntos.md | Locales genéricos (cafés, taquerías, tiendas) y dónde comprar cada regalo/prenda de 08 |
| 03-rutas-y-costos.md | Cómo se mueve el jugador: tiempo, dinero, energía, matriz desde casa y trabajo |
| 04-referencias-y-pendientes.md | Referencias reales, checklist de coherencia, discrepancias para otros subagentes |

## 1. Seis zonas jugables
| Zona | Colonias / puntos | Chica(s) | Rol en la historia | Ambiente |
|---|---|---|---|---|
| **A. Base (Benito Juárez)** | Narvarte (casa), Nápoles / Insurgentes Sur (call center) | Cami, Beto, Barrera | Rutina diaria, trabajo, desayuno al amanecer | Cotidiano, tráfico, Metrobús |
| **B. Centro** | Centro Histórico (Madero, República de Uruguay, Zócalo, Bellas Artes, Alameda, Torre Latinoamericana), Garibaldi, Santa María la Ribera | Rosy, don Anselmo, Tía Lupe, Don Chucho | Sastrería, cena con Rosy, Día de Muertos, crisis de capturas | Histórico, nocturno, cantinas |
| **C. Roma-Condesa-Doctores** | Roma Norte (Plaza Río de Janeiro), Roma Sur (Mercado de Medellín), Condesa (Parque México), Doctores | Dalia, Chela | Taller, expo, posada, citas a ciegas | Cultural, tacos, galerías |
| **D. Coyoacán-CU** | Centro de Coyoacán (Jardín Centenario, Mercado, Viveros), Xoco (Cineteca), Ciudad Universitaria | Lila, Cami | Citas tranquilas, graduación, feria | Calmo, plazas, árboles |
| **E. Poniente** | Polanco (Masaryk), Bosque de Chapultepec, Museo de Antropología, Lomas de Chapultepec, Ángel de la Independencia (Reforma) | Valeria | Clase alta, "apariencias", finales de Valeria | Elegante, museos, trajes |
| **F. Periferia ritual** | Xochimilco, Mixquic, Basílica de Guadalupe, Central de Abasto | Lila, Dalia, Rosy (según evento) | Eventos fijos del calendario | Fiesta, tradición, multitudes |

## 2. Red de transporte (solo lo que usa el juego)
| Línea | Estaciones relevantes | Para qué |
|---|---|---|
| **Metro L3 (verde olivo)** | Etiopía/Plaza de la Transparencia, Eugenia, División del Norte, Zapata, Coyoacán, Viveros, M. A. de Quevedo, Copilco, Universidad; hacia el norte: Centro Médico, Hospital General, Niños Héroes/Poder Judicial, Balderas, Juárez, Hidalgo, Deportivo 18 de Marzo | **Eje del juego**: une Narvarte, Coyoacán, CU, Doctores, Alameda |
| Metro L1 (rosa) | Insurgentes, Sevilla, Chapultepec, Balderas, Salto del Agua, Isabel la Católica, Pino Suárez | Roma Norte, Chapultepec, Ángel (a pie), Centro |
| Metro L2 (azul) | Hidalgo, Bellas Artes, Allende, Zócalo/Tenochtitlan, San Cosme, Revolución, Tasqueña | Centro, Santa María la Ribera, enlace a Xochimilco |
| Metro L7 (naranja) | Auditorio, Polanco | Polanco, Antropología, Chapultepec |
| Metro L8 / B | Salto del Agua, Bellas Artes, Garibaldi | Plaza Garibaldi |
| Metro L9 | Chilpancingo, Patriotismo, Centro Médico | Roma Sur, Condesa |
| Metro L6 | Deportivo 18 de Marzo, La Villa-Basílica | Basílica de Guadalupe |
| Metro L12 | Tláhuac (terminal) | Mixquic (luego camión) |
| Metrobús L1 (Insurgentes) | Nápoles, Colonia del Valle, Álvaro Obregón, Insurgentes, Centro Cultural Universitario | Trayecto diario al call center; Roma; CU |
| Metrobús L7 (Reforma) | Ángel de la Independencia, Chapultepec | Ángel; escena de lluvia de Valeria (malo) |
| Tren Ligero | Tasqueña → Xochimilco | Xochimilco (D9 con Lila) |
| Camión / microbús | Narvarte↔Nápoles, Polanco↔Lomas, Tláhuac↔Mixquic | Tramos sin Metro |
| Taxi / app | Cualquiera | Rápido y caro; "cuando quiere impresionar" (01) |

> Las líneas y estaciones son reales; **verificar nombres y conexiones vigentes** antes de fijar texto en pantalla (hay obras y cierres).

## 3. Mapa esquemático (Mermaid)
```mermaid
flowchart LR
  subgraph A[Zona A · Base]
    CASA[Narvarte · cuarto]
    CC[Nápoles · call center]
  end
  subgraph B[Zona B · Centro]
    SAST[Sastrería Montes]
    ALAM[Alameda / Bellas Artes]
    TORRE[Torre Latinoamericana]
    ZOC[Zócalo]
    GARI[Plaza Garibaldi]
    SMR[Santa María la Ribera]
  end
  subgraph C[Zona C · Roma-Condesa-Doctores]
    ROMA[Roma Norte · Plaza Río de Janeiro]
    MED[Mercado de Medellín]
    DOC[Doctores · estudio de Dalia]
    COND[Parque México]
  end
  subgraph D[Zona D · Coyoacán-CU]
    COY[Jardín Centenario / Mercado]
    VIV[Viveros]
    CINE[Cineteca]
    CU[Ciudad Universitaria]
  end
  subgraph E[Zona E · Poniente]
    POL[Polanco / Masaryk]
    ANT[Museo de Antropología]
    CHAP[Bosque de Chapultepec]
    LOM[Lomas]
    ANGEL[Ángel de la Independencia]
  end
  subgraph F[Zona F · Periferia]
    XOCH[Xochimilco]
    MIX[Mixquic]
    BASI[Basílica]
  end
  CASA -- Metro L3 --> COY
  CASA -- Metro L3 --> CU
  CASA -- Metro L3 --> ALAM
  CASA -- Metro L3 + L9 --> MED
  CASA -- Metro L3/L1 --> CHAP
  CASA -- camión / Metrobús --> CC
  CC -- Metrobús L1 --> ROMA
  CC -- Metrobús L1 --> CU
  ALAM --- SAST
  ALAM --- TORRE
  ALAM --- ZOC
  ALAM -- L8 --> GARI
  ALAM -- L2 --> SMR
  CHAP --- ANT
  CHAP --- POL
  POL -- taxi --> LOM
  CHAP --- ANGEL
  COY --- VIV
  VIV --- CINE
  ROMA --- MED
  ROMA --- COND
  DOC --- ALAM
  COY -- Tren Ligero --> XOCH
  CASA -- L12 + camión --> MIX
  CASA -- L3 + L6 --> BASI
```

## 4. Reglas de tiempo y horario (puente con 04 §6)
Bloques de 04 §6: laborable = trabajo 9:00–19:00 + 2 bloques libres; fin de semana = 3 bloques libres.

| Bloque | Horario ref. | Cuándo existe | Apertura típica |
|---|---|---|---|
| Mañana | 8:00–13:00 | Solo fin de semana | Museos, mercados, Chapultepec, desayunos |
| Tarde | 13:00–19:00 | Solo fin de semana | Plazas, tianguis, comida, tiendas |
| Noche 1 | 19:30–22:00 | Todos los días | Cenas, cafés, plazas, cantinas |
| Noche 2 | 22:00–00:30 | Laborable (2.º bloque); fin de semana (3.º) | Garibaldi, taquerías, azotea de la Torre (hasta su cierre) |
| Madrugada | 2:00–6:00 | Solo cita de Cami | Desayuno al amanecer, CU (ver ESC-35) |

Reglas de apertura (decisiones del mapa; jugabilidad las puede ajustar):
1. **Entre semana solo existe Noche 1 y Noche 2**: no hay citas en museos ni mercados de día (salen atenuados en el selector).
2. **Tianguis del Chopo: solo sábados** (tarde). El Museo del Chopo y el de Antropología **cierran los lunes**.
3. Mercados (Coyoacán, Medellín): mañana y tarde; **Medellín cerrado de noche** (Chela también aparece en el tianguis).
4. La **lluvia de la tarde** (octubre, algunos días) añade +10 min a los trayectos en superficie y hace que taxi/app cueste +25 %. Es comedia y presión, no bloqueo.
5. Fines de semana en Garibaldi/Centro: más gente; el ruido y las multitudes afectan a Lila (ver ESC-11 y ESC-23, y 02 de historia).

## 5. Calendario semanal sugerido (propuesta a confirmar con historia)
El documento 04 dice que el **Día 12 (13 oct) es sábado** (la doble agenda "mismo sábado"). Eso solo cuadra si el **Día 1 (2 oct) es martes**. Con ese ancla:
| Día | Fecha | Día de la semana | Nota para el mapa |
|---|---|---|---|
| 1 | 2 oct | Martes | Llamada de Valeria (trabajo) |
| 12 | 13 oct | **Sábado** | Doble agenda ✔ |
| 40 | 10 nov | **Sábado** | Xochimilco con Lila ✔ |
| 42 | 12 nov | Lunes | **Expo de Dalia en lunes: poco verosímil** (galerías cierran). Sugerencia: pasarla a sábado o domingo |
| 48 | 18 nov | Domingo | Cena familiar en Lomas ✔ |
| 72 | 12 dic | Miércoles | Basílica, día real de la Virgen ✔ |
| 78 | 18 dic | Martes | Posada entre semana (Noche 1) ✔ |
| 90 | 30 dic | Domingo | Elección final |
Ver pendientes en 04-referencias-y-pendientes.md.

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/mapas/_indice|mapas]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

