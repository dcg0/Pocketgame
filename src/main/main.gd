extends Node
class_name Main

## Primera vertical del modo historia de Profesor DC.
## La arena se abre desde los encuentros del mundo y devuelve al jugador a la exploración.

@onready var world_parent: Node2D = $WorldParent
@onready var ui_parent: CanvasLayer = $UiParent

const VIEW_SIZE := Vector2(320, 180)
const WORLD_RECT := Rect2(8, 24, 304, 148)
const PLAYER_SPEED := 72.0
const TOTAL_MAIN_MISSIONS := 40
const CREATURE_DB = preload("res://src/combat/creature_catalog.gd")

var selected_character := ""
var starter := ""
var current_zone := "Pueblo Raíz"
var mission_index := 0
var completed_missions: Array[String] = []
var captured_count := 0
var pokedex_seen := 0
var inventory := {"Pociones": 3, "Pokébolas": 5, "Monedas": 0}
var phase := "selection"
var player: Sprite2D
var player_position := Vector2(150, 100)
var message_label: Label
var mission_label: Label
var zone_label: Label
var encounter_cooldown := 0.0
var encounter_counter := 0
var selected_creature := ""
var selected_profile: Dictionary = {}
var creature_records: Array[Dictionary] = []
var enemy_records: Array[Dictionary] = []
var combat_fx: Node2D
var zone_index := 0
var unlocked_zones := 1
var encounter_kind := "wild"
var current_rival := ""
var rival_requirements := {"Ángel": 2, "Alien": 4, "Adrián": 6}
var zone_requirements := [0, 2, 4, 5, 6, 7, 8, 9, 10, 12]
var zone_arena_images := ["arena1.png", "arena2.png", "arena3.jpg", "arena4.jpg", "arena5.jpg", "arena6.jpg"]

var character_data := {
	"Adrián": {"starter": "Llampi", "type": "Fuego", "bonus": "Una Poción extra", "color": Color("e85d4a")},
	"Ángel": {"starter": "Florita", "type": "Planta", "bonus": "Más experiencia al descubrir zonas", "color": Color("f2c94c")},
	"Alien": {"starter": "Burbuja", "type": "Agua", "bonus": "Recupera vida al explorar", "color": Color("4aa3df")}
}

var zones := [
	"Pueblo Raíz", "Ruta 1", "Bosque Verde", "Claro del Bosque", "Arroyo Claro",
	"Puente Viejo", "Ruinas Grises", "Ladera Roca", "Cueva Roca", "Cima del Cielo"
]

var main_missions := [
	"La elección del personaje", "La criatura inicial", "La Pokédex del Profesor DC", "La primera captura", "Preparación para salir",
	"Primeras huellas", "Dos criaturas para el reto", "El objeto perdido", "Investigar la ruta", "El reto de Ángel",
	"El sendero perdido", "La criatura herida", "Tres objetos del bosque", "Sombras entre árboles", "El reto de Alien",
	"El acertijo del claro", "La criatura rara", "El sendero secreto", "Proteger el claro", "El agua contaminada",
	"Huellas junto al río", "Rescate en el arroyo", "El guardián del agua", "Reparar el puente", "Cajas de la tienda",
	"El mapa de Adrián", "La entrada a las ruinas", "Fragmentos antiguos", "Mensajes escondidos", "El guardián gris",
	"Subir la ladera", "La mochila perdida", "Criaturas de roca", "Explorar la cueva", "El mapa completo",
	"El reto de Adrián", "Las piedras legendarias", "El Equipo Sombra", "La batalla final", "Campeón de Profesor DC"
]

