extends Node2D
class_name ArenaActionBattle

signal battle_finished(result: Dictionary)

const VIEW_SIZE := Vector2(320, 180)
const FIELD_BOTTOM := 116.0
const UI_SFX_PATH := "res://assets/audio/sfx/ui_confirmacion.mp3"
const IMPACT_SFX_PATH := "res://assets/audio/sfx/impacto_elemental.mp3"
const SPRITE_SHEET := preload("res://assets/graphics/creatures/sprites_runtime.png")
const CREATURE_DB = preload("res://src/combat/creature_catalog.gd")
const CombatRules = preload("res://src/combat/combat_rules.gd")
const TYPE_GROUPS := {"Planta": 0, "Agua": 1, "Fuego": 2, "Eléctrico": 3}
const SHOT_SPECS := [
	{"name": "CORTO", "range": 96.0, "speed": 145.0, "damage": 3, "cooldown": 0.28, "radius": 3.4, "color": Color("#ffb347")},
	{"name": "MEDIO", "range": 176.0, "speed": 108.0, "damage": 2, "cooldown": 0.42, "radius": 3.0, "color": Color("#46e0d2")},
	{"name": "LARGO", "range": 288.0, "speed": 86.0, "damage": 3, "cooldown": 0.72, "radius": 2.7, "color": Color("#c28cff")}
]

var creature: Dictionary = {}
var opponent: Dictionary = {}
var wild_encounter := true
var capture_allowed := true
var arena_texture: Texture2D
var player_sprite: Sprite2D
var opponent_sprite: Sprite2D
var player_position := Vector2(54, 96)
var opponent_position := Vector2(262, 72)
var player_hp := 1
var player_max_hp := 1
var opponent_hp := 1
var opponent_max_hp := 1
var elapsed := 0.0
var enemy_shot_timer := 0.85
var sprite_timer := 0.0
var invulnerable_timer := 0.0
var impact_flash := 0.0
var arena_shake := 0.0
var player_hit_flash := 0.0
var opponent_hit_flash := 0.0
var sparks: Array[Dictionary] = []
var cooldowns := [0.0, 0.0, 0.0]
var shots: Array[Dictionary] = []
var touch_directions := {"left": false, "right": false, "up": false, "down": false}
var opponent_target_position := Vector2(258, 72)
var opponent_move_timer := 0.0
var opponent_move_speed := 38.0
var opponent_rng := RandomNumberGenerator.new()
var opponent_level_value := 1
var opponent_phase_enabled := false
var opponent_phase_timer := 0.0
var player_fatigue_timer := 0.0
var player_shot_chain := 0
var player_shot_window := 0.0
var battle_over := false
var emitted := false
var layer: CanvasLayer
var player_bar: ColorRect
var opponent_bar: ColorRect
var combat_controls: Array[Control] = []
var direction_controls: Array[Control] = []

func setup(player_data: Dictionary, opponent_data: Dictionary, opponent_level: int, arena_path: String, is_wild: bool, may_capture: bool) -> void:
	creature = player_data
	opponent = opponent_data
	wild_encounter = is_wild
	capture_allowed = may_capture
	opponent_level_value = maxi(1, opponent_level)
	opponent_phase_enabled = wild_encounter and opponent_level_value >= 5 and opponent_rng.randf() > 0.35
	opponent_phase_timer = opponent_rng.randf_range(0.55, 1.15)
	arena_texture = load(arena_path) as Texture2D
	player_hp = int(creature.get("hp", 30))
	player_max_hp = maxi(1, int(creature.get("max_hp", 30)))
	player_hp = clampi(player_hp, 0, player_max_hp)
	opponent_max_hp = 38 + opponent_level * 4
	opponent_hp = opponent_max_hp
	player_position = Vector2(52, 93)
	opponent_position = Vector2(258, 72)
	opponent_rng.randomize()
	_choose_opponent_target()
	_build_fighters()
	_build_hud()
	set_process(true)
	queue_redraw()

