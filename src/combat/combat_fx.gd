extends Node2D
class_name CombatFX

## Capa visual ligera para la arena: criaturas pequeñas, animación de respiración,
## retroceso al impactar y proyectiles con curva controlada.

var attacker_type := "Fuego"
var defender_type := "Agua"
var elapsed := 0.0
var shot_timer := 0.0
var hit_flash := 0.0
var attacker_flash := 0.0
var defender_flash := 0.0
var projectiles: Array[Dictionary] = []
var rng := RandomNumberGenerator.new()

var type_colors := {
	"Fuego": Color("e85d4a"),
	"Agua": Color("4aa3df"),
	"Planta": Color("63b76b"),
	"Eléctrico": Color("f2c94c"),
	"Fantasma": Color("9564b8"),
	"Roca": Color("a28c72"),
	"Sombra": Color("4f465d"),
	"Caos": Color("d45c9b")
}

func configure(attacker: String, defender: String) -> void:
	attacker_type = attacker
	defender_type = defender
	rng.seed = hash(attacker + defender)
	queue_redraw()

func _ready() -> void:
	z_index = 5

func _process(delta: float) -> void:
	elapsed += delta
	shot_timer += delta
	hit_flash = maxf(0.0, hit_flash - delta)
	attacker_flash = maxf(0.0, attacker_flash - delta)
	defender_flash = maxf(0.0, defender_flash - delta)
	if shot_timer >= 0.95:
		shot_timer = 0.0
		_spawn_projectile()
	for projectile in projectiles:
		projectile["age"] += delta
		var progress: float = projectile["age"] / projectile["duration"]
		if progress >= 1.0:
			defender_flash = 0.14
			projectile["done"] = true
	projectiles = projectiles.filter(func(p: Dictionary) -> bool: return not p["done"])
	queue_redraw()

func _spawn_projectile() -> void:
	var from_left := projectiles.size() % 2 == 0
	var origin := Vector2(72, 98) if from_left else Vector2(248, 98)
	var target := Vector2(248, 98) if from_left else Vector2(72, 98)
	var distance := origin.distance_to(target)
	var profile: Dictionary = CombatRules.projectile_profile(distance)
	var direction := origin.direction_to(target)
	var duration: float = distance / profile["speed"]
	var curve_sign := 1.0 if rng.randi_range(0, 1) == 0 else -1.0
	projectiles.append({
		"origin": origin,
		"direction": direction,
		"distance": distance,
		"duration": duration,
		"age": 0.0,
		"curve": profile["curve"],
		"curve_sign": curve_sign,
		"color": type_colors.get(attacker_type if from_left else defender_type, Color.WHITE),
		"done": false
	})

func _draw() -> void:
	_draw_creature(Vector2(72, 98), type_colors.get(attacker_type, Color.WHITE), sin(elapsed * 5.0) * 1.5, attacker_flash)
	_draw_creature(Vector2(248, 98), type_colors.get(defender_type, Color.WHITE), sin(elapsed * 5.0 + PI) * 1.5, defender_flash)
	_draw_hp_bar(Vector2(48, 76), 0.82, type_colors.get(attacker_type, Color.WHITE))
	_draw_hp_bar(Vector2(224, 76), 0.68, type_colors.get(defender_type, Color.WHITE))
	for projectile in projectiles:
		_draw_projectile(projectile)

func _draw_creature(center: Vector2, color: Color, bob: float, flash: float) -> void:
	var body := center + Vector2(0, bob)
	var draw_color := Color.WHITE if flash > 0.0 else color
	draw_circle(body, CombatRules.CREATURE_RADIUS, draw_color)
	draw_circle(body + Vector2(-3, -2), 1.5, Color("18233a"))
	draw_circle(body + Vector2(3, -2), 1.5, Color("18233a"))
	draw_line(body + Vector2(-3, 3), body + Vector2(3, 3), Color("18233a"), 1.0)
	draw_arc(body, CombatRules.CREATURE_RADIUS + 3.0, 0, TAU, 20, Color(1, 1, 1, 0.22), 1.0)

func _draw_hp_bar(pos: Vector2, amount: float, color: Color) -> void:
	draw_rect(Rect2(pos, Vector2(48, 3)), Color("251b2b"))
	draw_rect(Rect2(pos + Vector2(1, 1), Vector2(46 * amount, 1)), color)

func _draw_projectile(projectile: Dictionary) -> void:
	var progress: float = clampf(projectile["age"] / projectile["duration"], 0.0, 1.0)
	var direction: Vector2 = projectile["direction"]
	var travel := projectile["distance"] * progress
	var curved := CombatRules.curved_direction(direction, projectile["curve_sign"], projectile["curve"], progress)
	var center: Vector2 = projectile["origin"] + direction * travel
	center += direction.orthogonal() * sin(progress * PI) * projectile["distance"] * projectile["curve"]
	draw_circle(center, CombatRules.PROJECTILE_RADIUS, projectile["color"])
	draw_line(center - curved * 5.0, center, Color(projectile["color"], 0.35), 1.0)
