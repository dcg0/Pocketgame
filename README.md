# Profesor DC — Aventura de criaturas

Juego de exploración y acción desarrollado con Godot 4.4. Elige a Adrián, Ángel o Ailen, recorre Pueblo Raíz y las rutas que se van abriendo, encuentra criaturas en la hierba alta y combate en arenas en tiempo real.

## Controles

| Acción | Teclado / mando | Pantalla táctil |
| --- | --- | --- |
| Moverse por el mapa y esquivar en la arena | Flechas, WASD o mando | D-pad de cuatro direcciones en el mapa y la arena |
| Proyectil corto / medio / largo | `1` / `2` / `3` | Tres botones de color en la arena |
| Hablar, recoger o interactuar en el mapa | `E` o `Enter` | Botón **Interactuar** |
| Mochila / Pokédex / equipo / pausa | `I` / `P` / `Tab` / `Esc` | Botones visibles |

En la arena, los Pokémon se muestran a escala pequeña y el D-pad y los tres ataques se mantienen en una banda fija de 40 píxeles al pie de la pantalla, fuera del campo de combate. Los tres proyectiles tienen color, velocidad, daño y alcance propios. El rival dispara de vuelta: muévete para evitar sus proyectiles. Tras vencer un encuentro salvaje puedes capturar la criatura con una Pokébola o dejarla ir.

Para desbloquear a Pikachu, vuelve a Pueblo Raíz por las salidas del oeste y habla con el Profesor DC. Introduce exactamente `angelin cara de calcetin` en el campo del código secreto. Si tu equipo ya tiene seis criaturas, podrás elegir cuál cambiar por Pikachu. El desbloqueo se guarda automáticamente en el dispositivo del jugador.

## Ejecutar

Abre esta carpeta (`project.godot`) con Godot 4.4 o posterior y ejecuta el proyecto. Las ilustraciones, retratos, arenas, música/efectos y hojas de sprites se encuentran en `assets/`; se incluyen 95 sprites individuales recortados con transparencia, además de las hojas fuente originales.

## Contenido

La aventura incluye selección de protagonista, prólogo ilustrado, diez zonas, misiones, rivales, equipo de hasta seis criaturas, Pokédex, tienda, Centro de Criaturas, captura y enfrentamiento final contra el Equipo Sombra.

## Vistas previas

**Exploración del mapa**

![Captura del mapa remasterizado](previews/remaster-mapa.png)

**Combate en la arena**

![Captura de la arena de acción](previews/remaster-arena.png)