func _build_fighters() -> void:
	player_sprite = Sprite2D.new()
	player_sprite.name = "PlayerCreature"
	player_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_configure_fighter_sprite(player_sprite, creature, false)
	player_sprite.position = player_position
	player_sprite.z_index = 3
	add_child(player_sprite)

	opponent_sprite = Sprite2D.new()
	opponent_sprite.name = "OpponentCreature"
	opponent_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	_configure_fighter_sprite(opponent_sprite, opponent, true)
	opponent_sprite.position = opponent_position
	opponent_sprite.z_index = 3
	add_child(opponent_sprite)

func _configure_fighter_sprite(sprite: Sprite2D, profile: Dictionary, opponent_side: bool) -> void:
	var sprite_index := int(profile.get("sprite_index", -1))
	var sprite_path := str(profile.get("sprite_path", ""))
	if sprite_path.is_empty():
		sprite_path = CREATURE_DB.sprite_path_for_name(str(profile.get("name", "")))
	if sprite_path.is_empty():
		sprite_path = CREATURE_DB.sprite_path_for_index(sprite_index)
	if not sprite_path.is_empty() and ResourceLoader.exists(sprite_path):
		var individual_texture := load(sprite_path) as Texture2D
		if individual_texture:
			sprite.texture = individual_texture
			sprite.hframes = 1
			sprite.vframes = 1
			var texture_size := individual_texture.get_size()
			var fit_scale := minf(26.0 / texture_size.x, 28.0 / texture_size.y)
			sprite.scale = Vector2.ONE * fit_scale
			sprite.flip_h = not opponent_side
			return
	sprite.texture = SPRITE_SHEET
	sprite.hframes = 12
	sprite.vframes = 8
	sprite.frame_coords = Vector2i(_sprite_group(profile, opponent_side), 0)
	sprite.scale = Vector2(0.82, 0.82)
	sprite.flip_h = not opponent_side

func _sprite_group(profile: Dictionary, opponent_side := false) -> int:
	var element := str(profile.get("type", "Normal"))
	if TYPE_GROUPS.has(element):
		return int(TYPE_GROUPS[element])
	var species := str(profile.get("name", "criatura"))
	return posmod(abs(species.hash()) + (1 if opponent_side else 0), 4)

func _build_hud() -> void:
	layer = CanvasLayer.new()
	layer.layer = 120
	add_child(layer)
	player_bar = _add_bar(Vector2(8, 5), 112, Color("#6fda77"))
	opponent_bar = _add_bar(Vector2(200, 5), 112, Color("#edc35d"))

	_build_dpad()
	var short_button := _attack_button(_attack_button_text(0), Vector2(88, 144), _projectile_color_for(creature, 0), 0)
	var medium_button := _attack_button(_attack_button_text(1), Vector2(162, 144), _projectile_color_for(creature, 1), 1)
	var long_button := _attack_button(_attack_button_text(2), Vector2(236, 144), _projectile_color_for(creature, 2), 2)
	combat_controls.append(short_button)
	combat_controls.append(medium_button)
	combat_controls.append(long_button)
	if wild_encounter:
		var escape := _small_button("Huir", Vector2(270, 117), Vector2(43, 25), Color("#604654"))
		escape.pressed.connect(_escape)
		combat_controls.append(escape)
	_update_hud()

func _choose_opponent_target() -> void:
	var candidate := opponent_position
	for _attempt in range(8):
		candidate = Vector2(opponent_rng.randf_range(56.0, 298.0), opponent_rng.randf_range(30.0, 100.0))
		if candidate.distance_to(opponent_position) >= 58.0:
			break
	opponent_target_position = candidate
	opponent_move_speed = opponent_rng.randf_range(46.0, 58.0) + opponent_level_value * 1.5
	opponent_move_timer = opponent_rng.randf_range(0.8, 1.45)

func _build_dpad() -> void:
	var up := _direction_button("▲", Vector2(29, 117), "up")
	var left := _direction_button("◀", Vector2(1, 149), "left")
	var right := _direction_button("▶", Vector2(57, 149), "right")
	var down := _direction_button("▼", Vector2(29, 149), "down")
	direction_controls.append_array([up, left, right, down])