# Catálogo preparado para recibir todos los sprites de la hoja adjunta.
# Los identificadores estables permiten asignar luego nombre, ataques y sprite individual.
var creature_catalog := [
	"Florita", "Llampi", "Burbuja", "Criatura 04", "Criatura 05", "Criatura 06", "Criatura 07", "Criatura 08", "Criatura 09", "Criatura 10",
	"Criatura 11", "Criatura 12", "Criatura 13", "Criatura 14", "Criatura 15", "Criatura 16", "Criatura 17", "Criatura 18", "Criatura 19", "Criatura 20",
	"Criatura 21", "Criatura 22", "Criatura 23", "Criatura 24", "Criatura 25", "Criatura 26", "Criatura 27", "Criatura 28", "Criatura 29", "Criatura 30",
	"Criatura 31", "Criatura 32", "Criatura 33", "Criatura 34", "Criatura 35", "Criatura 36", "Criatura 37", "Criatura 38", "Criatura 39", "Criatura 40",
	"Criatura 41", "Criatura 42", "Criatura 43", "Criatura 44", "Criatura 45", "Criatura 46", "Criatura 47", "Criatura 48", "Criatura 49", "Criatura 50",
	"Criatura 51", "Criatura 52", "Criatura 53", "Criatura 54", "Criatura 55", "Criatura 56", "Criatura 57", "Criatura 58", "Criatura 59", "Criatura 60",
	"Criatura 61", "Criatura 62", "Criatura 63", "Criatura 64", "Criatura 65", "Criatura 66", "Criatura 67", "Criatura 68", "Criatura 69", "Criatura 70",
	"Criatura 71", "Criatura 72", "Criatura 73", "Criatura 74", "Criatura 75", "Criatura 76", "Criatura 77", "Criatura 78", "Criatura 79", "Criatura 80"
]

func _ready() -> void:
	creature_records = CREATURE_DB.all()
	enemy_records = CREATURE_DB.enemies()
	_show_selection()

func _process(delta: float) -> void:
	if phase != "world":
		return
	encounter_cooldown = maxf(0.0, encounter_cooldown - delta)
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if direction.length() > 0.0:
		player_position += direction.normalized() * PLAYER_SPEED * delta
		player_position.x = clampf(player_position.x, WORLD_RECT.position.x + 8.0, WORLD_RECT.end.x - 8.0)
		player_position.y = clampf(player_position.y, WORLD_RECT.position.y + 8.0, WORLD_RECT.end.y - 8.0)
		player.position = player_position
		if _in_grass() and encounter_cooldown <= 0.0:
			encounter_counter += 1
			encounter_cooldown = 2.4
			if encounter_counter >= 3:
				encounter_counter = 0
				_start_encounter()
		if player_position.x >= WORLD_RECT.end.x - 8.0:
			_try_next_zone()
	_update_world_hud()

func _clear_ui() -> void:
	for child in ui_parent.get_children():
		child.queue_free()

func _label(text: String, pos: Vector2, size: Vector2, font_size := 8) -> Label:
	var label := Label.new()
	label.text = text
	label.position = pos
	label.size = size
	label.add_theme_font_size_override("font_size", font_size)
	ui_parent.add_child(label)
	return label

func _button(text: String, pos: Vector2, size: Vector2, callback: Callable) -> Button:
	var button := Button.new()
	button.text = text
	button.position = pos
	button.size = size
	button.add_theme_font_size_override("font_size", 8)
	button.pressed.connect(callback)
	ui_parent.add_child(button)
	return button

func _portrait(path: String, pos: Vector2, size: Vector2) -> void:
	var portrait := TextureRect.new()
	portrait.texture = load(path)
	portrait.position = pos
	portrait.size = size
	portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	portrait.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui_parent.add_child(portrait)

func _show_selection() -> void:
	phase = "selection"
	_clear_ui()
	var bg := ColorRect.new()
	bg.color = Color("101827")
	bg.position = Vector2.ZERO
	bg.size = VIEW_SIZE
	ui_parent.add_child(bg)
	_label("PROFESOR DC", Vector2(0, 5), Vector2(320, 18), 16).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_label("ELIGE A TU PROTAGONISTA", Vector2(0, 25), Vector2(320, 12), 8).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_portrait("res://assets/graphics/characters/adrian_portrait.png", Vector2(18, 39), Vector2(88, 58))
	_portrait("res://assets/graphics/characters/angel_portrait.png", Vector2(116, 39), Vector2(88, 58))
	_portrait("res://assets/graphics/characters/alien_portrait.png", Vector2(214, 39), Vector2(88, 58))
	_button("ADRIÁN · LLAMPI", Vector2(18, 98), Vector2(88, 22), func(): _choose_character("Adrián"))
	_button("ÁNGEL · FLORITA", Vector2(116, 98), Vector2(88, 22), func(): _choose_character("Ángel"))
	_button("ALIEN · BURBUJA", Vector2(214, 98), Vector2(88, 22), func(): _choose_character("Alien"))
	_label("Fuego · estrategia", Vector2(18, 122), Vector2(88, 10), 6).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_label("Planta · exploración", Vector2(116, 122), Vector2(88, 10), 6).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_label("Agua · apoyo", Vector2(214, 122), Vector2(88, 10), 6).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_label("Selecciona una historia y entra al mundo de Profesor DC.", Vector2(10, 140), Vector2(300, 12), 7).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_label("Flechas / WASD: explorar   E: hablar   Enter: continuar", Vector2(8, 158), Vector2(304, 12), 7).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER

func _choose_character(character: String) -> void:
	selected_character = character
	starter = character_data[character]["starter"]
	if character == "Adrián":
		inventory["Pociones"] = 4
	_show_intro()

func _show_intro() -> void:
	phase = "intro"
	_clear_ui()
	var bg := ColorRect.new()
	bg.color = Color("172235")
	bg.size = VIEW_SIZE
	ui_parent.add_child(bg)
	_label("PUEBLO RAÍZ", Vector2(0, 12), Vector2(320, 18), 14).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_label("Profesor DC", Vector2(22, 44), Vector2(276, 16), 10)
	_label("Bienvenido, %s. Tu compañera será %s, de tipo %s.\n\n%s\n\nLa Pokédex está vacía. Explora la hierba,\nencuentra criaturas y vuelve para cumplir misiones." % [selected_character, starter, character_data[selected_character]["type"], character_data[selected_character]["bonus"]], Vector2(22, 62), Vector2(276, 64), 8)
	_button("Entrar al mundo", Vector2(105, 140), Vector2(110, 22), _start_world)

func _start_world() -> void:
	phase = "world"
	_clear_ui()
	_build_world()
	_complete_mission(0)
	_complete_mission(1)
	message_label = _label("Habla con el Profesor DC y visita el Centro de Criaturas.", Vector2(8, 148), Vector2(304, 24), 7)
	mission_label = _label("", Vector2(8, 2), Vector2(224, 19), 8)
	zone_label = _label("", Vector2(224, 2), Vector2(88, 19), 8)
	zone_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_update_world_hud()

func _build_world() -> void:
	for child in world_parent.get_children():
		child.queue_free()
	var background := ColorRect.new()
	background.color = Color("6da85b")
	background.position = Vector2.ZERO
	background.size = VIEW_SIZE
	world_parent.add_child(background)
	var road := ColorRect.new()
	road.color = Color("c8a66a")
	road.position = Vector2(8, 88)
	road.size = Vector2(304, 24)
	world_parent.add_child(road)
	var house := ColorRect.new()
	house.color = Color("b94e4e")
	house.position = Vector2(216, 40)
	house.size = Vector2(52, 36)
	world_parent.add_child(house)
	var roof := ColorRect.new()
	roof.color = Color("7d293d")
	roof.position = Vector2(208, 32)
	roof.size = Vector2(68, 10)
	world_parent.add_child(roof)
	_add_grass(Vector2(35, 42), Vector2(54, 32))
	_add_grass(Vector2(96, 126), Vector2(64, 24))
	_add_grass(Vector2(272, 118), Vector2(28, 28))
	_add_npc("Profesor DC", Vector2(242, 82), Color("f1d38a"))
	_add_npc("Centro", Vector2(58, 102), Color("e86b74"))
	_add_npc("Ángel", Vector2(154, 80), character_data["Ángel"]["color"])
	_add_npc("Alien", Vector2(176, 124), character_data["Alien"]["color"])
	_add_npc("Adrián", Vector2(276, 96), character_data["Adrián"]["color"])
	player = Sprite2D.new()
	player.texture = load("res://assets/graphics/entities/player/Player Base.png")
	player.hframes = 8
	player.vframes = 4
	player.frame = 0
	player.position = player_position
	player.scale = Vector2(1.2, 1.2)
	world_parent.add_child(player)

func _add_grass(pos: Vector2, size: Vector2) -> void:
	var grass := ColorRect.new()
	grass.name = "HierbaAlta"
	grass.color = Color("3f854d")
	grass.position = pos
	grass.size = size
	world_parent.add_child(grass)

