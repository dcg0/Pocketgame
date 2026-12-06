# PocketGame

![Portada de PocketGame](./website/public/game-assets/portada.png)

## DC Laboratory

**PocketGame** es una aventura de exploración y combate desarrollada con Godot. Todo comienza en el laboratorio DC: dos poderosos Pokémon escapan de las instalaciones y una señal desconocida activa una misión urgente.

El tío DC elige a tres jóvenes —**Adrián, Ángel y Alien Alien**— para seguir el rastro de las criaturas, recorrer nuevos territorios y descubrir qué se esconde detrás de la fuga.

> **Dos poderosos Pokémon escapan del laboratorio. Tres jóvenes son elegidos por su tío DC para esta aventura: PocketGame.**

## Historia

La aventura comienza en el **DC Laboratory**, un centro de investigación lleno de cápsulas, monitores y experimentos. Después de la fuga, el laboratorio queda alterado y aparecen señales en distintas arenas de combate.

Adrián, Ángel y Alien Alien reciben una misión del tío DC:

1. Seguir las señales de las criaturas escapadas.
2. Explorar rutas, pueblos, bosques, cuevas y arenas.
3. Formar un equipo de criaturas.
4. Enfrentar rivales y descubrir la verdad del laboratorio.

## Personajes principales

| Personaje | Rol en la aventura | Imagen |
| --- | --- | --- |
| **Adrián** | Explorador y estratega del equipo. | [`adrian_portrait.png`](./assets/graphics/characters/adrian_portrait.png) |
| **Ángel** | Aventurero joven con una conexión especial con las criaturas. | [`angel_portrait.png`](./assets/graphics/characters/angel_portrait.png) |
| **Alien Alien** | Investigadora y exploradora de las señales del laboratorio. | [`alien_portrait.png`](./assets/graphics/characters/alien_portrait.png) |

## Laboratorio DC

![Laboratorio DC](./website/public/laboratorio-dc.png)

El laboratorio es el punto de partida de la historia. También puedes consultar el video utilizado en la página promocional:

[Ver o descargar `laboratorio.mp4`](./website/public/game-assets/laboratorio.mp4)

### Archivo narrativo en orden