func _direction_button(text: String, pos: Vector2, direction: String) -> Button:
	var button := _small_button(text, pos, Vector2(28, 31), Color("#344b5b"))
	button.button_down.connect(Callable(self, "_set_touch_direction").bind(direction, true))
	button.button_up.connect(Callable(self, "_set_touch_direction").bind(direction, false))
	return button

func _set_touch_direction(direction: String, pressed: bool) -> void:
	touch_directions[direction] = pressed

func _attack_button(text: String, pos: Vector2, color: Color, index: int) -> Button:
	var button := _small_button(text, pos, Vector2(72, 32), color.darkened(0.55))
	button.add_theme_color_override("font_color", Color("#ffffff"))
	button.add_theme_color_override("font_hover_color", Color.WHITE)
	button.add_theme_font_size_override("font_size", 10)
	button.pressed.connect(Callable(self, "_fire_player_shot").bind(index))
	return button

func _move_profile_for(profile: Dictionary, index: int) -> Dictionary:
	var attacks: Variant = profile.get("attacks", [])
	if attacks is Array and not attacks.is_empty():
		var candidate: Variant = attacks[posmod(index, attacks.size())]
		if candidate is Dictionary:
			return candidate
	var spec: Dictionary = SHOT_SPECS[clampi(index, 0, SHOT_SPECS.size() - 1)]
	return {"name": spec["name"], "type": profile.get("type", "Normal")}

func _projectile_color_for(profile: Dictionary, index: int) -> Color:
	var move: Dictionary = _move_profile_for(profile, index)
	var element := str(move.get("type", profile.get("type", "Normal")))
	return CombatRules.projectile_color_for_type(element, index)

func _attack_button_text(index: int) -> String:
	var spec: Dictionary = SHOT_SPECS[index]
	var move: Dictionary = _move_profile_for(creature, index)
	var move_name := str(move.get("name", spec["name"]))
	if move_name.length() > 8:
		move_name = move_name.substr(0, 7) + "…"
	return "%d %s\n%d px" % [index + 1, move_name, int(spec["range"])]

func _small_button(text: String, pos: Vector2, size: Vector2, color: Color) -> Button:
	var button := Button.new()
	button.text = text
	button.position = pos
	button.size = size
	button.focus_mode = Control.FOCUS_NONE
	button.add_theme_font_size_override("font_size", 10)
	button.add_theme_color_override("font_color", Color("#fff9eb"))
	var style := StyleBoxFlat.new()
	style.bg_color = Color(color, 0.88)
	style.border_color = Color(color.lightened(0.45), 0.92)
	style.content_margin_left = 1.0
	style.content_margin_right = 1.0
	style.content_margin_top = 0.0
	style.content_margin_bottom = 0.0
	style.set_border_width_all(1)
	style.set_corner_radius_all(3)
	button.add_theme_stylebox_override("normal", style)
	button.add_theme_stylebox_override("hover", style)
	button.add_theme_stylebox_override("pressed", style)
	button.modulate = Color(1.0, 1.0, 1.0, 0.88)
	button.pressed.connect(_play_ui_click)
	layer.add_child(button)
	button.size = size
	return button

func _play_ui_click() -> void:
	var audio_manager := get_node_or_null("/root/MusicPlayer")
	if audio_manager != null:
		audio_manager.call("play_sfx_from_path", UI_SFX_PATH, -11.0)

func _play_impact_sound() -> void:
	var audio_manager := get_node_or_null("/root/MusicPlayer")
	if audio_manager != null:
		audio_manager.call("play_sfx_from_path", IMPACT_SFX_PATH, -10.0)

func _add_label(text: String, pos: Vector2, size: Vector2, font_size: int, color: Color) -> Label:
	var label := Label.new()
	label.text = text
	label.position = pos
	label.size = size
	label.add_theme_font_size_override("font_size", maxi(font_size, 6))
	label.add_theme_color_override("font_color", color)
	label.add_theme_color_override("font_shadow_color", Color("#15202b"))
	label.add_theme_constant_override("shadow_offset_x", 1)
	label.add_theme_constant_override("shadow_offset_y", 1)
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	# Sin clip_text: en Godot 4.7, clip_text + autowrap puede hacer que una
	# etiqueta de una línea no se dibuje (verificado en main.gd/_label).
	layer.add_child(label)
	label.size = size
	return label

