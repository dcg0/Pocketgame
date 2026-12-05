extends SceneTree

const CREATURE_DB = preload("res://src/combat/creature_catalog.gd")
var failures: Array[String] = []

func _initialize() -> void:
	call_deferred("_run")

func _check(condition: bool, message: String) -> void:
	if not condition:
		failures.append(message)

func _has_member(game: Node, creature_name: String) -> bool:
	for member in game.get("team"):
		if str(member.get("name", "")) == creature_name:
			return true
	return false

func _reset_team(game: Node) -> void:
	var team: Array = game.get("team")
	team.clear()
	team.append(game.call("_make_creature", "Llampi", "Fuego", "Chispa", "Colmillo", 5))
	game.set("active_index", 0)

func _submit(game: Node, field: LineEdit, code: String) -> void:
	field.text = code
	game.call("_redeem_professor_code")

func _check_dialog_hides_codes(feedback: Label) -> void:
	var message := feedback.text.to_lower()
	for secret in ["000", "123", "angelin cara de calcetin"]:
		_check(not message.contains(secret), "Un diálogo reveló un código secreto")

func _run() -> void:
	var packed := load("res://src/main/main.tscn") as PackedScene
	_check(packed != null, "No se pudo cargar la escena principal")
	if packed == null:
		quit(1)
		return
	var game: Node = packed.instantiate()
	root.add_child(game)
	await process_frame
	var arena_script := load("res://src/combat/arena_action_battle.gd") as GDScript
	_check(arena_script != null, "No se pudo cargar la arena para validar sprites")
	if arena_script != null:
		var arena: Node2D = arena_script.new()
		var records: Array[Dictionary] = CREATURE_DB.all()
		for special_name in ["Pikachu", "Mew", "Mewtwo"]:
			var profile: Dictionary = {}
			for record in records:
				if str(record.get("name", "")) == special_name:
					profile = record
					break
			_check(not profile.is_empty(), "Falta el perfil de %s" % special_name)
			if profile.is_empty():
				continue
			var sprite_path := str(profile.get("sprite_path", ""))
			_check(not sprite_path.is_empty() and ResourceLoader.exists(sprite_path), "Falta el sprite de %s: %s" % [special_name, sprite_path])
			if not sprite_path.is_empty() and ResourceLoader.exists(sprite_path):
				var fighter := Sprite2D.new()
				arena.call("_configure_fighter_sprite", fighter, profile, false)
				_check(fighter.texture != null and fighter.texture.resource_path == sprite_path, "La arena no asigna el sprite de %s" % special_name)
				fighter.free()
		arena.free()
	var field := LineEdit.new()
	var feedback := Label.new()
	game.add_child(field)
	game.add_child(feedback)
	game.set("professor_code_input", field)
	game.set("professor_code_feedback", feedback)
	_reset_team(game)
	game.set("selected_character", "Ailen")
	game.set("battle_wins", 19)
	_submit(game, field, "000")
	_check_dialog_hides_codes(feedback)
	_check(not bool(game.get("mew_unlocked")) and not _has_member(game, "Mew"), "Mew se desbloqueó antes de veinte victorias")
	game.set("battle_wins", 20)
	_submit(game, field, "123")
	_check_dialog_hides_codes(feedback)
	_check(not bool(game.get("mew_unlocked")) and not bool(game.get("mewtwo_unlocked")), "Ailen aceptó el código exclusivo de Adrián")
	_submit(game, field, "000")
	_check_dialog_hides_codes(feedback)
	_check(bool(game.get("mew_unlocked")) and _has_member(game, "Mew"), "Ailen no obtuvo Mew después de veinte victorias y su código")
	_check(not bool(game.get("mewtwo_unlocked")) and not _has_member(game, "Mewtwo"), "Ailen pudo obtener Mewtwo")

	_reset_team(game)
	game.set("selected_character", "Adrián")
	game.set("mew_unlocked", false)
	game.set("mewtwo_unlocked", false)
	game.set("battle_wins", 19)
	_submit(game, field, "123")
	_check_dialog_hides_codes(feedback)
	_check(not bool(game.get("mewtwo_unlocked")), "Mewtwo se desbloqueó antes de veinte victorias")
	game.set("battle_wins", 20)
	_submit(game, field, "000")
	_check_dialog_hides_codes(feedback)
	_check(not bool(game.get("mew_unlocked")) and not bool(game.get("mewtwo_unlocked")), "Adrián aceptó el código de Mew")
	_submit(game, field, "123")
	_check_dialog_hides_codes(feedback)
	_check(bool(game.get("mewtwo_unlocked")) and _has_member(game, "Mewtwo"), "Adrián no obtuvo Mewtwo después de veinte victorias y su código")
	_check(not bool(game.get("mew_unlocked")) and not _has_member(game, "Mew"), "Adrián pudo obtener Mew")

	_reset_team(game)
	game.set("selected_character", "Ángel")
	game.set("mew_unlocked", false)
	game.set("mewtwo_unlocked", false)
	game.set("battle_wins", 20)
	_submit(game, field, "000")
	_check_dialog_hides_codes(feedback)
	_submit(game, field, "123")
	_check_dialog_hides_codes(feedback)
	_check(not bool(game.get("mew_unlocked")) and not bool(game.get("mewtwo_unlocked")), "Ángel obtuvo un legendario reservado a otro protagonista")

	_reset_team(game)
	game.set("pikachu_unlocked", false)
	game.set("wild_capture_count", 2)
	_submit(game, field, "angelin cara de calcetin")
	_check_dialog_hides_codes(feedback)
	_check(not bool(game.get("pikachu_unlocked")) and not _has_member(game, "Pikachu"), "Pikachu se desbloqueó antes de tres capturas")
	game.set("wild_capture_count", 3)
	_submit(game, field, "angelin cara de calcetin")
	_check_dialog_hides_codes(feedback)
	_check(bool(game.get("pikachu_unlocked")) and _has_member(game, "Pikachu"), "El protagonista no obtuvo Pikachu tras tres capturas y la clave")

	_reset_team(game)
	game.set("selected_character", "Adrián")
	game.set("wild_capture_count", 2)
	game.set("battle_wins", 0)
	game.set("encounter_kind", "wild")
	game.set("enemy_profile", {"name": "Pokémon de prueba", "type": "Normal", "attacks": [], "sprite_index": -1})
	game.set("enemy_level", 4)
	var inventory: Dictionary = game.get("inventory")
	inventory["Pokébolas"] = 1
	game.call("_on_action_battle_finished", {"action": "capture"})
	_check(int(inventory["Pokébolas"]) == 0, "La captura no consumió una Pokébola")
	_check(int(game.get("wild_capture_count")) == 3, "La captura exitosa no incrementó el contador de Pokémon")
	_check(int(game.get("battle_wins")) == 1, "La captura posterior a la victoria no contó como batalla ganada")
	_check(_has_member(game, "Pokémon de prueba"), "El Pokémon capturado no se añadió al equipo")
	_check(game.get("caught_creatures").has("Pokémon de prueba"), "El Pokémon capturado no se registró en la Pokédex")

	_reset_team(game)
	game.set("encounter_kind", "trainer")
	inventory["Pokébolas"] = 1
	var wins_before := int(game.get("battle_wins"))
	var captures_before := int(game.get("wild_capture_count"))
	game.call("_on_action_battle_finished", {"action": "capture"})
	_check(int(inventory["Pokébolas"]) == 1, "Se gastó una Pokébola fuera de un encuentro salvaje")
	_check(int(game.get("wild_capture_count")) == captures_before and int(game.get("battle_wins")) == wins_before, "Se registró una captura o victoria inválida")
	_check(not _has_member(game, "Pokémon de prueba"), "Se capturó un Pokémon de entrenador")

	game.queue_free()
	await process_frame
	if failures.is_empty():
		print("PROGRESSION/CAPTURE PASS: códigos exclusivos, límites 20/3 y captura salvaje validados.")
		quit(0)
	else:
		for failure in failures:
			push_error("PROGRESSION/CAPTURE FAIL: " + failure)
		quit(1)
