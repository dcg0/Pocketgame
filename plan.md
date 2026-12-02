# Plan — Profesor DC: aventura de acción

## Objetivo y alcance
Completar el juego Godot 4.4 entregado como una aventura 2D en español. Al comenzar, se elige entre Adrián, Ángel o Ailen (nombre usado en la historia y archivos); el protagonista recorre el mapa, los encuentros con criaturas pasan a una arena y allí se combate en tiempo real usando a los Pokémon, movimiento direccional y tres proyectiles diferenciados. La aventura sigue el bucle de `story/missions.md`: explorar → interactuar → encontrar criaturas → arena → recompensa/captura → desbloquear rutas → reto final.

## Implementación
- Reutilizar las escenas, recursos, hojas de sprites, portada, retratos, arenas y siete ilustraciones de prólogo que ya llegaron en el proyecto o en su ZIP anidado. Para el campo se usa una figura distinta según el protagonista; para la arena se recortan de forma técnica los fondos planos de una hoja de sprites para obtener textura con alfa real y preservar el original.
- Mantener selección y prólogo, diez zonas, personajes/retos, encargos, hierba alta, equipo, Pokédex, inventario, tienda, centro, 40 hitos y final. Conservar guardado local y opción de continuar.
- Reemplazar el combate automático por un minijuego de acción en la arena: el jugador controla a su criatura con flechas/WASD o un D-pad táctil de cuatro botones, esquiva proyectiles rivales y pulsa tres botones táctiles o teclas para disparos corto/medio/largo. Cada disparo tiene color, velocidad, alcance y daño distintos; las barras de vida dependen de los impactos. Al vencer a una criatura salvaje se ofrece capturarla con Pokébola o dejarla ir.
- Añadir D-pad táctil y botón Interactuar a la exploración para que se pueda recorrer el mapa en dispositivos sin teclado; teclado y mando siguen disponibles.
- Dejar la lógica principal de historia/progresión en `src/main/main.gd` y encapsular controles, física, sprites, proyectiles y HUD de la arena en `src/combat/arena_action_battle.gd`. No añadir servidores, pagos ni dependencias en línea.
- Actualizar README con controles y flujo. Validar el proyecto cargándolo con Godot headless y comprobar tipos de archivos, scripts, recursos y archivo ZIP.

## Estructura
- `src/main/main.gd`: título, elección, introducción, mundo, misiones, personajes, persistencia y resolución de resultados.
- `src/combat/arena_action_battle.gd`: arena en tiempo real, sprites animados, movimiento, cuatro direcciones táctiles, ataques por proyectil, daño y cierre/captura.
- `src/combat/creature_catalog.gd` y `combat_rules.gd`: catálogo de criaturas, ataques y balance reutilizados.
- `assets/graphics/characters/`: retratos existentes y figuras completas extraídas del ZIP entregado; `assets/graphics/creatures/`: hojas originales intactas y variante runtime con transparencia.
- `assets/graphics/arenas`, `story/` y `src/autoloads/`: fondos, historia y gestión existentes.

## Diseño
Se conserva el lenguaje visual de la portada, los sprites y las arenas entregadas: aventura RPG portátil, colorida y de lectura clara.
- **Movimiento estético:** RPG de bolsillo con arena arcade de acción.
- **Principios:** identidad de protagonistas elegibles; sprites visibles en juego; controles táctiles y de teclado explícitos; cada proyectil se diferencia por color y alcance; feedback de vida e impacto legible.
- **Color:** biomas vivos en exploración; tres colores de proyectil contrastantes sobre arenas azul-noche.
- **Estructura:** mapa 320×180 con HUD compacto; en arena, jugador a la izquierda, criatura rival al frente, vida arriba, D-pad abajo a la izquierda y tres ataques abajo a la derecha.
- **Motivos:** portada y retratos originales, insignias elementales y tres estelas/proyectiles con alcance propio.
- **Interacción:** flechas/WASD, mando y D-pad táctil para moverse y esquivar tanto en el mapa como en la arena; botón Interactuar en el mapa; teclas 1/2/3 y tres botones para disparar; botones de opción aparecen al terminar un encuentro.
- **Animación:** sprites de criatura animados desde la hoja aportada; proyectiles con movimiento continuo y tiempo de espera; el enemigo contraataca con disparos legibles.
- **Tipografía:** tipografía integrada del proyecto, con jerarquía por tamaño y contraste para la resolución pixel-art.
- **Esencia:** aventura original del Profesor DC donde cada protagonista recorre las rutas y pelea en arenas; curiosa, rápida y acogedora.
- **Voz:** directa y cálida; «¡La hierba se mueve!» y «¡Acércate para que alcance el disparo corto!».
- **Marca:** conservar el wordmark de portada existente y su dorado-naranja sobre azul oscuro.

## Entrega
Proyecto fuente Godot listo para abrir, validación headless y ZIP actualizado para descargar. No publicar ni alterar el repositorio remoto sin una instrucción explícita.