func _add_bar(pos: Vector2, width: float, color: Color) -> ColorRect:
	var base := ColorRect.new()
	base.position = pos
	base.size = Vector2(width, 5)
	base.color = Color("#242d3a")
	layer.add_child(base)
	var fill := ColorRect.new()
	fill.position = pos + Vector2(1, 1)
	fill.size = Vector2(width - 2, 3)
	fill.color = color
	layer.add_child(fill)
	return fill

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and not battle_over:
		match event.keycode:
			KEY_1:
				_fire_player_shot(0)
				get_viewport().set_input_as_handled()
			KEY_2:
				_fire_player_shot(1)
				get_viewport().set_input_as_handled()
			KEY_3:
				_fire_player_shot(2)
				get_viewport().set_input_as_handled()
			KEY_ESCAPE:
				if wild_encounter:
					_escape()
					get_viewport().set_input_as_handled()


func _process(delta: float) -> void:
	if battle_over:
		return
	elapsed += delta
	sprite_timer += delta
	invulnerable_timer = maxf(0.0, invulnerable_timer - delta)
	impact_flash = maxf(0.0, impact_flash - delta)
	arena_shake = maxf(0.0, arena_shake - delta)
	player_hit_flash = maxf(0.0, player_hit_flash - delta)
	opponent_hit_flash = maxf(0.0, opponent_hit_flash - delta)
	player_fatigue_timer = maxf(0.0, player_fatigue_timer - delta)
	player_shot_window = maxf(0.0, player_shot_window - delta)
	if player_shot_window <= 0.0:
		player_shot_chain = 0
	for i in range(sparks.size() - 1, -1, -1):
		sparks[i]["age"] = float(sparks[i]["age"]) + delta
		if float(sparks[i]["age"]) >= float(sparks[i]["life"]):
			sparks.remove_at(i)
	for i in range(cooldowns.size()):
		cooldowns[i] = maxf(0.0, float(cooldowns[i]) - delta)
	var keyboard := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var touch := Vector2(float(touch_directions["right"]) - float(touch_directions["left"]), float(touch_directions["down"]) - float(touch_directions["up"]))
	var movement := (keyboard + touch).limit_length(1.0)
	if movement.length() > 0.05 and player_fatigue_timer <= 0.0:
		player_position += movement * 108.0 * delta
		player_position.x = clampf(player_position.x, 18.0, 222.0)
		player_position.y = clampf(player_position.y, 26.0, 102.0)
	player_sprite.position = player_position
	if player_fatigue_timer > 0.0:
		player_sprite.modulate = Color("#aeb7c1") if int(elapsed * 10.0) % 2 == 0 else Color("#ffffff")
	else:
		player_sprite.modulate = Color("#ffffff") if player_hit_flash <= 0.0 or int(elapsed * 35.0) % 2 == 0 else Color("#ff6f6f")
	_update_opponent_movement(delta)
	if opponent_phase_enabled:
		opponent_phase_timer -= delta
		if opponent_phase_timer <= 0.0:
			opponent_sprite.visible = not opponent_sprite.visible
			opponent_phase_timer = opponent_rng.randf_range(0.3, 0.75) if opponent_sprite.visible else opponent_rng.randf_range(0.18, 0.42)
	opponent_sprite.modulate = Color("#ffffff") if opponent_hit_flash <= 0.0 or int(elapsed * 35.0) % 2 == 0 else Color("#fff1a8")
	if sprite_timer >= 0.22:
		sprite_timer = 0.0
		if player_sprite.hframes > 1:
			player_sprite.frame_coords.x = _sprite_group(creature) * 3 + posmod(player_sprite.frame_coords.x + 1, 3)
		if opponent_sprite.hframes > 1:
			opponent_sprite.frame_coords.x = _sprite_group(opponent, true) * 3 + posmod(opponent_sprite.frame_coords.x + 1, 3)
	enemy_shot_timer -= delta
	if enemy_shot_timer <= 0.0:
		_fire_enemy_shot()
		enemy_shot_timer = 1.2 if wild_encounter else 1.05
	_update_shots(delta)
	_update_hud()
	queue_redraw()