func _add_npc(name: String, pos: Vector2, color: Color) -> void:
	var npc := ColorRect.new()
	npc.name = name
	npc.color = color
	npc.position = pos
	npc.size = Vector2(10, 14)
	world_parent.add_child(npc)
	var tag := Label.new()
	tag.text = name
	tag.position = pos + Vector2(-10, -12)
	tag.size = Vector2(42, 10)
	tag.add_theme_font_size_override("font_size", 6)
	ui_parent.add_child(tag)

func _in_grass() -> bool:
	return (Rect2(35, 42, 54, 32).has_point(player_position)
		or Rect2(96, 126, 64, 24).has_point(player_position)
		or Rect2(272, 118, 28, 28).has_point(player_position))

func _update_world_hud() -> void:
	if phase != "world":
		return
	if mission_label:
		var mission_text := "Misión %d/%d: %s" % [min(mission_index + 1, TOTAL_MAIN_MISSIONS), TOTAL_MAIN_MISSIONS, main_missions[mission_index]]
		mission_label.text = mission_text
	if zone_label:
		zone_label.text = current_zone

func _try_next_zone() -> void:
	if zone_index >= zones.size() - 1:
		message_label.text = "Has llegado a la Cima del Cielo. Completa las misiones finales."
		return
	var needed: int = zone_requirements[zone_index + 1]
	if captured_count < needed:
		message_label.text = "El camino está bloqueado. Necesitas %d criaturas capturadas." % needed
		player_position.x = WORLD_RECT.end.x - 18.0
		return
	zone_index += 1
	current_zone = zones[zone_index]
	player_position = Vector2(22, 98)
	player.position = player_position
	if unlocked_zones < zone_index + 1:
		unlocked_zones = zone_index + 1
	_complete_mission(min(4 + zone_index, main_missions.size() - 1))
	message_label.text = "Llegaste a %s. Busca hierba, objetos y personajes." % current_zone
	_build_world()

func _complete_mission(index: int) -> void:
	if index < 0 or index >= main_missions.size() or completed_missions.has(main_missions[index]):
		return
	completed_missions.append(main_missions[index])
	mission_index = clampi(index + 1, 0, main_missions.size() - 1)

func _start_encounter() -> void:
	phase = "battle"
	encounter_kind = "wild"
	selected_profile = creature_records[(pokedex_seen + captured_count + encounter_counter) % creature_records.size()]
	selected_creature = selected_profile["name"]
	pokedex_seen += 1
	_spawn_combat_fx(selected_profile["type"], character_data[selected_character]["type"])
	_clear_ui()
	var bg := ColorRect.new()
	bg.color = Color("18233a")
	bg.size = VIEW_SIZE
	ui_parent.add_child(bg)
	var arena := TextureRect.new()
	var arena_path: String = "res://assets/graphics/arenas/" + zone_arena_images[zone_index % zone_arena_images.size()]
	arena.texture = load(arena_path)
	arena.position = Vector2(0, 20)
	arena.size = Vector2(320, 120)
	arena.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	arena.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	arena.modulate = Color(1, 1, 1, 0.48)
	ui_parent.add_child(arena)
	_label("¡ENCUENTRO SALVAJE!", Vector2(0, 12), Vector2(320, 18), 13).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_label("Una criatura apareció en la hierba alta:\n\n%s · %s\nAtaques: %s / %s\n\nEl resultado volverá a cambiar tu progreso." % [selected_creature, selected_profile["type"], selected_profile["attacks"][0]["name"], selected_profile["attacks"][1]["name"]], Vector2(28, 42), Vector2(264, 58), 8).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_button("Atacar", Vector2(28, 122), Vector2(78, 23), func(): _battle_result(false))
	_button("Pokébola", Vector2(121, 122), Vector2(78, 23), func(): _battle_result(true))
	_button("Huir", Vector2(214, 122), Vector2(78, 23), func(): _return_to_world("Escapaste. La criatura puede volver a aparecer."))

