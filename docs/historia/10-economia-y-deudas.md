---
tipo: nota
proyecto: juego-citas
actualizado: 2026-11-30
descripcion: Economía profunda de Carmelo: efectivo vs banco, tarjetas de crédito, créditos personales ficticios, intereses, fechas, mora, cobranza y riesgo de ruina. Borrador v0.5.
---
# 10 · Economía profunda y deudas · BORRADOR, NO APROBADO (v0.5)

> Cifras = **referencia narrativa**; el balance final lo fija jugabilidad (docs/balance/). Todas las empresas son **ficticias**; antes de publicar hay que confirmar que no existan (ver pendientes). Sin marcas reales. Los textos de tienda/aviso al jugador usan "usted"; los diálogos tutean.
> Relacionados: [[juego-citas/docs/historia/11-asaltos|11 · Asaltos]], [[juego-citas/docs/historia/09-beto|09 · Beto]], 04 (variables y calendario), 05 (Ruina).

## 1. Idea central
El dandy vive de apariencias, y **las apariencias se pagan de dos maneras: con el dinero que tienes o con el que le debes a tu yo futuro**. El jugador administra tres cosas a la vez: **qué carga en la cartera** (EFECTIVO, que se puede perder), **qué deja en el banco** (BANCO, que está a salvo pero obliga a pagar con tarjeta o a retirar) y **qué debe** (que crece solo). Comedia: él, que atiende cargos duplicados, es el cliente más ingenuo del banco. Tragedia: las deudas llegan a la sastrería, a la oficina y a su padre.

## 2. Empresas ficticias del juego
| Empresa (ficticia) | Producto | Dónde aparece |
|---|---|---|
| **Banco Ahuehuete** | Cuenta de nómina, tarjeta de débito, app, cajeros | Todos los días; sueldo, renta, cajeros |
| **Financiera Zafiro** | Tarjeta de crédito **Zafiro Oro** (límite $12,000) | Restaurantes, regalos, taxis de app, "ocasiones" |
| **Almacenes Don Baltazar** | Crédito de tienda (el traje, D2-A) | Compra del traje |
| **Yamero Crédito Express** | Crédito personal rápido ("ya merito") | Después del Día 20; ofertas telefónicas |
| **Don Chucho** (persona, prestamista informal) | Préstamo a réditos | Solo si D7-A y falta dinero |
| **Despacho Mastín y Asociados** | Cobranza | Cuando hay mora de 15+ días |
| **Casa de Empeño Santa Brígida** | Empeño | Cuando se aprieta |
| **Línea Directa Servicios** | Empleador; nómina; adelanto | Todo el juego |
> Pendiente 3b de 00: verificar que ninguno exista ni se parezca a una marca real antes de publicar.

## 3. Dos bolsillos: EFECTIVO y BANCO
**DINERO = EFECTIVO + BANCO** (la fórmula que usan 04 y 05).
- **Inicio:** EFECTIVO $600, BANCO $2,400.
- **Ingresos:** sueldo $6,800 quincenales **depositados en BANCO** (Días 14, 29, 44, 59, 74, 89). Bono de $300 si REP ≥ 60 en el corte. Aguinaldo (Día 80) a BANCO.
  - **Excepciones en efectivo:** las "chambas" extra (repartidor, mesero, vendedor en el Metro, Ruta de empleo temporal), propinas, venta de objetos y préstamos informales llegan en **EFECTIVO** y, por eso, **expuestos al asalto**.
- **Retirar y depositar:** en cajero. **Sin costo de tiempo** en Narvarte y Nápoles (cajero de Banco Ahuehuete en ruta); **½ bloque** en otras zonas. En cajeros callejeros de Garibaldi y el Centro, el cajero cobra **$35 de comisión** y aumenta el riesgo de asalto (ver 11).
- **Alcancía de lata en el cuarto:** se guarda efectivo "bajo el colchón", a salvo de asaltos pero sin poder usarlo fuera de casa; es un chiste recurrente ("la caja fuerte del pobre").
- **Quincenas:** las quincenas del juego son **cada 15 días** (Días 14, 29, 44, 59, 74, 89), no el 15 y el 30 del calendario; la renta se cobra el día 5 (Días 35 y 65: **la de octubre ya está pagada**) y Zafiro cobra el día 30 (Días 29, 60 y 90).
- **Sobregiro:** si un cargo automático (renta Días 35 y 65; cuota del traje desde el Día 14; Zafiro) supera el BANCO, el banco lo cubre con comisión de **$250** y BANCO queda negativo. El EFECTIVO no se usa solo: **hay que depositarlo** para cubrirlo. Quien trae mucho efectivo y poco banco se sobregira y paga comisión mientras la cartera se infla.