func _update_opponent_movement(delta: float) -> void:
	opponent_move_timer -= delta
	if opponent_move_timer <= 0.0 or opponent_position.distance_to(opponent_target_position) <= 3.0:
		_choose_opponent_target()
	opponent_position = opponent_position.move_toward(opponent_target_position, opponent_move_speed * delta)
	opponent_position.x = clampf(opponent_position.x, 56.0, 298.0)
	opponent_position.y = clampf(opponent_position.y, 26.0, 102.0)
	opponent_sprite.position = opponent_position
	_update_fighter_orientations()

func _update_fighter_orientations() -> void:
	if not is_instance_valid(player_sprite) or not is_instance_valid(opponent_sprite):
		return
	if is_equal_approx(player_position.x, opponent_position.x):
		return
	player_sprite.flip_h = player_position.x < opponent_position.x
	opponent_sprite.flip_h = opponent_position.x < player_position.x


func _fire_player_shot(index: int) -> void:
	if battle_over or player_fatigue_timer > 0.0 or index < 0 or index >= SHOT_SPECS.size() or float(cooldowns[index]) > 0.0:
		return
	var spec: Dictionary = SHOT_SPECS[index]
	var move: Dictionary = _move_profile_for(creature, index)
	var move_name := str(move.get("name", spec["name"]))
	var projectile_color := _projectile_color_for(creature, index)
	var direction := player_position.direction_to(opponent_position)
	if direction.length() < 0.01:
		direction = Vector2.RIGHT
	shots.append({
		"side": "player", "position": player_position + direction * 14.0, "direction": direction,
		"travel": 0.0, "range": spec["range"], "speed": spec["speed"], "damage": spec["damage"],
		"radius": spec["radius"], "color": projectile_color, "trail": projectile_color.lightened(0.18),
		"move_name": move_name
	})
	cooldowns[index] = float(spec["cooldown"])
	player_shot_chain += 1
	player_shot_window = 2.4
	if player_shot_chain >= 6:
		player_fatigue_timer = 3.0
		player_shot_chain = 0
		player_shot_window = 0.0
	queue_redraw()

func _fire_enemy_shot() -> void:
	if battle_over:
		return
	var direction := opponent_position.direction_to(player_position)
	if direction.length() < 0.01:
		direction = Vector2.LEFT
	var enemy_move_index := posmod(int(floor(elapsed)), 3)
	var enemy_move: Dictionary = _move_profile_for(opponent, enemy_move_index)
	var enemy_color := _projectile_color_for(opponent, enemy_move_index)
	shots.append({
			"side": "enemy", "position": opponent_position + direction * 14.0, "direction": direction,
			"travel": 0.0, "range": 260.0, "speed": 58.0 + opponent_level_value * 1.5, "damage": 2,
		"radius": 3.0, "color": enemy_color, "trail": enemy_color.lightened(0.18),
		"move_name": str(enemy_move.get("name", "Ataque rival"))
	})


func _update_shots(delta: float) -> void:
	for i in range(shots.size()):
		var shot: Dictionary = shots[i]
		shot["previous_position"] = shot["position"]
		var step_distance: float = float(shot["speed"]) * delta
		shot["position"] = shot["position"] + shot["direction"] * step_distance
		shot["travel"] = float(shot["travel"]) + step_distance

	var cancelled: Dictionary = {}
	for i in range(shots.size()):
		if cancelled.has(i):
			continue
		var first: Dictionary = shots[i]
		for j in range(i + 1, shots.size()):
			if cancelled.has(j):
				continue
			var second: Dictionary = shots[j]
			if first["side"] == second["side"]:
				continue
			if _shots_collide(first, second):
				cancelled[i] = true
				cancelled[j] = true
				break

	for i in range(shots.size() - 1, -1, -1):
		if cancelled.has(i):
			shots.remove_at(i)
			continue
		var shot: Dictionary = shots[i]
		if shot["side"] == "player" and opponent_sprite.visible and shot["position"].distance_to(opponent_position) <= 13.0:
			opponent_hp = maxi(0, opponent_hp - int(shot["damage"]))
			_spawn_impact(opponent_position, shot["color"], false)
			opponent_hit_flash = 0.18
			_play_impact_sound()
			shots.remove_at(i)
			if opponent_hp <= 0:
				shots.clear()
				_on_opponent_defeated()
				return
		elif shot["side"] == "enemy" and shot["position"].distance_to(player_position) <= 13.0 and invulnerable_timer <= 0.0:
			player_hp = maxi(0, player_hp - int(shot["damage"]))
			_spawn_impact(player_position, shot["color"], true)
			player_hit_flash = 0.2
			_play_impact_sound()
			creature["hp"] = player_hp
			invulnerable_timer = 0.58
			shots.remove_at(i)
			if player_hp <= 0:
				creature["hp"] = 0
				_emit_result("defeat")
				return
		elif float(shot["travel"]) >= float(shot["range"]):
			shots.remove_at(i)
	_update_hud()