func _battle_result(capture: bool) -> void:
	if encounter_kind == "rival":
		inventory["Monedas"] += 50 + zone_index * 20
		var rival_name := current_rival
		_complete_mission(9 if rival_name == "Ángel" else 14 if rival_name == "Alien" else 35)
		if rival_name == "Ángel":
			unlocked_zones = max(unlocked_zones, 2)
		elif rival_name == "Alien":
			unlocked_zones = max(unlocked_zones, 3)
		else:
			unlocked_zones = zones.size()
		_return_to_world("Venciste a %s. Una nueva ruta quedó disponible." % rival_name)
		return
	if capture and inventory["Pokébolas"] > 0:
		inventory["Pokébolas"] -= 1
		captured_count += 1
		inventory["Monedas"] += 10
		_complete_mission(3)
		_return_to_world("¡Capturaste a %s! Regresas al mundo." % selected_creature)
	elif not capture:
		inventory["Monedas"] += 5
		_complete_mission(3)
		_return_to_world("Ganaste el combate contra %s y obtuviste experiencia." % selected_creature)
	else:
		_return_to_world("No tienes Pokébolas. Debes visitar la tienda.")

func _return_to_world(text: String) -> void:
	phase = "world"
	_clear_ui()
	_build_world()
	mission_label = _label("", Vector2(8, 2), Vector2(224, 19), 8)
	zone_label = _label("", Vector2(224, 2), Vector2(88, 19), 8)
	zone_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	message_label = _label(text, Vector2(8, 148), Vector2(304, 24), 7)
	_update_world_hud()

func _spawn_combat_fx(attacker_type: String, defender_type: String) -> void:
	if combat_fx and is_instance_valid(combat_fx):
		combat_fx.queue_free()
	combat_fx = Node2D.new()
	combat_fx.set_script(load("res://src/combat/combat_fx.gd"))
	world_parent.add_child(combat_fx)
	combat_fx.configure(attacker_type, defender_type)

func _start_rival_battle(rival_name: String) -> void:
	phase = "battle"
	encounter_kind = "rival"
	current_rival = rival_name
	var enemy: Dictionary = enemy_records[zone_index % enemy_records.size()]
	_spawn_combat_fx(enemy["type"], character_data[selected_character]["type"])
	_clear_ui()
	var bg := ColorRect.new()
	bg.color = Color("291c32")
	bg.size = VIEW_SIZE
	ui_parent.add_child(bg)
	var arena := TextureRect.new()
	arena.texture = load("res://assets/graphics/arenas/" + zone_arena_images[zone_index % zone_arena_images.size()])
	arena.position = Vector2(0, 20)
	arena.size = Vector2(320, 120)
	arena.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	arena.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	arena.modulate = Color(1, 0.8, 0.9, 0.5)
	ui_parent.add_child(arena)
	_label("¡RETO DE %s!" % rival_name.to_upper(), Vector2(0, 12), Vector2(320, 18), 13).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_label("Tiene %d criaturas preparadas.\nEnemigo: %s (%s)\nAtaque: %s · trayectoria curva" % [rival_requirements[rival_name], enemy["name"], enemy["type"], enemy["attacks"][0]["name"]], Vector2(24, 48), Vector2(272, 48), 8).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_button("Luchar", Vector2(64, 122), Vector2(84, 23), func(): _battle_result(false))
	_button("Volver", Vector2(172, 122), Vector2(84, 23), func(): _return_to_world("Decidiste prepararte antes del reto."))

func _try_interaction() -> void:
	if player_position.distance_to(Vector2(242, 82)) < 28.0:
		message_label.text = "Profesor DC: Completa las misiones y lleva suficientes criaturas para avanzar."
		_complete_mission(2)
	elif player_position.distance_to(Vector2(58, 102)) < 28.0:
		message_label.text = "Centro de Criaturas: tu equipo está descansado."
		inventory["Pociones"] = max(inventory["Pociones"], 3)
	elif player_position.distance_to(Vector2(154, 80)) < 24.0 and captured_count >= rival_requirements["Ángel"]:
		_start_rival_battle("Ángel")
	elif player_position.distance_to(Vector2(176, 124)) < 24.0 and captured_count >= rival_requirements["Alien"]:
		_start_rival_battle("Alien")
	elif player_position.distance_to(Vector2(276, 96)) < 24.0 and captured_count >= rival_requirements["Adrián"]:
		_start_rival_battle("Adrián")
	else:
		message_label.text = "Aún no puedes iniciar ese reto. Revisa la misión y captura más criaturas."
	_update_world_hud()

func _unhandled_input(event: InputEvent) -> void:
	if phase == "world" and event.is_action_pressed("ui_accept"):
		_try_interaction()