### Dónde se paga con qué
| Lugar | Efectivo | Tarjeta de débito | Tarjeta de crédito |
|---|---|---|---|
| Tianguis del Chopo, mercados, puestos de tacos | Sí | No | No |
| Garibaldi (mariachi, cantina, propinas) | Sí | Algunas cantinas | Casi nunca |
| Taxi de calle, vendedores del Metro, trajineras (Xochimilco) | Sí | No | No |
| Restaurantes de Polanco y Lomas | Opcional | Sí | Sí |
| Tienda de ropa (Almacenes Don Baltazar, tiendas del Centro) | Opcional | Sí | Sí |
| Taxi de app | No | Sí | Sí |
| Ofrenda en Mixquic o Coyoacán, veladoras en la Basílica | Sí | No | No |
| Cine, Cineteca, museos | Opcional | Sí | Sí |
| Renta, cuotas, recibos | No | Cargo automático | A veces |

**Regla de oro (la enseña Beto en B1):** quien solo usa tarjeta no se queda sin ella, pero **no puede pagar donde el efectivo manda**; quien carga efectivo para todo, **se arriesga a perderlo todo de golpe**.

## 4. Un mes típico (por qué el dandy siempre se queda corto)
| Concepto | Monto aprox. por mes |
|---|---|
| Sueldo (2 quincenas) | +$13,600 (+ bono $600 si aplica) |
| Renta | −$4,500 |
| Cuota del traje (si se compró a crédito, $800 por quincena) | −$1,600 |
| Comida, transporte y celular | −$3,500 |
| Mantenimiento del dandy (boleada, lavandería, loción) | −$900 |
| **Margen** | **≈ $3,000 a $3,600** (menos si hay deuda o ayuda al padre) |
Un regalo de $900, una cena con Valeria de $1,800 y un taxi de $250 se comen el margen en una semana. **El juego nunca te quita opciones gratis** (parques, tianguis, mensajes), pero la comodidad se paga a crédito.

## 5. Catálogo de deudas
| Acreedor | Cómo se contrae | Monto / condiciones | Intereses | Fechas | Mora |
|---|---|---|---|---|---|
| **Beto** | Préstamo previo | **BETO_DEUDA variable: $300, $500 o $700** (según la apuesta) | 0 % (interés en tacos) | Se paga en DB1 (Día 13) o se cancela en la consulta del Día 45 | Pierde BETO_CONF (09) |
| **Almacenes Don Baltazar** | Traje a crédito (D2-A) | $6,000 por un traje de $4,500; **$800 por quincena** (cargo automático desde el Día 14) | ≈ 33 % total, ya incluido | Quincenas | $250 por cuota vencida + intereses moratorios del 4 % mensual; **no hay renegociación** |
| **Financiera Zafiro (Zafiro Oro)** | Cargos con tarjeta de crédito | Límite $12,000 (puede subir a $18,000 si acepta la oferta del Día 21) | **4.5 % mensual** (≈ 54 % anual) sobre el saldo no pagado | **Corte día 10**; pago límite **día 30** del mismo mes (Días 29 [30 oct], 60 [30 nov], 90 [30 dic]) | Comisión $350 + 7 % mensual moratorio; baja el límite 25 %; cobranza en 15 días |
| **Yamero Crédito Express** | Crédito personal (solicitud rápida, "préstamo sin aval") | $2,000 → paga $3,100 en 4 quincenas; $5,000 → $7,750 en 6 cuotas (de $1,292; la última de $1,290); $8,000 → $12,400 en 8 ($1,550 c/u) | **×1.55 sobre el capital** (CAT de tres cifras, el chiste) | Cuotas quincenales con la nómina | $300 por cuota vencida; con **2 cuotas vencidas, el cobrador va al call center** (REP −10) |
| **Don Chucho** | Préstamo de D7-A (si no alcanza para ayudar al padre) | Entrega $3,000; **DEUDA +$4,500** (los réditos ya están incluidos: no hay doble cobro) | **Plazo de 6 quincenas, cuota de $750**, desde el Día 44; la cuota baja la deuda hasta saldarla | Quincenas (Días 44, 59, 74 y 89: se pagan 4 de las 6 cuotas = $3,000; quedan $1,500 abiertos el Día 90, salvo que los salde con D16-C) | Visita a don Anselmo ("vengo a ver cómo va el negocio"): PAPA_AYUDA −1 (**piso 0**) y escena dolorosa |
| **Casa de Empeño Santa Brígida** | Empeña un objeto | El **reloj dorado** vale $60 (comedia); el saco viejo $350; un traje nuevo $1,800; **la corbata de don Anselmo** (no se debe vender) | 15 % mensual | 30 días | Pierde el objeto |

