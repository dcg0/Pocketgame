extends RefCounted
class_name CombatRules

## Reglas visuales y de movimiento para la arena de Profesor DC.
## La escala pequeña deja espacio para esquivar y leer los ataques.

const CREATURE_RADIUS := 7.0
const PLAYER_RADIUS := 5.0
const PROJECTILE_RADIUS := 2.5
const ARENA_MARGIN := 16.0

const PROJECTILES := {
	"corto": {
		"speed": 92.0,
		"range": 62.0,
		"curve": 0.10,
		"spread": 0.035,
		"color": Color("f4d35e")
	},
	"medio": {
		"speed": 76.0,
		"range": 112.0,
		"curve": 0.075,
		"spread": 0.022,
		"color": Color("62b6e9")
	},
	"largo": {
		"speed": 61.0,
		"range": 168.0,
		"curve": 0.045,
		"spread": 0.012,
		"color": Color("ee7d83")
	}
}

static func projectile_profile(distance: float) -> Dictionary:
	if distance <= 70.0:
		return PROJECTILES["corto"]
	if distance <= 125.0:
		return PROJECTILES["medio"]
	return PROJECTILES["largo"]

static func curved_direction(direction: Vector2, curve_sign: float, curve_amount: float, progress: float) -> Vector2:
	var curve := direction.rotated(curve_sign * curve_amount * sin(progress * PI))
	return curve.normalized()