La sección intermedia de la página reproduce la historia del profesor DC, Mew y Mewtwo usando el archivo [`eneseorden.zip`](https://drive.google.com/file/d/1Dv-7uBBtFmyhB9stFMB3M1sPoqS0us5b/view?usp=drivesdk) de Drive. El orden respetado es: `1.png`, `2.mp4`, `3.jpg`, `4.jpg`, `5.jpg`, `6.jpg`, `7.jpg`, `8.jpg`, `9.jpg`, `10.jpg`, `11.jpg`. La narración comienza exactamente cuando termina `2.mp4`, al mostrar `3.jpg`.

Los recursos publicados están en [`website/public/story-sequence/`](./website/public/story-sequence/) y la voz femenina en [`historia-profesor-mew-mewtwo.wav`](./website/public/audio/historia-profesor-mew-mewtwo.wav).

## Exploración y arenas

PocketGame combina exploración, captura, equipo de criaturas y combates en arenas. Cada zona tiene su propio ambiente, enemigos y secretos.

### Mapa y exploración

![Arena 1 de PocketGame](./website/public/game-assets/arena1.png)

![Arena 2 de PocketGame](./website/public/game-assets/arena2.png)

### Batallas

![Batalla 1 — arena de fuego y agua](./website/public/game-assets/arena3.jpg)

![Batalla 2 — arena nocturna](./website/public/game-assets/arena4.jpg)

Las mismas imágenes también están disponibles como assets del juego en:

- [`assets/graphics/arenas/arena1.png`](./assets/graphics/arenas/arena1.png)
- [`assets/graphics/arenas/arena2.png`](./assets/graphics/arenas/arena2.png)
- [`assets/graphics/arenas/arena3.jpg`](./assets/graphics/arenas/arena3.jpg)
- [`assets/graphics/arenas/arena4.jpg`](./assets/graphics/arenas/arena4.jpg)

## Contenido del juego

- Diez mundos conectados para explorar.
- Pueblos, rutas, bosques, cuevas, ruinas y arenas.
- Criaturas salvajes y rivales visibles en el mapa.
- Equipo de hasta seis criaturas.
- Captura, Pokédex, tienda y Centro de Criaturas.
- Combates en tiempo real dentro de la arena.
- Misiones y progreso guardado localmente.
- Equipo Sombra como amenaza principal.
- Prólogos ilustrados para los personajes.
- Música de exploración, música de arena y efectos de sonido.
- Compatibilidad con teclado, mando y controles táctiles.

## Controles

| Acción | Teclado / mando | Pantalla táctil |
| --- | --- | --- |
| Moverse y esquivar | Flechas, WASD o mando | D-pad |
| Ataque corto, medio o largo | `1`, `2`, `3` | Botones de ataque |
| Hablar o interactuar | `E` o `Enter` | **Interactuar** |
| Mochila / Pokédex / equipo / pausa | `I` / `P` / `Tab` / `Esc` | **Bolsa**, **Dex** y botones visibles |

## Descarga

La página promocional mantiene el botón de descarga directa del APK:

- [Descargar PoketGame-1.2.2.apk](https://release-assets.githubusercontent.com/github-production-release-asset/1478412750/f80450f1-8304-4e51-8b4c-a93800cc2879?sp=r&sv=2018-11-09&sr=b&spr=https&se=2026-12-06T03%3A36%3A23Z&rscd=attachment%3B+filename%3DPoketGame-1.2.2.apk&rsct=application%2Fvnd.android.package-archive&skoid=96c2d410-5711-43a1-aedd-ab1947aa7ab0&sktid=398a6654-997b-47e9-b12b-9515b896b4de&skt=2026-12-06T02%3A35%3A26Z&ske=2026-12-06T03%3A36%3A23Z&sks=b&skv=2018-11-09&sig=NDDKQ8sLmywc5%2BIVluFsb55AvYsJXO9Iy%2FRRz18wnUY%3D&jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmVsZWFzZS1hc3NldHMuZ2l0aHVidXNlcmNvbnRlbnQuY29tIiwia2V5Ijoia2V5MSIsImV4cCI6MTc5NjUyNjMyNiwibmJmIjoxNzk2NTI0NTI2LCJwYXRoIjoicmVsZWFzZWFzc2V0cHJvZHVjdGlvbi5ibG9iLmNvcmUud2luZG93cy5uZXQifQ.8yWNDi6UGibCIOEchjWKLKLsya7TUv9M0dKW0Y6joMc&response-content-disposition=attachment%3B%20filename%3DPoketGame-1.2.2.apk&response-content-type=application%2Fvnd.android.package-archive)
- [Archivo `PoketGame-1.2.2.zip` en Drive](https://drive.google.com/file/d/1VTZhOpVNTCzGJT-J5zAWqP1eG_EteaL4/view)

> El enlace del APK es firmado y puede caducar. Para una distribución permanente, conviene publicar el APK desde GitHub Releases.

## Página web

La página promocional se encuentra en [`website/`](./website/). Incluye:

- Portada PocketGame con subtítulo **DC Laboratory**.
- Logo vectorial tipo pokébola en [`pokeball-mark.svg`](./website/public/pokeball-mark.svg).
- Imagen de portada en [`cover.png`](./website/public/game-assets/portada.png).
- Imagen del laboratorio en [`laboratorio-dc.png`](./website/public/laboratorio-dc.png).
- Video del laboratorio en [`laboratorio.mp4`](./website/public/game-assets/laboratorio.mp4).
- Escenas de exploración [`arena1.png`](./website/public/game-assets/arena1.png) y [`arena2.png`](./website/public/game-assets/arena2.png).
- Escenas de batalla [`arena3.jpg`](./website/public/game-assets/arena3.jpg) y [`arena4.jpg`](./website/public/game-assets/arena4.jpg).

### Ejecutar la página localmente

```bash
cd website
pnpm install --frozen-lockfile
pnpm dev
```

### Crear el build de producción

```bash
cd website
pnpm install --frozen-lockfile
pnpm build
```

El workflow [`deploy-pages.yml`](./.github/workflows/deploy-pages.yml) construye `website/` y publica `website/dist` mediante GitHub Pages cuando se actualiza la rama `main`.

## Ejecutar el juego Godot

Abre `project.godot` con **Godot 4.7.2** o posterior y ejecuta la escena principal. El proyecto incluye ilustraciones, fondos, retratos, arenas, música, efectos, voz y hojas de sprites en `assets/`.

Para exportar a Android, consulta [`ANDROID_BUILD.md`](./ANDROID_BUILD.md). El repositorio incluye el preset Android y los archivos necesarios para preparar el build.

## Estructura principal

```text
Pocketgame/
├── assets/                 # Arte, personajes, criaturas, arenas, música y efectos
├── website/                # Página promocional PocketGame
│   ├── public/game-assets/ # Imágenes y video usados por la web
│   ├── src/                # Código y estilos de la landing page
│   └── vite.config.js      # Base /Pocketgame/ para GitHub Pages
├── .github/workflows/      # Despliegue automático de la web
├── project.godot           # Proyecto Godot
├── ANDROID_BUILD.md        # Guía de compilación Android
└── README.md               # Esta documentación
```

## Créditos

Proyecto y laboratorio: **DC Laboratory**.

Repositorio: [github.com/dcg0/Pocketgame](https://github.com/dcg0/Pocketgame)

Laboratorio: [dcg0.github.io/El-laboratorio](https://dcg0.github.io/El-laboratorio/)
