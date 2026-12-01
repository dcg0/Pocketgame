# Misiones del mundo — Profesor DC

La campaña usa un bucle único: **explorar → interactuar → encontrar criatura → arena → recompensa → desbloquear ruta**.

## Progresión integrada

- Pueblo Raíz: selección de personaje, criatura inicial, Pokédex y preparación.
- Ruta 1: dos criaturas capturadas y reto de Ángel.
- Bosque Verde: cuatro criaturas capturadas y reto de Ailen.
- Claro del Bosque, Arroyo Claro y Puente Viejo: rescates, objetos y pistas.
- Ruinas Grises y Ladera Roca: fragmentos, guardianes y requisitos de captura.
- Cueva Roca: seis criaturas capturadas y reto de Adrián.
- Cima del Cielo: piedras legendarias, Equipo Sombra y final.

## Reglas de transición

La salida este de cada zona verifica el número de criaturas capturadas. Si no se cumple el requisito, el jugador recibe un mensaje y permanece en la zona. Al entrar en hierba alta se acumulan pasos; tras varios pasos se abre un encuentro salvaje. Atacar o capturar devuelve al jugador al mismo mundo y actualiza la misión.

Los rivales se activan con `E` cerca de su personaje. Ángel requiere 2 criaturas, Ailen 4 y Adrián 6. Al ganar se otorgan monedas, se completa el hito correspondiente y se amplía el acceso a las siguientes rutas.

Cada combate carga una imagen de `assets/graphics/arenas` según la zona. La lógica actual es una primera vertical: la arena ya está conectada al mundo y lista para sustituirse por el combate en tiempo real completo sin cambiar el flujo de misiones.
