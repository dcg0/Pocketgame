extends SceneTree

const CREATURE_DB = preload("res://src/combat/creature_catalog.gd")

var failures: Array[String] = []

func _initialize() -> void:
	call_deferred("_run")

func _check(condition: bool, message: String) -> void:
	if not condition:
		failures.append(message)

func _run() -> void:
	var records: Array[Dictionary] = CREATURE_DB.all()
	var player_profile: Dictionary = records[0].duplicate(true)
	var opponent_profile: Dictionary = records[1].duplicate(true)
	opponent_profile["name"] = "Rival de prueba"
	opponent_profile["trainer_name"] = "Entrenadora de prueba"
	var arena_script := load("res://src/combat/arena_action_battle.gd") as GDScript
	_check(arena_script != null, "No se pudo cargar el script de arena")
	if arena_script == null:
		quit(1)
		return
	var arena: Node2D = arena_script.new()
	root.add_child(arena)
	arena.setup(player_profile, opponent_profile, 5, "res://assets/graphics/arenas/arena1.png", false, false)

	var player_sprite := arena.get("player_sprite") as Sprite2D
	var opponent_sprite := arena.get("opponent_sprite") as Sprite2D
	_check(is_instance_valid(player_sprite) and player_sprite.flip_h, "El jugador no mira hacia la derecha al iniciar")
	_check(is_instance_valid(opponent_sprite) and not opponent_sprite.flip_h, "El rival no mira hacia la izquierda al iniciar")
	for custom_name in ["Llampi", "Burbuja", "Florita"]:
		var custom_profile: Dictionary = {}
		for record in records:
			if str(record.get("name", "")) == custom_name:
				custom_profile = record
				break
		_check(not custom_profile.is_empty(), "No existe el registro de %s" % custom_name)
		if custom_profile.is_empty():
			continue
		var custom_path := CREATURE_DB.sprite_path_for_name(custom_name)
		var custom_player := Sprite2D.new()
		var custom_rival := Sprite2D.new()
		arena.call("_configure_fighter_sprite", custom_player, custom_profile, false)
		arena.call("_configure_fighter_sprite", custom_rival, custom_profile, true)
		_check(custom_player.texture != null and custom_player.texture.resource_path == custom_path, "No se carga la imagen nueva de %s" % custom_name)
		_check(custom_rival.texture != null and custom_rival.texture.resource_path == custom_path, "El rival no usa la imagen nueva de %s" % custom_name)
		_check(custom_player.flip_h, "%s como jugador debe mirar hacia el oponente" % custom_name)
		_check(not custom_rival.flip_h, "%s como rival debe mirar hacia el jugador" % custom_name)
		custom_player.free()
		custom_rival.free()
	_check(str(arena.get("message")).contains("Entrenadora de prueba"), "La presentación inicial no identifica al entrenador")
	_check(str(arena.get("message")).contains("Rival de prueba"), "La presentación inicial no identifica al contrincante")

	var controls: Array = arena.get("combat_controls") + arena.get("direction_controls")
	var controls_blocked := true
	for control in controls:
		if not control.disabled:
			controls_blocked = false
	_check(controls_blocked, "Los controles deben esperar a que termine la presentación")

	var start_position: Vector2 = arena.get("opponent_position")
	arena.call("_process", 1.0)
	var first_position: Vector2 = arena.get("opponent_position")
	_check(first_position.distance_to(start_position) >= 20.0, "La IA no empezó a moverse durante la batalla")
	_check(float(arena.get("intro_timer")) > 0.0, "La presentación terminó antes del tiempo previsto")
	arena.call("_process", 1.0)
	_check(float(arena.get("intro_timer")) == 0.0, "La presentación no terminó después de 2 segundos simulados")
	_check(str(arena.get("message")).contains("Muévete"), "El mensaje de combate no cambió al terminar la presentación")

	var touch_directions: Dictionary = arena.get("touch_directions")
	touch_directions["right"] = true
	arena.call("_process", 0.1)
	touch_directions["right"] = false
	_check(player_sprite.flip_h, "El jugador debe mirar hacia el rival situado a su derecha")
	touch_directions["left"] = true
	arena.call("_process", 0.1)
	touch_directions["left"] = false
	_check(player_sprite.flip_h, "El jugador debe seguir mirando al rival aunque se aleje de él")

	arena.set("player_position", Vector2(210, 93))
	arena.set("opponent_position", Vector2(150, 72))
	arena.call("_update_fighter_orientations")
	_check(not player_sprite.flip_h, "El jugador situado a la derecha debe mirar hacia la izquierda")
	_check(opponent_sprite.flip_h, "El rival situado a la izquierda debe mirar hacia la derecha")
	arena.set("opponent_target_position", Vector2(150, 72))
	arena.set("opponent_move_timer", 1.0)
	arena.set("opponent_move_speed", 0.0)
	arena.call("_update_opponent_movement", 0.01)
	_check(opponent_sprite.flip_h, "El rival situado a la izquierda del jugador debe mirar a la derecha")

	arena.call("_fire_player_shot", 2)
	arena.call("_fire_enemy_shot")
	var shots: Array = arena.get("shots")
	_check(shots.size() == 2, "No se crearon los dos proyectiles de prueba")
	if shots.size() == 2:
		_check(float(shots[0]["speed"]) == 118.0, "El proyectil largo del jugador no usa la velocidad reducida")
		_check(float(shots[1]["speed"]) == 78.0, "El proyectil del rival no usa la velocidad reducida")

	arena.queue_free()
	await process_frame
	if failures.is_empty():
		print("ARENA BEHAVIOR PASS: orientación, presentación, movimiento autónomo, controles y proyectiles verificados.")
		quit(0)
	else:
		for failure in failures:
			push_error("ARENA BEHAVIOR FAIL: " + failure)
		quit(1)