**DEUDA_TOTAL** = suma de saldos de todas las deudas, incluyendo moras. DEUDA (variable de 04) = DEUDA_TOTAL.

## 6. La tarjeta Zafiro Oro (ejemplo paso a paso)
**Reglas:**
- Se paga **a fin de mes (día 30)**; el **corte** es el día 10. Todo lo gastado entre el corte y el siguiente va al estado de cuenta.
- **Pago para no generar intereses:** el saldo total.
- **Pago mínimo:** 8 % del saldo (mínimo $300). Solo cubre el interés y un poco más.
- Si paga menos del total, **se cobra 4.5 % mensual** sobre lo que queda.
- **Oferta del Día 21 (llamada de Zafiro, "Zafiro Contigo"; escena con tres opciones en [[juego-citas/docs/historia/15-escenas-pendientes|15 §H1]]):** "aumento de límite de $12,000 a $18,000 sin costo". Si acepta, se vuelve más fácil gastar (y más caro de salir).

**La espiral (si solo paga el mínimo):**
| Fecha | Gastado en el mes | Saldo al corte | Pago mínimo (8 %) | Saldo tras pagar | Interés (4.5 %) |
|---|---|---|---|---|---|
| 10 oct (Día 9) | $4,000 | $4,000 | $320 (se paga el Día 29) | $3,680 | $166 |
| 10 nov (Día 40) | $2,500 | $6,346 | $508 (Día 60) | $5,838 | $263 |
| 10 dic (Día 70) | $1,500 | $7,601 | $608 (Día 90) | $6,993 | (sigue) |
**Total gastado: $8,000. Total pagado en mínimos: $1,436. Saldo al Día 90: $6,993.** El interés acumulado es de $429, pero la lección es otra: el dandy pagó un mes de lujos con tres meses de sueldo.
**Si paga todo:** el saldo de octubre ($4,000) se come **más de media quincena** ($4,000 de $6,800); esa quincena no alcanza para el traje ni la renta del 5 de noviembre.

## 7. Cómo se endeuda el jugador (los cinco caminos)
1. **El traje (D2-A):** el crédito de Don Baltazar ($6,000). Llega pronto, parece "inteligente", y deja $800 menos cada quincena.
2. **Las ocasiones con Zafiro:** una cena en Polanco, un regalo para Rosy, un taxi de app. Cada $500 parece inofensivo.
3. **La oferta del Día 21:** una llamada ("¿le interesa un aumento de límite?"). Él, que dicta estos guiones, los reconoce en el aire y aun así dice que sí.
4. **El crédito de Yamero:** disponible desde el Día 20. Lo ofrece un mensaje preaprobado a las 10:47 p. m. (primera vez el Día 22) con un tono casi cariñoso; escena con tres opciones en [[juego-citas/docs/historia/15-escenas-pendientes|15 §H2]]. Se usa para: renta, cubrir al papá, prestarle a Rosy $3,000 (D9) o reponer el teléfono robado.
5. **Don Chucho (D7-A):** el último recurso; fuera de banco, sin papel, con un apretón de manos y una sonrisa.

