# Profesor DC — Aventura de criaturas

Juego de exploración y acción desarrollado con Godot 4.4. Elige a Adrián, Ángel o Ailen, recorre Pueblo Raíz y las rutas que se van abriendo, encuentra criaturas en la hierba alta y combate en arenas en tiempo real.

## Controles

| Acción | Teclado / mando | Pantalla táctil |
| --- | --- | --- |
| Moverse por el mapa y esquivar en la arena | Flechas, WASD o mando | D-pad de cuatro direcciones en el mapa y la arena |
| Proyectil corto / medio / largo | `1` / `2` / `3` | Tres botones de color en la arena |
| Hablar, recoger o interactuar en el mapa | `E` o `Enter` | Botón **Interactuar** |
| Mochila / Pokédex / equipo / pausa | `I` / `P` / `Tab` / `Esc` | Botones visibles |

En la arena, los Pokémon se muestran a escala pequeña y el D-pad y los tres ataques se mantienen en una banda fija de 40 píxeles al pie de la pantalla, fuera del campo de combate. Cada botón muestra un movimiento del Pokémon y sus proyectiles usan el color de su tipo (también los del rival); el daño es más bajo para dar tiempo a esquivar y prolongar los combates. Tras vencer un encuentro salvaje puedes usar una Pokébola para añadir la criatura al equipo: queda registrada con su sprite y marca de captura en la Pokédex. Si no tienes espacio o Pokébolas, puedes dejarla ir.

Para desbloquear a Pikachu, vuelve a Pueblo Raíz por las salidas del oeste y habla con el Profesor DC. Introduce exactamente `angelin cara de calcetin` en el campo del código secreto. Si tu equipo ya tiene seis criaturas, podrás elegir cuál cambiar por Pikachu. El desbloqueo se guarda automáticamente en el dispositivo del jugador.

Tras ganar 20 batallas, puedes volver con el Profesor y probar el código especial para desbloquear a Mew y Mewtwo. La clave no aparece en los textos del juego; una entrada incorrecta no bloquea el intento y puedes retirarte y volver a probar cuando quieras. Si el equipo está lleno, el juego ofrece elegir a quién sustituir. Las imágenes personalizadas de Llampi, Florita, Burbuja, Mew y Mewtwo están integradas en el proyecto.

## Ejecutar

Abre esta carpeta (`project.godot`) con Godot 4.4 o posterior y ejecuta el proyecto. Las ilustraciones, retratos, arenas, música/efectos y hojas de sprites se encuentran en `assets/`; se incluyen 95 sprites individuales recortados con transparencia, además de las hojas fuente originales.

## Contenido

La aventura incluye selección de protagonista, prólogo ilustrado, diez zonas, misiones, rivales, equipo de hasta seis criaturas, Pokédex, tienda, Centro de Criaturas, captura y enfrentamiento final contra el Equipo Sombra.

## Vistas previas

**Exploración del mapa**

![Captura del mapa remasterizado](previews/remaster-mapa-nuevo.png)

**Combate en la arena**

![Captura de la arena de acción](previews/remaster-arena.png)