func _shots_collide(first: Dictionary, second: Dictionary) -> bool:
	var first_start: Vector2 = first.get("previous_position", first["position"])
	var second_start: Vector2 = second.get("previous_position", second["position"])
	var first_end: Vector2 = first["position"]
	var second_end: Vector2 = second["position"]
	var relative_start := first_start - second_start
	var relative_motion := (first_end - first_start) - (second_end - second_start)
	var motion_length_squared := relative_motion.length_squared()
	var closest_time := 0.0
	if motion_length_squared > 0.0:
		closest_time = clampf(-relative_start.dot(relative_motion) / motion_length_squared, 0.0, 1.0)
	var closest_separation := (relative_start + relative_motion * closest_time).length()
	var contact_distance := float(first["radius"]) + float(second["radius"])
	return closest_separation <= contact_distance


func _spawn_impact(center: Vector2, color: Color, on_player: bool) -> void:
	impact_flash = 0.12
	arena_shake = 0.16
	var spark_count := 9 if on_player else 13
	for i in range(spark_count):
		var angle := TAU * float(i) / float(spark_count)
		sparks.append({"position": center, "direction": Vector2.RIGHT.rotated(angle), "age": 0.0, "life": 0.28 + float(i % 3) * 0.04, "color": color})

func _on_opponent_defeated() -> void:
	battle_over = true
	set_process(false)
	for control in combat_controls + direction_controls:
		control.hide()
	if wild_encounter:
		_show_capture_options()
	else:
		var title := _add_label("¡VICTORIA!", Vector2(99, 119), Vector2(135, 17), 12, Color("#ffe29a"))
		title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		var done := _small_button("Continuar", Vector2(118, 149), Vector2(88, 31), Color("#526447"))
		done.pressed.connect(func(): _emit_result("win"))

func _show_capture_options() -> void:
	# Pixel Core remaster: al mostrar las opciones de captura se ocultan
	# ataques, huida y cruceta. Antes solo lo hacía _on_opponent_defeated(),
	# así que una llamada directa dejaba los botones de ataque visibles
	# debajo de "Pokébola"/"Dejar ir" (solape en captura 18).
	for control in combat_controls + direction_controls:
		control.hide()
	var title := _add_label("¡Criatura derrotada!", Vector2(82, 118), Vector2(154, 16), 9, Color("#ffe29a"))
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	var capture := _small_button("Pokébola", Vector2(105, 149), Vector2(91, 31), Color("#526447"))
	capture.disabled = not capture_allowed
	capture.tooltip_text = "Necesitas una Pokébola y espacio en el equipo." if not capture_allowed else "Usar una Pokébola, añadirla al equipo y registrarla en la Pokédex."
	capture.pressed.connect(func(): _emit_result("capture"))
	var release := _small_button("Dejar ir", Vector2(203, 149), Vector2(82, 31), Color("#4a5261"))
	release.pressed.connect(func(): _emit_result("win"))
	if not capture_allowed:
		var note := _add_label("Equipo lleno o sin Pokébolas", Vector2(78, 133), Vector2(230, 14), 6, Color("#f3d7d2"))
		note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER

func _escape() -> void:
	if not battle_over and wild_encounter:
		_emit_result("escape")

func _emit_result(action: String) -> void:
	if emitted:
		return
	emitted = true
	battle_finished.emit({"action": action, "player_hp": player_hp, "opponent_hp": opponent_hp})

