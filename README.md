# Profesor DC — Aventura de criaturas

Juego de exploración y acción desarrollado con Godot 4.4. Elige a Adrián, Ángel o Ailen, recorre Pueblo Raíz y las rutas que se van abriendo, encuentra criaturas en la hierba alta y combate en arenas en tiempo real.

## Controles

| Acción | Teclado / mando | Pantalla táctil |
| --- | --- | --- |
| Moverse por el mapa y esquivar en la arena | Flechas, WASD o mando | D-pad de cuatro direcciones en el mapa y la arena |
| Proyectil corto / medio / largo | `1` / `2` / `3` | Tres botones de color en la arena |
| Hablar, recoger o interactuar en el mapa | `E` o `Enter` | Botón **Interactuar** |
| Mochila / Pokédex / equipo / pausa | `I` / `P` / `Tab` / `Esc` | Botones visibles |

En la arena, los Pokémon se muestran a escala pequeña y el campo queda completamente libre de nombres, barras y mensajes. El D-pad, Huir y los tres ataques se mantienen en la franja inferior, fuera de la arena. Cada botón muestra un movimiento del Pokémon y sus proyectiles usan el color de su tipo (también los del rival); los impactos producen chispas, destellos, parpadeo del personaje y una breve sacudida de la arena. Tras vencer un encuentro salvaje puedes usar una Pokébola para añadir la criatura al equipo: queda registrada con su sprite y marca de captura en la Pokédex. Si no tienes espacio o Pokébolas, puedes dejarla ir.

Para desbloquear a Pikachu, vuelve a Pueblo Raíz por las salidas del oeste y habla con el Profesor DC. Introduce exactamente `123` en el campo del código secreto. Si tu equipo ya tiene seis criaturas, podrás elegir cuál cambiar por Pikachu. El desbloqueo se guarda automáticamente en el dispositivo del jugador.

Tras ganar 20 batallas, puedes volver con el Profesor y probar el código especial para desbloquear a Mew y Mewtwo. La clave no aparece en los textos del juego; una entrada incorrecta no bloquea el intento y puedes retirarte y volver a probar cuando quieras. Si el equipo está lleno, el juego ofrece elegir a quién sustituir. Las imágenes personalizadas de Llampi, Florita, Burbuja, Mew y Mewtwo están integradas en el proyecto.

Cada uno de los diez mundos tiene un entrenador propio que puedes retar, con nivel y requisito de equipo crecientes. Las salidas este y oeste permiten avanzar o regresar a mundos anteriores para completar capturas, recoger objetos y volver a retar entrenadores. Al derrotar al Equipo Sombra se abre el postgame y aparecen seis santuarios ocultos: Zapdos en Ruta 1, Celebi en Bosque Verde, Moltres en Arroyo Claro, Mew en Ruinas Grises, Dragonite en Cueva Roca y Mewtwo en Cima del Cielo. Cada santuario conserva su progreso y tiene una batalla distinta; al vencerlos todos se completa el desafío legendario final.

La música cambia automáticamente entre título, exploración y batalla, con pistas chiptune procedurales en `assets/audio/bgm/` que se reproducen en bucle mediante el autoload `MusicPlayer`.

## Ejecutar

Abre esta carpeta (`project.godot`) con Godot 4.4 o posterior y ejecuta el proyecto. Las ilustraciones, retratos, arenas, música/efectos y hojas de sprites se encuentran en `assets/`; se incluyen 95 sprites individuales recortados con transparencia, además de las hojas fuente originales.

## Preparación Android

El preset Android y el script reproducible están incluidos en [`ANDROID_BUILD.md`](ANDROID_BUILD.md). Tras instalar Godot, Java, Android SDK, `adb` y las plantillas Android de la misma versión de Godot, ejecuta `tools/build_android.sh` para generar `build/android/ProfesorDC-debug.apk`. Antes de exportar también puedes ejecutar `godot --headless --path . -s res://tests/smoke_test.gd` para validar automáticamente el proyecto. El repositorio no contiene una APK inventada ni claves privadas: el APK aparece únicamente después de una exportación real en un equipo con el SDK configurado.

## Contenido

La aventura incluye selección de protagonista y un prólogo ilustrado según la elección: Adrián conserva su historia y Ailen o Ángel tienen un prólogo conjunto nuevo. También incluye diez zonas, misiones, entrenadores por mundo, rivales, equipo de hasta seis criaturas, Pokédex, tienda, Centro de Criaturas, captura, postgame de registro completo y enfrentamiento legendario tras el Equipo Sombra. Consulta los guiones y las ilustraciones en [`story/`](story/).

## Vistas previas

**Exploración del mapa**

![Preview del mundo remasterizado](previews/preview-mundo-remaster.png)

**Combate en la arena**

![Preview de batalla remasterizada](previews/preview-batalla-remaster.png)
