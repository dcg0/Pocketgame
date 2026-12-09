extends RefCounted
class_name CombatRules

## Reglas visuales y de movimiento para la arena de PoketGame.
## La escala pequeña deja espacio para esquivar y leer los ataques.

const CREATURE_RADIUS := 7.0
const PLAYER_RADIUS := 5.0
const PROJECTILE_RADIUS := 2.5
const ARENA_MARGIN := 16.0

const PROJECTILES := {
	"corto": {
			"speed": 74.0,
		"range": 62.0,
		"curve": 0.10,
		"spread": 0.035,
		"color": Color("f4d35e")
	},
	"medio": {
			"speed": 61.0,
		"range": 112.0,
		"curve": 0.075,
		"spread": 0.022,
		"color": Color("62b6e9")
	},
	"largo": {
			"speed": 50.0,
		"range": 168.0,
		"curve": 0.045,
		"spread": 0.012,
		"color": Color("ee7d83")
	}
}

const TYPE_PROJECTILE_COLORS := {
	"Fuego": Color("#ff6548"), "Agua": Color("#42c7f5"), "Planta": Color("#65d96d"),
	"Eléctrico": Color("#ffe052"), "Psíquico": Color("#cf83ff"), "Normal": Color("#e6e7ea"),
	"Bicho": Color("#a8d65c"), "Tierra": Color("#d7a45f"), "Roca": Color("#b89a7b"),
	"Fantasma": Color("#9c79db"), "Sombra": Color("#7958a5"), "Veneno": Color("#bd6bcf"),
	"Hada": Color("#ff91c5"), "Hielo": Color("#72dff0"), "Lucha": Color("#e89355"),
	"Dragón": Color("#8c8af5"), "Acero": Color("#abc8d8"), "Oscuro": Color("#706175"),
	"Caos": Color("#b05de8")
}

static func projectile_profile(distance: float) -> Dictionary:
	if distance <= 70.0:
		return PROJECTILES["corto"]
	if distance <= 125.0:
		return PROJECTILES["medio"]
	return PROJECTILES["largo"]

static func projectile_color_for_type(element: String, variation: int = 0) -> Color:
	var base_color: Color = TYPE_PROJECTILE_COLORS.get(element, Color("#e6e7ea"))
	match posmod(variation, 3):
		0:
			return base_color.lightened(0.14)
		1:
			return base_color
		_:
			return base_color.darkened(0.12)

static func curved_direction(direction: Vector2, curve_sign: float, curve_amount: float, progress: float) -> Vector2:
	var curve := direction.rotated(curve_sign * curve_amount * sin(progress * PI))
	return curve.normalized()