func _update_hud() -> void:
	if not is_instance_valid(player_bar) or not is_instance_valid(opponent_bar):
		return
	player_bar.size.x = 110.0 * clampf(float(player_hp) / float(player_max_hp), 0.0, 1.0)
	opponent_bar.size.x = 110.0 * clampf(float(opponent_hp) / float(opponent_max_hp), 0.0, 1.0)


func _draw() -> void:
	var shake := Vector2.ZERO
	if arena_shake > 0.0:
		shake = Vector2(sin(elapsed * 90.0), cos(elapsed * 77.0)) * arena_shake * 5.0
	draw_set_transform(shake, 0.0, Vector2.ONE)
	draw_rect(Rect2(Vector2.ZERO, VIEW_SIZE), Color("#192a35"), true)
	if arena_texture:
		var texture_size := arena_texture.get_size()
		var field_size := Vector2(VIEW_SIZE.x, FIELD_BOTTOM)
		var scale_factor := maxf(field_size.x / texture_size.x, field_size.y / texture_size.y)
		var draw_size := texture_size * scale_factor
		var draw_origin := (field_size - draw_size) * 0.5
		draw_texture_rect(arena_texture, Rect2(draw_origin, draw_size), false, Color(1, 1, 1, 0.58))
	draw_rect(Rect2(Vector2.ZERO, Vector2(VIEW_SIZE.x, FIELD_BOTTOM)), Color("#152333", 0.3), true)
	_draw_flat_ellipse(Vector2(player_position.x, player_position.y + 14), Vector2(16, 4), Color(0, 0, 0, 0.35))
	_draw_flat_ellipse(Vector2(opponent_position.x, opponent_position.y + 15), Vector2(18, 5), Color(0, 0, 0, 0.38))
	for shot in shots:
		var pos: Vector2 = shot["position"]
		var color: Color = shot["color"]
		var direction: Vector2 = shot["direction"]
		var radius: float = float(shot["radius"])
		draw_line(pos - direction * 7.0, pos, Color(color, 0.48), radius * 1.2, true)
		draw_circle(pos, radius, color)
		if shot["side"] == "player":
			draw_circle(pos, radius * 0.42, Color.WHITE)
	for spark in sparks:
		var progress: float = clampf(float(spark["age"]) / float(spark["life"]), 0.0, 1.0)
		var spark_pos: Vector2 = spark["position"] + spark["direction"] * (progress * 18.0)
		var spark_color: Color = spark["color"]
		draw_line(spark_pos, spark_pos - spark["direction"] * (7.0 * (1.0 - progress)), Color(spark_color, 1.0 - progress), 1.5, true)
	if impact_flash > 0.0:
		draw_rect(Rect2(Vector2.ZERO, Vector2(VIEW_SIZE.x, FIELD_BOTTOM)), Color(1.0, 0.92, 0.62, impact_flash * 1.8), true)
	if invulnerable_timer > 0.0:
		draw_circle(player_position, 12.0, Color(0.45, 0.85, 1.0, 0.18))
	if player_fatigue_timer > 0.0:
		var fatigue_progress := clampf(player_fatigue_timer / 3.0, 0.0, 1.0)
		draw_arc(player_position, 15.0, -PI * 0.5, -PI * 0.5 + TAU * fatigue_progress, 16, Color("#f2c94c"), 2.0, true)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)
	draw_rect(Rect2(0, FIELD_BOTTOM, VIEW_SIZE.x, VIEW_SIZE.y - FIELD_BOTTOM), Color("#101b2b", 0.98), true)
	draw_line(Vector2(0, FIELD_BOTTOM), Vector2(VIEW_SIZE.x, FIELD_BOTTOM), Color("#8196a8", 0.82), 1.0, true)


func _draw_flat_ellipse(center: Vector2, radii: Vector2, color: Color) -> void:
	var points := PackedVector2Array()
	for i in range(17):
		var angle := TAU * float(i) / 16.0
		points.append(center + Vector2(cos(angle) * radii.x, sin(angle) * radii.y))
	draw_colored_polygon(points, color)
