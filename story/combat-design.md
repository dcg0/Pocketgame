# Diseño de combate — Profesor DC

La cámara debe mostrar una arena amplia. Las criaturas ocupan poco espacio para que el jugador pueda leer el escenario, esquivar y usar ataques con intención.

- Criatura: radio visual aproximado de 7 px.
- Jugador: radio aproximado de 5 px.
- Proyectil: radio aproximado de 2.5 px.
- Margen de seguridad de la arena: 16 px.

## Alcances

- **Corto:** rápido, 62 px de alcance, curva visible y mayor variación angular.
- **Medio:** 112 px de alcance, velocidad equilibrada y curva moderada.
- **Largo:** 168 px de alcance, más lento, curva suave y dirección más precisa.

Los proyectiles no viajarán como líneas perfectamente rectas. Cada uno tendrá una desviación pequeña y controlada, además de una curva suave durante el trayecto. La dirección se calcula con una semilla estable para que el ataque sea vistoso pero justo y reproducible.

La curva no debe cambiar la intención del disparo: sirve para que el movimiento parezca orgánico, no para convertir el combate en azar. Los ataques especiales podrán tener una curva más grande, un radio distinto o una trayectoria en abanico, pero mantendrán el mismo límite de espacio para evitar que llenen toda la pantalla.
