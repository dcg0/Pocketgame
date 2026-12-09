extends SceneTree

const CREATURE_DB = preload("res://src/combat/creature_catalog.gd")

var failures: Array[String] = []

func _initialize() -> void:
	call_deferred("_run")

func _check(condition: bool, message: String) -> void:
	if not condition:
		failures.append(message)

func _make_test_shot(side: String, position: Vector2, direction: Vector2 = Vector2.ZERO, speed := 0.0, radius := 3.0) -> Dictionary:
	return {
		"side": side,
		"position": position,
		"direction": direction,
		"travel": 0.0,
		"range": 1000.0,
		"speed": speed,
		"damage": 1,
		"radius": radius,
		"color": Color.WHITE,
		"trail": Color.WHITE,
		"move_name": "Prueba"
	}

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

	var hud_layer := arena.get("layer") as CanvasLayer
	var health_bar_rects: Array[ColorRect] = []
	var hud_labels := 0
	var hud_buttons := 0
	for hud_node in hud_layer.get_children():
		if hud_node is Label:
			hud_labels += 1
		elif hud_node is ColorRect:
			health_bar_rects.append(hud_node as ColorRect)
			_check((hud_node as ColorRect).position.y + (hud_node as ColorRect).size.y <= 10.0, "Una barra de vida ocupa demasiada altura")
		elif hud_node is Button:
			hud_buttons += 1
			_check((hud_node as Button).position.y >= 116.0, "Un botón de combate invade el campo de batalla")
	_check(hud_labels == 0, "El HUD todavía coloca texto encima de la arena")
	_check(health_bar_rects.size() == 4, "El HUD debe mostrar solamente dos barras de vida")
	_check(hud_buttons == 7, "Los controles de movimiento y ataque no están completos")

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

	var controls: Array = arena.get("combat_controls") + arena.get("direction_controls")
	var controls_ready := true
	for control in controls:
		if control.disabled:
			controls_ready = false
	_check(controls_ready, "Los controles deben estar activos sin una presentación que cubra la arena")

	var start_position: Vector2 = arena.get("opponent_position")
	arena.call("_process", 1.0)
	var first_position: Vector2 = arena.get("opponent_position")
	_check(first_position.distance_to(start_position) >= 20.0, "La IA no empezó a moverse durante la batalla")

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

	var shots: Array = arena.get("shots")
	shots.clear()
	arena.call("_fire_player_shot", 2)
	arena.call("_fire_enemy_shot")
	_check(shots.size() == 2, "No se crearon los dos proyectiles de prueba")
	if shots.size() == 2:
		_check(float(shots[0]["speed"]) == 86.0, "El proyectil largo del jugador no usa la velocidad remasterizada")
		_check(int(shots[0]["damage"]) <= 3, "El proyectil del jugador conserva demasiado daño")
		_check(float(shots[1]["speed"]) < 78.0, "El proyectil del rival no fue ralentizado")
		_check(int(shots[1]["damage"]) <= 2, "El proyectil del rival conserva demasiado daño")

		shots.clear()
		for _shot_index in range(6):
			var cooldowns: Array = arena.get("cooldowns")
			cooldowns.fill(0.0)
			arena.call("_fire_player_shot", 0)
		_check(float(arena.get("player_fatigue_timer")) == 3.0, "El Pokémon no entra en cansancio tras lanzar muchos proyectiles")
		var shots_during_fatigue := shots.size()
		arena.call("_fire_player_shot", 0)
		_check(shots.size() == shots_during_fatigue, "El Pokémon cansado todavía puede disparar")
		arena.call("_process", 1.0)
		_check(float(arena.get("player_fatigue_timer")) > 0.0, "El cansancio termina antes de tres segundos")

	shots.clear()
	shots.append(_make_test_shot("player", Vector2(180, 40)))
	shots.append(_make_test_shot("enemy", Vector2(185, 40)))
	arena.call("_update_shots", 0.016)
	_check(shots.is_empty(), "Dos proyectiles opuestos que se tocan no desaparecen juntos")

	shots.clear()
	shots.append(_make_test_shot("player", Vector2(100, 60), Vector2.RIGHT, 120.0))
	shots.append(_make_test_shot("enemy", Vector2(110, 60), Vector2.LEFT, 120.0))
	arena.call("_update_shots", 0.1)
	_check(shots.is_empty(), "Dos proyectiles opuestos rápidos se cruzan sin colisionar")

	shots.clear()
	shots.append(_make_test_shot("player", Vector2(180, 40)))
	shots.append(_make_test_shot("enemy", Vector2(250, 40)))
	arena.call("_update_shots", 0.016)
	_check(shots.size() == 2, "Dos proyectiles opuestos que no se tocan desaparecen")

	shots.clear()
	shots.append(_make_test_shot("player", Vector2(180, 40)))
	shots.append(_make_test_shot("player", Vector2(181, 40)))
	arena.call("_update_shots", 0.016)
	_check(shots.size() == 2, "Dos proyectiles del mismo bando no deben cancelarse")

	arena.queue_free()
	await process_frame
	var wild_arena: Node2D = arena_script.new()
	root.add_child(wild_arena)
	wild_arena.setup(player_profile, opponent_profile, 5, "res://assets/graphics/arenas/arena1.png", true, true)
	var escape_button: Button
	for hud_node in (wild_arena.get("layer") as CanvasLayer).get_children():
		if hud_node is Button:
			_check((hud_node as Button).position.y >= 116.0, "Un botón de combate salvaje invade el campo")
			if (hud_node as Button).text == "Huir":
				escape_button = hud_node as Button
	_check(is_instance_valid(escape_button), "El botón táctil para huir no está disponible")
	if is_instance_valid(escape_button):
		_check(escape_button.position.y >= 116.0, "El botón Huir tapa la arena")
	wild_arena.queue_free()
	await process_frame

	if failures.is_empty():
		print("ARENA BEHAVIOR PASS: HUD despejado, barras superiores, controles inferiores, orientación, movimiento, disparos y colisión entre equipos verificados.")
		quit(0)
	else:
		for failure in failures:
			push_error("ARENA BEHAVIOR FAIL: " + failure)
		quit(1)
