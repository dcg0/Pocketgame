
![Mapa del pueblo inicial](docs/img/mapa-pueblo.jpg)

## Sitio web

![Sitio web de PoketGame](docs/img/sitio-web.jpg)
## Vistas previas

**Exploración del mapa**

![Captura del mapa de PoketGame](previews/remaster-mapa-nuevo.png)

**Combate en la arena**

![Captura de la arena de acción de PoketGame](previews/remaster-arena.png)


![Portada oficial: Laboratorio DC con Adrián, Ailen y Ángel](docs/img/portada.jpg)

Aventura de exploración y combate desarrollada con **Godot 4.7.2**. Elige a Adrián, Ángel o Ailen, recorre diez mundos conectados, encuentra criaturas, enfrenta rivales visibles y combate en arenas en tiempo real.

PoketGame es el nombre del juego; el Profesor DC permanece como personaje de la historia.

## Laboratorio DC

![Laboratorio DC](docs/img/laboratorio-dc.png)

## Mundo

Cada zona tiene su hierba alta, sus criaturas y sus especiales escondidos, y todas las salidas funcionan en los dos sentidos.

![Mapa del pueblo inicial](docs/img/mapa-pueblo.jpg)

## Sitio web

![Sitio web de PoketGame](docs/img/sitio-web.jpg)
Aventura de exploración y combate desarrollada con Godot 4.7.2. Elige a Adrián, Ángel o Ailen, recorre diez mundos conectados, encuentra criaturas, enfrenta rivales visibles y combate en arenas en tiempo real. **PoketGame** es el nombre del juego; el Profesor DC permanece como personaje de la historia.

## Contenido

- **122 fichas en el catálogo:** 94 entradas numeradas y 28 Pokémon con nombre. Incluye a Llampi, Florita, Burbuja, Pikachu, Mew y Mewtwo. Las ilustraciones personalizadas de Llampi, Florita, Burbuja, Mew y Mewtwo están integradas; Mew se asocia con Ailen y Mewtwo con Adrián.
- **Diez mundos y diez rivales visibles, uno por mundo:** un rival pixelado por zona, con perfil Pokémon propio. El género alterna mujer/hombre entre mundos.

| Mundo | Rival | Género |
| --- | --- | --- |
| Pueblo Raíz | Lía | Mujer |
| Ruta 1 | Bruno | Hombre |
| Bosque Verde | Mara | Mujer |
| Claro del Bosque | Leo | Hombre |
| Arroyo Claro | Nerea | Mujer |
| Puente Viejo | Tomás | Hombre |
| Ruinas Grises | Dalia | Mujer |
| Ladera Roca | Raúl | Hombre |
| Cueva Roca | Selene | Mujer |
| Cima del Cielo | Iván | Hombre |

La aventura incluye mapa, misiones, equipo de hasta seis criaturas, tienda, Centro de Criaturas, captura y Pokédex, progreso guardado y enfrentamiento contra el Equipo Sombra. El prólogo de Adrián conserva su historia; Ailen y Ángel comparten un prólogo ilustrado con narración de voz opcional.

## Combate y controles

| Acción | Teclado / mando | Pantalla táctil |
| --- | --- | --- |
| Moverse por el mapa y esquivar en la arena | Flechas, WASD o mando | D-pad de cuatro direcciones |
| Proyectil corto / medio / largo | `1` / `2` / `3` | Tres botones de ataque con color y alcance |
| Hablar, recoger o interactuar en el mapa | `E` o `Enter` | **Interactuar** |
| Abrir mochila / Pokédex / equipo / pausa | `I` / `P` / `Tab` / `Esc` | **Bolsa**, **Dex** y botones visibles |

Las criaturas aparecen pequeñas en la arena. Los proyectiles toman el color de su tipo y causan menos daño para que haya tiempo de esquivar. Tras vencer una criatura salvaje, puedes usar una Pokébola para sumarla al equipo: se registra y muestra en la Pokédex. Si no quedan Pokébolas o no hay espacio, puedes dejarla ir.

En el viewport de 320×180, los controles táctiles quedan en la franja inferior, fuera del campo de juego: D-pad de 24×31 px en el mapa y 28×31 px en la arena; ataques de 72×32 px. Las posiciones y solapamientos se revisaron para una pantalla móvil.

Hay dos pistas musicales en bucle —exploración y arena— y efectos de sonido para confirmar, impactar y capturar. La voz del prólogo es opcional.

## Desbloqueos y guardado

Para obtener a Pikachu, vuelve a Pueblo Raíz, habla con el Profesor e introduce el código entregado por el usuario. Si tu equipo está lleno, podrás elegir qué criatura reemplazar. El progreso se guarda localmente.

Tras ganar 20 batallas, puedes volver con el Profesor e intentar desbloquear a Mew y Mewtwo. El juego no revela ni sugiere la clave en sus textos; un intento incorrecto no bloquea nuevos intentos. Si el equipo está lleno, podrás elegir a quién sustituir. Esos dos Pokémon no aparecen en los santuarios postgame, de modo que solo se obtienen mediante la condición del Profesor.

## Ejecutar y probar

Abre `project.godot` con Godot 4.7.2 o posterior y ejecuta la escena principal. El proyecto incluye ilustraciones, fondos, retratos, arenas, música, efectos, voz y hojas de sprites en `assets/`. El archivo de guardado usa el directorio local de usuario de Godot.

Antes de exportar, ejecuta la prueba de humo y las pruebas de combate/captura. La guía de [compilación Android](ANDROID_BUILD.md) describe la configuración requerida; el repositorio incluye el preset Android y un script de compilación reproducible.
# PoketGame

![Portada oficial: Laboratorio DC con Adrián, Ailen y Ángel](docs/img/portada.jpg)

Aventura de exploración y combate desarrollada con **Godot 4.7.2**. Elige a Adrián, Ángel o Ailen, recorre diez mundos conectados, encuentra criaturas, enfrenta rivales visibles y combate en arenas en tiempo real.

PoketGame es el nombre del juego; el Profesor DC permanece como personaje de la historia.

## Laboratorio DC

![Laboratorio DC](docs/img/laboratorio-dc.png)

## Mundo

Cada zona tiene su hierba alta, sus criaturas y sus especiales escondidos, y todas las salidas funcionan en los dos sentidos.

![Mapa del pueblo inicial](docs/img/mapa-pueblo.jpg)

## Sitio web

![Sitio web de PoketGame](docs/img/sitio-web.jpg)
## Vistas previas

**Exploración del mapa**

![Captura del mapa de PoketGame](previews/remaster-mapa-nuevo.png)

**Combate en la arena**

![Captura de la arena de acción de PoketGame](previews/remaster-arena.png)
