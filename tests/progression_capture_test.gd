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

func _check_team_member_sprite(game: Node, arena: Node2D, creature_name: String) -> void:
	if not is_instance_valid(arena):
		return
	var member: Dictionary = {}
	for candidate in game.get("team"):
		if str(candidate.get("name", "")) == creature_name:
			member = candidate
			break
	_check(not member.is_empty(), "%s no quedó disponible en el equipo" % creature_name)
	if member.is_empty():
		return
	var sprite := Sprite2D.new()
	arena.call("_configure_fighter_sprite", sprite, member, false)
	var expected_path := CREATURE_DB.sprite_path_for_name(creature_name)
	if expected_path.is_empty():
		expected_path = CREATURE_DB.sprite_path_for_index(int(member.get("sprite_index", -1)))
	_check(not expected_path.is_empty() and sprite.texture != null and sprite.texture.resource_path == expected_path, "%s no puede cargar su sprite desde el equipo en combate" % creature_name)
	sprite.free()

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
	for secret in ["000", "123", "111", "321", "789", "angelin cara de calcetin"]:
		_check(not message.contains(secret), "Un diálogo reveló un código secreto")
	var isolated_digit_pattern := RegEx.new()
	isolated_digit_pattern.compile("(^|[^0-9])[1-4]([^0-9]|$)")
	_check(isolated_digit_pattern.search(message) == null, "Un diálogo reveló una clave legendaria")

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
	var arena: Node2D
	_check(arena_script != null, "No se pudo cargar la arena para validar sprites")
	if arena_script != null:
		arena = arena_script.new()
		var records: Array[Dictionary] = CREATURE_DB.all()
		for special_name in ["Pikachu", "Mew", "Mewtwo", "DC", "CD"]:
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
	var field := LineEdit.new()
	var feedback := Label.new()
	game.add_child(field)
	game.add_child(feedback)
	game.set("professor_code_input", field)
	game.set("professor_code_feedback", feedback)
	_reset_team(game)
	game.set("selected_character", "Ailen")
	game.set("mew_unlocked", false)
	game.set("mewtwo_unlocked", false)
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
	_check_team_member_sprite(game, arena, "Mew")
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
	_check_team_member_sprite(game, arena, "Mewtwo")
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

	for protagonist in ["Adrián", "Ailen", "Ángel"]:
		_reset_team(game)
		game.set("selected_character", protagonist)
		game.set("drive_legendaries_unlocked", [])
		game.set("seen_creatures", [])
		game.set("caught_creatures", [])
		var legendary_pairs := [["1", "Zeraora"], ["2", "Charizard"], ["3", "Ho-Oh"], ["4", "Mewtwo (variante)"]]
		for pair in legendary_pairs:
			var key_code := str(pair[0])
			var creature_name := str(pair[1])
			_submit(game, field, key_code)
			_check_dialog_hides_codes(feedback)
			_check((game.get("drive_legendaries_unlocked") as Array).has(creature_name), "%s no registró la clave %s para %s" % [protagonist, key_code, creature_name])
			_check(_has_member(game, creature_name), "%s no recibió %s con la clave %s" % [protagonist, creature_name, key_code])
			_check((game.get("seen_creatures") as Array).has(creature_name), "%s no registró %s como visto en el Pokédex" % [protagonist, creature_name])
			_check((game.get("caught_creatures") as Array).has(creature_name), "%s no registró %s como obtenido en el Pokédex" % [protagonist, creature_name])
			_check_team_member_sprite(game, arena, creature_name)
		_check(not _has_member(game, "Mewtwo"), "Mewtwo de Drive se confundió con el exclusivo de Adrián")
		if protagonist == "Ángel":
			game.call("_save_game")
			var current_team: Array = game.get("team")
			current_team.clear()
			game.set("drive_legendaries_unlocked", [])
			_check(bool(game.call("_load_game")), "No se pudo cargar la partida con los cuatro desbloqueos")
			for expected_name in ["Zeraora", "Charizard", "Ho-Oh", "Mewtwo (variante)"]:
				_check(_has_member(game, expected_name), "La partida no persistió %s" % expected_name)
				_check((game.get("drive_legendaries_unlocked") as Array).has(expected_name), "No persistió el estado desbloqueado de %s" % expected_name)
				_check((game.get("caught_creatures") as Array).has(expected_name), "No persistió %s en el Pokédex" % expected_name)

	_reset_team(game)
	game.set("selected_character", "Ángel")
	game.set("drive_legendaries_unlocked", [])
	game.set("seen_creatures", [])
	game.set("caught_creatures", [])
	var full_legendary_team: Array = game.get("team")
	for full_index in range(5):
		full_legendary_team.append(game.call("_make_creature", "Espacio %d" % full_index, "Normal", "Placaje", "Eco", 4))
	_submit(game, field, "1")
	_check_dialog_hides_codes(feedback)
	_check((game.get("drive_legendaries_unlocked") as Array).has("Zeraora") and not _has_member(game, "Zeraora") and str(game.get("phase")) == "legendary_swap" and str(game.get("secret_swap_target")) == "Zeraora", "Zeraora no quedó pendiente de intercambio con el equipo lleno")
	game.call("_replace_with_secret_creature", 2)
	_check(_has_member(game, "Zeraora") and int(game.get("active_index")) == 2, "No se pudo incorporar a Zeraora al sustituir un compañero")
	_check((game.get("caught_creatures") as Array).has("Zeraora"), "Zeraora no quedó registrado en el Pokédex tras el intercambio")
	_check_team_member_sprite(game, arena, "Zeraora")
	for protagonist in ["Adrián", "Ailen", "Ángel"]:
		_reset_team(game)
		game.set("selected_character", protagonist)
		game.set("pikachu_unlocked", false)
		game.set("pikachu1_unlocked", false)
		game.set("pikachu2_unlocked", false)
		game.set("failed_secret_attempts", 0)
		game.set("wild_capture_count", 2)
		_submit(game, field, "111")
		_check_dialog_hides_codes(feedback)
		_check(not bool(game.get("pikachu_unlocked")) and not _has_member(game, "Pikachu"), "%s desbloqueó Pikachu antes de tres capturas" % protagonist)
		game.set("wild_capture_count", 3)
		_submit(game, field, "angelin cara de calcetin")
		_check_dialog_hides_codes(feedback)
		_check(bool(game.get("pikachu2_unlocked")) and _has_member(game, "Pikachu2"), "%s no obtuvo Pikachu2 con la frase exacta" % protagonist)
		_reset_team(game)
		game.set("pikachu_unlocked", false)
		game.set("pikachu1_unlocked", false)
		game.set("pikachu2_unlocked", false)
		game.set("failed_secret_attempts", 0)
		for failed_index in range(3):
			_submit(game, field, "clave-invalida-%d" % failed_index)
		_check(bool(game.get("pikachu1_unlocked")) and _has_member(game, "Pikachu1"), "%s no obtuvo Pikachu1 tras tres fallos consecutivos" % protagonist)
		game.set("pikachu_unlocked", false)
		game.set("pikachu1_unlocked", false)
		game.set("pikachu2_unlocked", false)
		game.set("failed_secret_attempts", 0)
		_submit(game, field, "111")
		_check_dialog_hides_codes(feedback)
		_check(bool(game.get("pikachu_unlocked")) and _has_member(game, "Pikachu"), "%s no obtuvo Pikachu tras tres capturas y la clave nueva" % protagonist)
		_check_team_member_sprite(game, arena, "Pikachu")

	for protagonist in ["Adrián", "Ailen", "Ángel"]:
		_reset_team(game)
		game.set("selected_character", protagonist)
		game.set("dc_unlocked", false)
		game.set("battle_wins", 0)
		game.set("wild_capture_count", 0)
		_submit(game, field, "312")
		_check(not bool(game.get("dc_unlocked")) and not _has_member(game, "DC"), "DC aceptó una clave incorrecta para %s" % protagonist)
		_submit(game, field, "321")
		_check_dialog_hides_codes(feedback)
		_check(bool(game.get("dc_unlocked")) and _has_member(game, "DC"), "%s no obtuvo DC con 321 sin requisitos de progreso" % protagonist)
		_check(game.get("seen_creatures").has("DC") and game.get("caught_creatures").has("DC"), "DC no quedó registrado en el Pokédex")
		_check_team_member_sprite(game, arena, "DC")

	for protagonist in ["Adrián", "Ailen", "Ángel"]:
		_reset_team(game)
		game.set("selected_character", protagonist)
		game.set("cd_unlocked", false)
		game.set("battle_wins", 0)
		game.set("wild_capture_count", 0)
		(game.get("seen_creatures") as Array).erase("CD")
		(game.get("caught_creatures") as Array).erase("CD")
		_submit(game, field, "987")
		_check(not bool(game.get("cd_unlocked")) and not _has_member(game, "CD"), "CD aceptó una clave incorrecta para %s" % protagonist)
		_submit(game, field, "789")
		_check_dialog_hides_codes(feedback)
		_check(bool(game.get("cd_unlocked")) and _has_member(game, "CD"), "%s no obtuvo CD con 789 sin requisitos de progreso" % protagonist)
		_check(game.get("seen_creatures").has("CD") and game.get("caught_creatures").has("CD"), "CD no quedó registrado en el Pokédex")
		_check_team_member_sprite(game, arena, "CD")

	_reset_team(game)
	game.set("selected_character", "Ángel")
	game.set("dc_unlocked", false)
	game.set("battle_wins", 0)
	game.set("wild_capture_count", 0)
	var full_team: Array = game.get("team")
	for member_index in range(5):
		full_team.append(game.call("_make_creature", "Aliado %d" % member_index, "Normal", "Placaje", "Eco", 4))
	_submit(game, field, "321")
	_check(bool(game.get("dc_unlocked")) and not _has_member(game, "DC") and str(game.get("phase")) == "dc_swap", "DC no quedó desbloqueado y pendiente de intercambio con el equipo lleno")
	game.call("_replace_with_dc", 2)
	_check(_has_member(game, "DC") and int(game.get("active_index")) == 2, "No se pudo incorporar y seleccionar a DC al intercambiar un compañero")
	_check_team_member_sprite(game, arena, "DC")

	_reset_team(game)
	game.set("selected_character", "Ailen")
	game.set("cd_unlocked", false)
	game.set("battle_wins", 0)
	game.set("wild_capture_count", 0)
	var full_cd_team: Array = game.get("team")
	for cd_member_index in range(5):
		full_cd_team.append(game.call("_make_creature", "Aliado CD %d" % cd_member_index, "Normal", "Placaje", "Eco", 4))
	_submit(game, field, "789")
	_check(bool(game.get("cd_unlocked")) and not _has_member(game, "CD") and str(game.get("phase")) == "cd_swap", "CD no quedó pendiente de intercambio con el equipo lleno")
	game.call("_replace_with_cd", 2)
	_check(_has_member(game, "CD") and int(game.get("active_index")) == 2, "No se pudo incorporar y seleccionar a CD al intercambiar un compañero")
	_check_team_member_sprite(game, arena, "CD")

	_reset_team(game)
	game.set("selected_character", "Adrián")
	game.set("dc_unlocked", false)
	game.set("cd_unlocked", false)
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

	if is_instance_valid(arena):
		arena.free()
	game.queue_free()
	await process_frame
	if failures.is_empty():
		print("PROGRESSION/CAPTURE PASS: códigos exclusivos, DC/CD, límites 20/3, sprites y captura salvaje validados.")
		quit(0)
	else:
		for failure in failures:
			push_error("PROGRESSION/CAPTURE FAIL: " + failure)
		quit(1)