## 8. Cómo paga el jugador (estrategias)
| Estrategia | Efecto | Costo |
|---|---|---|
| Pago total de Zafiro cada mes | No hay interés | Más de media quincena cada vez |
| Pago mínimo | Alivia el mes | Interés 4.5 % y deuda creciente |
| Abono extra con aguinaldo (D16-C) | Reduce saldo/costo | Menos regalos y menos apoyo al padre |
| Bola de nieve: pagar primero el más caro (**Yamero → Zafiro → Baltazar**) | Menor costo total | Requiere disciplina; Beto lo recomienda |
| Tanda de Beto (5 personas): $300 por quincena; cobra $1,500 en su turno (1.º a 5.º) | Ahorro forzoso sin interés (el cobro es el mismo en cualquier turno) | Hay que decidir temprano |
| Empeñar | Efectivo inmediato | 15 % mensual y se arriesga el objeto |
| Adelanto de nómina con Barrera | $1,500 una sola vez, sin interés | REP −3 y una conversación humillante (ver 12) |
| Chambas | Efectivo rápido (≈ $350 por bloque) | Consumen citas; el dinero llega en efectivo y se puede perder |
| Vender ropa (tianguis) | Efectivo | Baja ESTILO |
| Pedir ayuda a una chica | Posible, pero cobra AFI y orgullo | Rosy y Chela ofrecen; Valeria y Dalia ayudan con condición; Cami y Lila ofrecen lo que tienen |

## 9. Mora y cobranza (escalera de consecuencias)
| Atraso | Qué pasa |
|---|---|
| **1 día** | Mensaje: "Estimado cliente, su pago no se ha reflejado". Comisión de mora (según acreedor) |
| **7 días** | Llamada automática; tono amable; ANIMO −3 |
| **15 días** | **Cobranza (Despacho Mastín)**: el **Licenciado Soto** llama a su celular, y a veces durante el turno. REP −3 si lo ven atender la llamada en el piso (Barrera: "¿Es personal?") |
| **30 días** | Llama a las **referencias** que Carmelo anotó: **don Anselmo** (PAPA_AYUDA −1, piso 0) y/o Tía Lupe. *(Es una práctica indebida; Carmelo, que conoce los guiones, puede citar sus derechos: 15 §A-D.)* Escena tragicómica: el sastre recibe una llamada "de un tal Soto" y le pregunta al hijo si "es un cliente nuevo" |
| **45 días** | **Visita al call center**: Soto, con una carpeta, en recepción. Barrera lo ve (REP −10, ANIMO −10). Cami y Beto lo cubren si BETO_CONF y AFI_CAMI ≥ 30 |
| **60 días** | **Amenaza de embargo** (sin juicio, no se lleva nada por sí misma): la pérdida real solo ocurre si el jugador empeña el saco o el reloj en la Casa de Empeño Santa Brígida. Marca **MORA_x = amenaza** (aporta a Ruina) |
**Chiste estructural:** Soto usa los **mismos guiones** que Carmelo en las llamadas ("le informo que su llamada puede ser monitoreada para fines de calidad"). El jugador puede responderle con los **tres tonos** del call center (empatía / protocolo / ingenio). Con ingenio puede retrasar la cobranza una semana, y hay un **cuarto tono, "Citar derechos"** (didáctico, retrasa 14 días), pero cada tono tiene costo (escena completa en [[juego-citas/docs/historia/15-escenas-pendientes|15 §A]]).

## 10. Termómetro de ruina (visible en el celular)
| Nivel | Condición | Efectos narrativos |
|---|---|---|
| 🟢 Verde | DEUDA_TOTAL < $8,000 y sin mora (el traje a crédito + los $500 de Beto = $6,500 siguen en Verde) | Normal |
| 🟡 Amarillo | $8,000–$11,999 o una cuota atrasada | Llamadas de cobranza suaves; ANIMO −2 por semana; Barrera comenta |
| 🟠 Naranja | $12,000–$19,999 o mora ≥ 15 días | Cobranza activa; REP −3 por incidente; opciones de ayuda con "condición" |
| 🔴 Rojo | ≥ $20,000 o 2 acreedores en mora ≥ 30 días | Visita al piso; amenaza de embargo; PAPA_AYUDA cae (piso 0); diálogos más duros |
**Regla de oro anti-callejón:** el termómetro **nunca bloquea el avance**; solo cambia las escenas. Ningún nivel es game over antes del Día 90.

