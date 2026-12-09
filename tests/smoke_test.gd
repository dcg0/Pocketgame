extends SceneTree

const MAIN_SCENE := "res://src/main/main.tscn"
const MAIN_SCRIPT := "res://src/main/main.gd"
const ARENA_SCRIPT := "res://src/combat/arena_action_battle.gd"
const CATALOG_SCRIPT := "res://src/combat/creature_catalog.gd"
const CREATURE_DB = preload("res://src/combat/creature_catalog.gd")

var failures: Array[String] = []

func _init() -> void:
	call_deferred("_run")

func _check(condition: bool, message: String) -> void:
	if not condition:
		failures.append(message)

func _text(path: String) -> String:
	if not FileAccess.file_exists(path):
		_check(false, "No existe el archivo: %s" % path)
		return ""
	return FileAccess.get_file_as_string(path)

func _run() -> void:
	var project_text := _text("res://project.godot")
	var export_text := _text("res://export_presets.cfg")
	var main_text := _text(MAIN_SCRIPT)
	var arena_text := _text(ARENA_SCRIPT)
	var catalog_text := _text(CATALOG_SCRIPT)
	var music_text := _text("res://src/autoloads/music_player/music_player.gd")

	_check(FileAccess.file_exists(MAIN_SCENE), "No existe la escena principal")
	_check(project_text.contains("config/name=\"PoketGame\""), "El título del proyecto no es PoketGame")
	_check(project_text.contains("config/icon=\"res://assets/graphics/branding/poketgame_app_icon_512.png\""), "El icono del proyecto no usa el emblema adjunto")
	_check(export_text.contains("package/name=\"PoketGame\"") and export_text.contains("package/unique_name=\"com.dcg0.poketgame\""), "El paquete Android no conserva la identidad pedida")
	_check(export_text.contains("version/code=5") and export_text.contains("version/name=\"1.2.2\""), "La versión Android no se incrementó para esta actualización")
	_check(export_text.contains("poketgame_launcher_192.png") and export_text.contains("poketgame_adaptive_foreground_432.png") and export_text.contains("poketgame_adaptive_background_432.png"), "El preset Android no configura el emblema adaptativo")
	_check(main_text.contains("res://assets/graphics/branding/portada_principal.png"), "La pantalla de inicio no usa la portada actual")
	_check(project_text.contains("MusicPlayer") and project_text.contains("ScenesManager"), "Faltan autoloads requeridos")

	for path in [
		"res://assets/audio/music/aventura_mundos.mp3",
		"res://assets/audio/music/arena_combate.mp3",
		"res://assets/audio/sfx/ui_confirmacion.mp3",
		"res://assets/audio/sfx/impacto_elemental.mp3",
		"res://assets/audio/sfx/captura_exitosa.mp3"
	]:
		_check(FileAccess.file_exists(path), "Falta recurso de audio: %s" % path)
	_check(music_text.contains("func play_title_music") and music_text.contains("func play_world_music") and music_text.contains("func play_battle_music"), "Faltan wrappers de música")
	_check(music_text.contains("sfx_player.bus = \"Sounds\""), "Los efectos no usan el bus Sounds")

	var ailen_story := _text("res://story/historia-ailen.txt")
	var angel_story := _text("res://story/historia-angel.txt")
	var adrian_story := _text("res://story/prologo-adrian.txt")
	_check(main_text.contains("active_story_id = \"ailen\"") and main_text.contains("active_story_id = \"angel\""), "No se seleccionan historias individuales para Ailen y Ángel")
	_check(main_text.contains("const AILEN_STORY_LINES") and main_text.contains("const ANGEL_STORY_LINES") and main_text.contains("func _story_lines_for_active"), "Falta contenido narrativo por personaje")
	_check(ailen_story.contains("AILEN: EL CAMINO HACIA MEW") and angel_story.contains("ÁNGEL: EL NUEVO MAESTRO POKÉMON"), "Falta el texto de las historias individuales")
	_check(adrian_story.contains("Adrián") and main_text.contains("const ADRIAN_STORY_AUDIO"), "Falta la historia de Adrián")
	_check(main_text.contains("func _toggle_story_narration") and main_text.contains("func _story_audio_paths"), "Falta el flujo de narración")
	for filename in ["ailen_angel_1.png", "ailen_angel_2.png", "ailen_angel_3.png", "ailen_angel_4.jpg", "ailen_angel_5.png"]:
		_check(FileAccess.file_exists("res://assets/graphics/story/" + filename), "Falta ilustración de Ailen: %s" % filename)
	for filename in ["angel_cover.jpg", "angel_lab.jpg", "angel_advice.jpg", "angel_journey.jpg"]:
		_check(FileAccess.file_exists("res://assets/graphics/story/angel/" + filename), "Falta ilustración de Ángel: %s" % filename)
	for index in range(1, 6):
		_check(FileAccess.file_exists("res://assets/audio/story/ailen_%02d.ogg" % index), "Falta el audio comprimido de Ailen, escena %d" % index)
	for index in range(1, 14):
		_check(FileAccess.file_exists("res://assets/audio/story/angel_%02d.ogg" % index), "Falta el audio comprimido de Ángel, escena %d" % index)
	for index in range(1, 8):
		_check(FileAccess.file_exists("res://assets/audio/story/adrian_%02d.ogg" % index), "Falta el audio comprimido de Adrián, escena %d" % index)

	var records: Array[Dictionary] = CREATURE_DB.all()
	_check(records.size() == 130, "El catálogo debe contener 130 registros; hay %d" % records.size())
	_check(catalog_text.contains("for sprite_index in range(94)"), "Falta el grupo de 94 entradas numeradas")
	_check(catalog_text.contains("_record(\"Llampi\"") and catalog_text.contains("_record(\"Florita\"") and catalog_text.contains("_record(\"Burbuja\"") and catalog_text.contains("_record(\"DC\"") and catalog_text.contains("_record(\"CD\""), "Faltan las criaturas personalizadas de inicio o DC/CD")
	_check(catalog_text.contains("_record(\"Pikachu\""), "Falta Pikachu en el catálogo")
	for legendary_name in ["Zeraora", "Charizard", "Ho-Oh", "Mewtwo (variante)"]:
		var found := false
		for record in records:
			if str(record.get("name", "")) == legendary_name:
				found = true
		_check(found, "Falta la entrada legendaria %s" % legendary_name)

	var rival_start := main_text.find("const WORLD_RIVALS := [")
	var rival_end := main_text.find("const AILEN_STORY_IMAGES", rival_start)
	var rival_block := main_text.substr(rival_start, rival_end - rival_start) if rival_start >= 0 and rival_end > rival_start else ""
	var genders: Array[String] = []
	for line in rival_block.split("\n"):
		if line.contains("\"gender\": \"Mujer\""):
			genders.append("Mujer")
		elif line.contains("\"gender\": \"Hombre\""):
			genders.append("Hombre")
	_check(genders.size() == 10, "Deben existir diez perfiles de rivales visibles")
	for i in range(genders.size()):
		_check(genders[i] == ("Mujer" if i % 2 == 0 else "Hombre"), "El género de los rivales debe alternarse")
	_check(main_text.contains("_add_world_rival(WORLD_RIVALS[zone_index])"), "No se agrega el rival al paisaje de cada mundo")
	_check(not main_text.contains("func _start_world_trainer"), "Quedó una ruta de entrenadores genéricos duplicados")

	_check(main_text.contains("PIKACHU_SECRET_CODE := \"111\""), "El código de Pikachu no coincide con el indicado")
	_check(main_text.contains("DC_SECRET_CODE := \"321\"") and main_text.contains("cfg.set_value(\"game\", \"dc_unlocked\", dc_unlocked)"), "DC no tiene su clave o no persiste su desbloqueo")
	_check(main_text.contains("CD_SECRET_CODE := \"789\"") and main_text.contains("cfg.set_value(\"game\", \"cd_unlocked\", cd_unlocked)"), "CD no tiene su clave o no persiste su desbloqueo")
	_check(main_text.contains("AILEN_MEW_SECRET_CODE := \"000\"") and main_text.contains("ADRIAN_MEWTWO_SECRET_CODE := \"123\""), "Los códigos por protagonista no están separados")
	_check(main_text.contains("battle_wins < SECRET_BATTLE_REQUIREMENT") and main_text.contains("wild_capture_count < PIKACHU_CAPTURE_REQUIREMENT"), "Faltan requisitos de veinte victorias y tres capturas")
	_check(main_text.contains("selected_character == \"Ailen\" and mew_unlocked") and main_text.contains("selected_character == \"Adrián\" and mewtwo_unlocked"), "Mew y Mewtwo no son exclusivos de sus protagonistas")
	_check(main_text.contains("encounter_kind != \"wild\"") and main_text.contains("wild_capture_count += 1") and main_text.contains("battle_wins += 1"), "La captura no valida el combate ni registra progreso")
	_check(main_text.contains("active_index = clampi(active_index, 0, team.size() - 1)"), "El índice activo no se corrige tras migrar la partida")
	_check(not main_text.contains("Mew y Mewtwo ya forman parte"), "El mensaje del Profesor revela una combinación imposible de exclusivos")
	var sites_start := main_text.find("const HIDDEN_LEGENDARY_SITES := {")
	var sites_end := main_text.find("const CHARACTER_DATA", sites_start)
	var sites_block := main_text.substr(sites_start, sites_end - sites_start) if sites_start >= 0 and sites_end > sites_start else ""
	_check(not sites_block.contains("\"Mew\"") and not sites_block.contains("\"Mewtwo\""), "Mew y Mewtwo no deben desbloquearse desde santuarios")

	_check(main_text.contains("button.size = Vector2(24, 31)"), "El D-pad del mapa no usa el tamaño táctil validado")
	_check(arena_text.contains("Vector2(28, 31)"), "El D-pad de la arena no usa el tamaño táctil validado")
	_check(arena_text.contains("Vector2(88, 144)") and arena_text.contains("Vector2(162, 144)") and arena_text.contains("Vector2(236, 144)"), "Los tres ataques no están en la franja inferior")
	_check(arena_text.contains("const FIELD_BOTTOM := 116.0") and arena_text.contains("field_size := Vector2(VIEW_SIZE.x, FIELD_BOTTOM)"), "El campo no está ampliado hasta la nueva franja inferior")
	_check(arena_text.contains("draw_rect(Rect2(0, FIELD_BOTTOM, VIEW_SIZE.x, VIEW_SIZE.y - FIELD_BOTTOM)"), "La franja inferior de controles no está reservada")
	_check(arena_text.contains("player_bar = _add_bar(Vector2(8, 5)") and arena_text.contains("opponent_bar = _add_bar(Vector2(200, 5)"), "Las dos barras de vida no están en la franja superior")
	_check(not arena_text.contains("player_name_label") and not arena_text.contains("message_label") and not arena_text.contains("player_hp_text"), "El HUD todavía muestra texto que tapa la arena")
	_check(arena_text.contains("_small_button(\"Huir\", Vector2(270, 117)"), "El botón Huir no está fuera del campo de batalla")
	_check(main_text.contains("maxi(font_size, 10)"), "El texto general del juego no tiene un tamaño mínimo legible")
	_check(main_text.contains("enemy_profile[\"trainer_name\"] = current_rival"), "El nombre del entrenador no se transmite a la batalla")
	_check(arena_text.contains("func _update_opponent_movement(delta: float)") and arena_text.contains("move_toward(opponent_target_position"), "La IA no recorre la arena")
	_check(arena_text.contains("sprite.flip_h = not opponent_side"), "La orientación inicial está invertida")
	_check(arena_text.contains("func _update_fighter_orientations()") and arena_text.contains("player_sprite.flip_h = player_position.x < opponent_position.x") and arena_text.contains("opponent_sprite.flip_h = opponent_position.x < player_position.x"), "Los combatientes no miran al oponente")
	for custom_name in ["Llampi", "Burbuja", "Florita", "DC", "CD", "Zeraora", "Charizard", "Ho-Oh", "Mewtwo (variante)"]:
		var custom_path := CREATURE_DB.sprite_path_for_name(custom_name)
		_check(not custom_path.is_empty() and FileAccess.file_exists(custom_path), "Falta el nuevo sprite de %s" % custom_name)
	_check(arena_text.contains("\"speed\": 145.0") and arena_text.contains("\"speed\": 108.0") and arena_text.contains("\"speed\": 86.0") and arena_text.contains("58.0 + opponent_level_value"), "Las velocidades de proyectil no reflejan el ajuste más lento")

	var runtime_scene := load(MAIN_SCENE) as PackedScene
	_check(runtime_scene != null, "No se pudo cargar la escena principal")
	if runtime_scene != null:
		var game: Node = runtime_scene.instantiate()
		root.add_child(game)
		await process_frame
		var ui := game.get_node("UiParent") as CanvasLayer
		var cover := ui.get_child(1) as TextureRect if ui.get_child_count() > 1 else null
		_check(cover != null, "No se creó la textura de portada")
		if cover != null:
			_check(cover.texture != null and cover.texture.resource_path.ends_with("portada_principal.png"), "La portada no carga el archivo adjunto")
			_check(cover.size.is_equal_approx(Vector2(320, 180)), "La portada no respeta 320×180")
			_check(cover.stretch_mode == TextureRect.STRETCH_KEEP_ASPECT_CENTERED, "La portada no conserva la proporción")
		game.call("_show_professor_code_entry")
		await process_frame
		var code_input := game.get("professor_code_input") as LineEdit
		var key_hint_found := false
		for child in ui.get_children():
			if child is Label and (child as Label).text == "Pregúntale a tu tío por las claves.":
				key_hint_found = true
				_check(code_input != null and (child as Label).position.y < code_input.position.y, "El aviso no está encima del campo")
		_check(key_hint_found, "Falta el aviso exacto encima del campo de claves")
		game.call("_show_selection")
		await process_frame
		var portrait_count := 0
		for child in ui.get_children():
			if child is TextureRect:
				portrait_count += 1
				_check((child as TextureRect).size.is_equal_approx(Vector2(88, 63)), "Un retrato no respeta su marco")
		_check(portrait_count == 3, "La selección debe mostrar exactamente tres retratos")
		for character in ["Adrián", "Ailen", "Ángel"]:
			game.call("_choose_character", character)
			var expected_id := "adrian" if character == "Adrián" else ("ailen" if character == "Ailen" else "angel")
			_check(str(game.get("active_story_id")) == expected_id, "%s no abre su historia individual" % character)
			var lines: Array = game.call("_story_lines_for_active")
			var images: Array = game.call("_story_image_paths")
			_check(not lines.is_empty(), "La historia de %s no tiene escenas" % character)
			if character != "Adrián":
				_check(images.size() == lines.size(), "El arte de %s no cubre todas las escenas" % character)
				for image_path in images:
					_check(ResourceLoader.exists(str(image_path)), "No se importa una ilustración de %s: %s" % [character, image_path])
			for line in lines:
				var story_line := str(line).to_lower()
				_check(not story_line.contains("000") and not story_line.contains("123") and not story_line.contains("111") and not story_line.contains("321") and not story_line.contains("789") and not story_line.contains("angelin cara de calcetin"), "Una historia muestra un código secreto")
				for secret_digit in ["1", "2", "3", "4"]:
					var isolated_digit_pattern := RegEx.new()
					isolated_digit_pattern.compile("(^|[^0-9])%s([^0-9]|$)" % secret_digit)
					_check(isolated_digit_pattern.search(story_line) == null, "Una historia muestra una clave legendaria")
		game.queue_free()
		await process_frame
		var music_player := root.get_node_or_null("MusicPlayer") as AudioStreamPlayer
		if is_instance_valid(music_player):
			music_player.stop()
			music_player.stream = null

	if failures.is_empty():
		print("SMOKE PASS: identidad, catálogo, sprites especiales, tres historias, recursos, progresión y controles validados.")
		quit(0)
	else:
		for failure in failures:
			push_error("SMOKE FAIL: " + failure)
		quit(1)
