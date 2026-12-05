extends SceneTree

var failures: Array[String] = []

func _initialize() -> void:
	call_deferred("_run")

func _check(condition: bool, message: String) -> void:
	if not condition:
		failures.append(message)

func _run() -> void:
	var main_scene := load("res://src/main/main.tscn") as PackedScene
	_check(main_scene != null, "No se pudo cargar la escena principal")
	if main_scene == null:
		quit(1)
		return
	var game: Node = main_scene.instantiate()
	root.add_child(game)
	await process_frame

	var stories := [
		{"character": "Adrián", "id": "adrian", "clips": 7},
		{"character": "Ailen", "id": "ailen", "clips": 5},
		{"character": "Ángel", "id": "angel", "clips": 13}
	]
	for story in stories:
		game.set("selected_character", story["character"])
		game.set("starter", "Llampi" if story["character"] == "Adrián" else ("Florita" if story["character"] == "Ailen" else "Burbuja"))
		game.set("active_story_id", story["id"])
		game.set("story_page", 0)
		game.set("story_narration_active", false)
		game.call("_toggle_story_narration")
		_check(bool(game.get("story_narration_active")), "No se activó la narración de %s" % story["character"])
		var audio_paths: Array = game.call("_story_audio_paths")
		_check(audio_paths.size() == story["clips"], "%s debe tener %d clips" % [story["character"], story["clips"]])
		for clip_index in range(mini(int(story["clips"]), audio_paths.size())):
			var path := str(audio_paths[clip_index])
			_check(ResourceLoader.exists(path), "No existe el audio de %s escena %d" % [story["character"], clip_index + 1])
			var player := game.get("story_narration_player") as AudioStreamPlayer
			_check(is_instance_valid(player) and player.stream != null, "No se cargó el clip de %s escena %d" % [story["character"], clip_index + 1])
			if is_instance_valid(player):
				_check(player.stream is AudioStreamOggVorbis, "El clip de %s escena %d no está comprimido como OGG" % [story["character"], clip_index + 1])
			game.call("_on_story_narration_finished")
			if clip_index < int(story["clips"]) - 1:
				_check(int(game.get("story_page")) == clip_index + 1, "La narración de %s no avanzó a la escena %d" % [story["character"], clip_index + 2])
		_check(not bool(game.get("story_narration_active")), "La narración de %s no terminó en su último clip" % story["character"])

	var narration_player := game.get("story_narration_player") as AudioStreamPlayer
	if is_instance_valid(narration_player):
		narration_player.stop()
		narration_player.stream = null
	game.queue_free()
	await process_frame
	var music_player := root.get_node_or_null("MusicPlayer") as AudioStreamPlayer
	if is_instance_valid(music_player):
		music_player.stop()
		music_player.stream = null
	if failures.is_empty():
		print("STORY NARRATION PASS: 25 clips OGG cargados y secuenciados en las tres historias.")
		quit(0)
	else:
		for failure in failures:
			push_error("STORY NARRATION FAIL: " + failure)
		quit(1)
