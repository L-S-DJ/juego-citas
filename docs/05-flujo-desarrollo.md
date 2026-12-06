# Diagrama de flujo del desarrollo

## 1. Flujo general del proyecto (hasta Steam)

```mermaid
flowchart TD
    A[Idea y concepto] --> B[Preproducción: nombre, alcance, subagentes]
    B --> C[historia: biblia narrativa]
    C --> D{juez-historia: aprobada?}
    D -- no --> C
    D -- sí --> E[jugabilidad: GDD y balance]
    D -- sí --> F[diseno: arte hiperrealista-anime y UI]
    D -- sí --> G[mapas: escenarios CDMX]
    E --> H[Prototipo v0.1 - v0.2]
    F --> H
    G --> H
    H --> I{Prueba de diversión}
    I -- no --> H
    I -- sí --> J[Producción de contenido v0.3 - v0.4]
    J --> K[Pulido, audio y respaldos v0.5]
    K --> L[Steam Playtest + testers]
    L --> M[Página de Steam + demo Next Fest]
    M --> N[Lanzamiento v1.0]
    N --> O[Post-lanzamiento: parches y DLC]
```

## 2. Flujo de trabajo entre subagentes (historia y su juez)

```mermaid
flowchart LR
    H[historia] -->|escribe| J[juez-historia]
    J -->|pide correcciones| H
    J -->|aprueba| JG[jugabilidad]
    J -->|aprueba| DI[diseno]
    J -->|aprueba| MA[mapas]
    JG --> P[prototipo]
    DI --> P
    MA --> P
```

## 3. Bucle de jugabilidad (escena → elección → consecuencia)

```mermaid
flowchart TD
    A[Escena: narración y diálogo] --> B[Elegir una respuesta]
    B --> C[Siguiente acción de la historia]
    C --> D{¿Cambia estado?}
    D -- sí --> E[Actualizar dinero, tiempo, energía o afinidad]
    E --> A
    D -- no --> A
    A -.-> F[Celular: mensajes, llamadas, compras]
    F -.-> B
```

## Cómo leerlo
- La historia se escribe y se juzga en un bucle hasta quedar aprobada; recién entonces avanzan jugabilidad, diseno y mapas.
- El prototipo se prueba con Leonardo antes de producir todo el contenido.
- El núcleo del juego es **elegir respuestas**: cada respuesta dispara la siguiente acción y puede cambiar dinero, tiempo, energía o afinidad. El celular (mensajes, llamadas, compras) entra entre escenas.

<!-- orden-vault:inicio -->
## Navegación
- ⬆️ [[juego-citas/docs/_indice|docs]]
- 🏠 [[Inicio]]
<!-- orden-vault:fin -->

