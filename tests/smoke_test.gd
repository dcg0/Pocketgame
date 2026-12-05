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
	var main_text := _text(MAIN_SCRIPT)
	var arena_text := _text(ARENA_SCRIPT)
	var catalog_text := _text(CATALOG_SCRIPT)
	var music_text := _text("res://src/autoloads/music_player/music_player.gd")

	_check(FileAccess.file_exists(MAIN_SCENE), "No existe la escena principal")
	_check(project_text.contains("config/name=\"PoketGame\""), "El título del proyecto no es PoketGame")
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

	var story_text := _text("res://story/ailen-angel.txt")
	_check(main_text.contains("AILEN_ANGEL_STORY_IMAGES") and main_text.contains("AILEN_ANGEL_STORY_LINES"), "Falta el prólogo compartido de Ailen y Ángel")
	_check(main_text.contains("active_story_id = \"ailen_angel\"") and main_text.contains("func _toggle_story_narration"), "Falta seleccionar o narrar el prólogo")
	_check(story_text.contains("¡Yo seré el Maestro Pokémon!"), "Falta el guion narrativo de Ailen y Ángel")
	for filename in ["ailen_angel_1.png", "ailen_angel_2.png", "ailen_angel_3.png", "ailen_angel_4.jpg", "ailen_angel_5.png"]:
		_check(FileAccess.file_exists("res://assets/graphics/story/" + filename), "Falta ilustración: %s" % filename)
	for filename in ["ailen_angel_01.wav", "ailen_angel_02.wav", "ailen_angel_03.wav", "ailen_angel_04.wav", "ailen_angel_05.wav"]:
		_check(FileAccess.file_exists("res://assets/audio/story/" + filename), "Falta narración: %s" % filename)

	var records: Array[Dictionary] = CREATURE_DB.all()
	_check(records.size() == 122, "El catálogo debe contener 122 registros; hay %d" % records.size())
	_check(catalog_text.contains("for sprite_index in range(94)"), "Falta el grupo de 94 entradas numeradas")
	_check(catalog_text.contains("_record(\"Llampi\"") and catalog_text.contains("_record(\"Florita\"") and catalog_text.contains("_record(\"Burbuja\""), "Faltan las criaturas personalizadas de inicio")
	_check(catalog_text.contains("_record(\"Pikachu\""), "Falta Pikachu en el catálogo")

	var rival_start := main_text.find("const WORLD_RIVALS := [")
	var rival_end := main_text.find("const AILEN_ANGEL_STORY_IMAGES", rival_start)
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

	_check(main_text.contains("PIKACHU_SECRET_CODE := \"angelin cara de calcetin\""), "El código de Pikachu no coincide con el indicado por el usuario")
	_check(main_text.contains("battle_wins >= 20"), "Mew y Mewtwo deben exigir 20 victorias")
	_check(main_text.contains("Puedes volver a intentarlo"), "Un error no debe bloquear otro intento con el Profesor")
	var sites_start := main_text.find("const HIDDEN_LEGENDARY_SITES := {")
	var sites_end := main_text.find("const CHARACTER_DATA", sites_start)
	var sites_block := main_text.substr(sites_start, sites_end - sites_start) if sites_start >= 0 and sites_end > sites_start else ""
	_check(not sites_block.contains("\"Mew\"") and not sites_block.contains("\"Mewtwo\""), "Mew y Mewtwo no deben ser desbloqueables desde santuarios")

	_check(main_text.contains("button.size = Vector2(24, 31)"), "El D-pad del mapa no usa el tamaño táctil validado")
	_check(arena_text.contains("Vector2(28, 31)"), "El D-pad de la arena no usa el tamaño táctil validado")
	_check(arena_text.contains("Vector2(88, 144)") and arena_text.contains("Vector2(162, 144)") and arena_text.contains("Vector2(236, 144)"), "Los tres ataques no están en la franja inferior")
	_check(arena_text.contains("field_size := Vector2(VIEW_SIZE.x, 140.0)"), "El campo de batalla no deja controles debajo")
	_check(arena_text.contains("draw_rect(Rect2(0, 140, VIEW_SIZE.x, 40)"), "La franja inferior de controles no está reservada")

	if failures.is_empty():
		print("SMOKE PASS: %d registros, diez rivales, audio, voz, desbloqueos y controles validados." % records.size())
		quit(0)
	else:
		for failure in failures:
			push_error("SMOKE FAIL: " + failure)
		quit(1)