## 11. Ruina (condiciones, para 05)
La Ruina (paso 1 de la cascada de 05) se cumple el Día 90 si ocurre **cualquiera**:
1. DESPEDIDO = sí **y** EMPLEO_TEMP = no.
2. **DINERO < 0 y DEUDA_TOTAL ≥ $4,000** (la condición de v0.4, con DINERO = EFECTIVO + BANCO).
3. **MORA ≥ 30 días en ≥ 2 acreedores el Día 90** (nueva).
4. **DEUDA_TOTAL ≥ $20,000** aun con DINERO ≥ 0 (nueva; "con eso ni vendiendo el saco").
Salidas posibles: D16-C (saldar deuda con aguinaldo), pagos a Beto, tanda, ayuda de una chica. **Todas son jugables.** La ruina siempre tiene escape hasta el Día 89.

## 12. Cadenas completas (ejemplos)
**Camino a la ruina:** traje a crédito (D2-A) → cena Polanco con Zafiro → regalo caro → oferta de aumento → Rosy pide $3,000 y presta con Yamero → asalto en Garibaldi (pierde efectivo y celular; cobra cargos fraudulentos en Zafiro) → atraso de Yamero → Soto → visita al call center → REP < 20 en el Día 74 → DESPEDIDO → Ruina.
**Camino de salvación:** deposita el efectivo, paga a Beto el Día 13, no acepta el aumento, compra ropa de bajo costo (Cami y Dalia lo premian), hace chambas, usa la tanda y el aguinaldo para saldar Baltazar. Llega al Día 90 con pocas deudas y puede elegir con libertad.

## 13. Cómo reacciona cada personaje al dinero
| Personaje | Reacción |
|---|---|
| **Beto** | "No me pagues con deuda; págame con respeto" |
| **Lila** | Se angustia si lo ve apurado; ofrece pagar su café; odia el exceso |
| **Dalia** | Detecta los gastos de ostentación y se ríe: "¿cuántos pagos es ese saco?" (escena en 16 §2.2, opción de pagar el taller con Zafiro) |
| **Rosy** | Lo pone a prueba con "préstamos"; sabe de deudas por su padre |
| **Valeria** | Reconoce el patrón: ella también paga deudas ocultas; **no lo rescata ni se deja rescatar** (en D14b la opción tentadora es pagarle una deuda a escondidas, y es la equivocada); le da un consejo, nunca dinero |
| **Cami** | Odia el despilfarro; ofrece tacos en vez de regalos |
| **Chela** | Tiene tandas y fía: "aquí a nadie le cobramos por tener hambre"; lo ayuda sin humillarlo |
| **Don Anselmo** | Cuenta monedas; hereda deudas; no pide ayuda |

## 14. Variables (para 04 §1)
EFECTIVO, BANCO, DINERO (derivada), DEUDA_BETO, DEUDA_BALTAZAR, SALDO_ZAFIRO, LIMITE_ZAFIRO, DEUDA_YAMERO, DEUDA_CHUCHO, MORA_x (por acreedor), DEUDA_TOTAL, TERMOMETRO, TANDA (sí/no), ADELANTO_USADO.

## 15. Diagrama
```mermaid
flowchart TD
    N[Nómina: BANCO] --> R[Renta, cuotas, recibos]
    N --> C{Retirar efectivo?}
    C -- sí --> E[EFECTIVO: tianguis, taxi, Garibaldi]
    C -- no --> T[Tarjeta de débito]
    E --> A[Riesgo de asalto 11]
    T --> K[Pagos en tiendas]
    K --> Z[Tarjeta Zafiro: crédito]
    Z --> I[Intereses 4.5 % mensual]
    I --> M{Paga a tiempo?}
    M -- sí --> N
    M -- no --> S[Cobranza: Soto]
    S --> RU[Termómetro de ruina]
    R --> SB{BANCO insuficiente?}
    SB -- sí --> SG[Sobregiro $250]
    SB -- no --> N
```

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/historia/_indice|historia]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

