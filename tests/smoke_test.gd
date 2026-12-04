extends SceneTree

const PROJECT_PATH := "res://project.godot"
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
	var project_text := _text(PROJECT_PATH)
	var main_text := _text(MAIN_SCRIPT)
	var arena_text := _text(ARENA_SCRIPT)
	var catalog_text := _text(CATALOG_SCRIPT)

	_check(ResourceLoader.exists(MAIN_SCENE), "No carga la escena principal")
	_check(project_text.contains("res://src/main/main.tscn"), "La escena principal no está configurada")
	_check(project_text.contains("MusicPlayer"), "Falta el autoload MusicPlayer")
	_check(project_text.contains("ScenesManager"), "Falta el autoload ScenesManager")
	_check(project_text.contains("Observer"), "Falta el autoload Observer")

	for audio_name in ["title_theme.wav", "world_theme.wav", "battle_theme.wav"]:
		_check(FileAccess.file_exists("res://assets/audio/bgm/" + audio_name), "Falta audio: %s" % audio_name)
	for arena_name in ["arena1.png", "arena2.png", "arena3.jpg", "arena4.jpg", "arena5.jpg", "arena6.jpg"]:
		_check(FileAccess.file_exists("res://assets/graphics/arenas/" + arena_name), "Falta arena: %s" % arena_name)
	for preview_name in ["preview-mundo-remaster.png", "preview-batalla-remaster.png"]:
		_check(FileAccess.file_exists("res://previews/" + preview_name), "Falta preview: %s" % preview_name)

	var ailen_angel_story_text := _text("res://story/ailen-angel.txt")
	_check(main_text.contains("AILEN_ANGEL_STORY_IMAGES") and main_text.contains("AILEN_ANGEL_STORY_LINES"), "Falta integrar el prólogo de Ailen y Ángel al visor narrativo")
	_check(main_text.contains("active_story_id = \"ailen_angel\""), "Ailen y Ángel no usan su prólogo al seleccionarlos")
	_check(ailen_angel_story_text.contains("¡Yo seré el Maestro Pokémon!"), "Falta el guion completo de Ailen y Ángel")
	_check(main_text.contains("\"Ángel\": {\"starter\": \"Burbuja\", \"type\": \"Agua\""), "Ángel debe comenzar con Burbuja")
	_check(main_text.contains("\"Ailen\": {\"starter\": \"Florita\", \"type\": \"Planta\""), "Ailen debe comenzar con Florita")
	_check(main_text.contains("func _toggle_story_narration") and main_text.contains("func _on_story_narration_finished"), "Falta el control de narración secuencial")
	_check(main_text.contains("\"Narrar\""), "Falta el botón para narrar el prólogo")
	for story_image_name in ["ailen_angel_1.png", "ailen_angel_2.png", "ailen_angel_3.png", "ailen_angel_4.jpg", "ailen_angel_5.png"]:
		_check(FileAccess.file_exists("res://assets/graphics/story/" + story_image_name), "Falta ilustración de Ailen y Ángel: %s" % story_image_name)
	for story_audio_name in ["ailen_angel_01.wav", "ailen_angel_02.wav", "ailen_angel_03.wav", "ailen_angel_04.wav", "ailen_angel_05.wav"]:
		_check(FileAccess.file_exists("res://assets/audio/story/" + story_audio_name), "Falta narración de Ailen y Ángel: %s" % story_audio_name)

	var records: Array[Dictionary] = CREATURE_DB.all()
	_check(records.size() >= 100, "El catálogo tiene menos de 100 registros: %d" % records.size())
	_check(catalog_text.contains("_record(\"Pikachu\""), "Falta Pikachu en el catálogo")
	_check(catalog_text.contains("_record(\"Zapdos\"") and catalog_text.contains("_record(\"Celebi\"") and catalog_text.contains("_record(\"Moltres\""), "Faltan legendarios en el catálogo")

	_check(main_text.contains("PIKACHU_SECRET_CODE := \"123\""), "El código secreto de Pikachu no es 123")
	_check(not main_text.contains("angelin cara de calcetin"), "Quedó el código antiguo de Pikachu")
	for legendary_name in ["Zapdos", "Celebi", "Moltres", "Mew", "Dragonite", "Mewtwo"]:
		_check(main_text.contains("\"name\": \"%s\"" % legendary_name), "Falta santuario legendario: %s" % legendary_name)
	_check(main_text.contains("var defeated_legendaries: Array[String]"), "Falta el registro individual de legendarios")
	_check(main_text.contains("var postgame_unlocked := false") and main_text.contains("var legendary_defeated := false"), "Faltan estados de postgame")
	_check(main_text.contains("const SAVE_VERSION := 2"), "Falta la versión de guardado")
	_check(main_text.contains("func _normalize_defeated_legendaries"), "Falta la migración segura de legendarios")

	_check(arena_text.contains("draw_rect(Rect2(0, 140, VIEW_SIZE.x, 40)"), "La arena no reserva la franja inferior")
	_check(arena_text.contains("Vector2(88, 144)") and arena_text.contains("Vector2(162, 144)") and arena_text.contains("Vector2(236, 144)"), "Los ataques no están en la franja inferior")
	_check(arena_text.contains("Vector2(32, 141)") and arena_text.contains("Vector2(32, 160)"), "El D-pad no está en la franja inferior")
	_check(arena_text.contains("field_size := Vector2(VIEW_SIZE.x, 140.0)"), "El campo de batalla no ocupa el área superior completa")

	if failures.is_empty():
		print("SMOKE PASS: %d registros, recursos, flujo postgame y arena validados." % records.size())
		quit(0)
	else:
		for failure in failures:
			push_error("SMOKE FAIL: " + failure)
		quit(1)
