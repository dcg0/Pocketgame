extends Node
class_name Main

## Aventura de PoketGame: historia, exploración, equipo y combates de acción en tiempo real.

@onready var world_parent: Node2D = $WorldParent
@onready var ui_parent: CanvasLayer = $UiParent

const VIEW_SIZE := Vector2(320, 180)
const WORLD_RECT := Rect2(8, 24, 304, 144)
const PLAYER_SPEED := 72.0
const SAVE_PATH := "user://profesor_dc_save.cfg"
const WORLD_MUSIC_PATH := "res://assets/audio/music/aventura_mundos.mp3"
const BATTLE_MUSIC_PATH := "res://assets/audio/music/arena_combate.mp3"
const UI_SFX_PATH := "res://assets/audio/sfx/ui_confirmacion.mp3"
const IMPACT_SFX_PATH := "res://assets/audio/sfx/impacto_elemental.mp3"
const CAPTURE_SFX_PATH := "res://assets/audio/sfx/captura_exitosa.mp3"
const SAVE_VERSION := 7
const TOTAL_MAIN_MISSIONS := 42
const PIKACHU_SECRET_CODE := "111"
const PIKACHU1_SECRET_UNLOCK_NAME := "Pikachu1"
const PIKACHU2_SECRET_UNLOCK_NAME := "Pikachu2"
const PIKACHU2_SECRET_CODE := "angelin cara de calcetin"
const FAILED_SECRET_UNLOCK_LIMIT := 3
const DC_SECRET_CODE := "321"
const CD_SECRET_CODE := "789"
const AILEN_MEW_SECRET_CODE := "000"
const ADRIAN_MEWTWO_SECRET_CODE := "123"
const DRIVE_LEGENDARY_NAMES := ["Zeraora", "Charizard", "Ho-Oh", "Mewtwo (variante)"]
const DRIVE_LEGENDARY_CODES := {"1": "Zeraora", "2": "Charizard", "3": "Ho-Oh", "4": "Mewtwo (variante)"}
const SECRET_BATTLE_REQUIREMENT := 20
const PIKACHU_CAPTURE_REQUIREMENT := 3
const CREATURE_DB = preload("res://src/combat/creature_catalog.gd")
const ZONES := [
	"Pueblo Raíz", "Ruta 1", "Bosque Verde", "Claro del Bosque", "Arroyo Claro",
	"Puente Viejo", "Ruinas Grises", "Ladera Roca", "Cueva Roca", "Cima del Cielo"
]
const MISSIONS := [
	"La elección del personaje", "La criatura inicial", "La Pokédex del Profesor DC", "La primera captura", "Preparación para salir",
	"Primeras huellas", "Dos criaturas para el reto", "El objeto perdido", "Investigar la ruta", "El reto de Ángel",
	"El sendero perdido", "La criatura herida", "Tres objetos del bosque", "Sombras entre árboles", "El reto de Ailen",
	"El acertijo del claro", "La criatura rara", "El sendero secreto", "Proteger el claro", "El agua contaminada",
	"Huellas junto al río", "Rescate en el arroyo", "El guardián del agua", "Reparar el puente", "Cajas de la tienda",
	"El mapa de Adrián", "La entrada a las ruinas", "Fragmentos antiguos", "Mensajes escondidos", "El guardián gris",
	"Subir la ladera", "La mochila perdida", "Criaturas de roca", "Explorar la cueva", "El mapa completo",
	"El reto de Adrián", "Las piedras legendarias", "El Equipo Sombra", "La batalla final", "Campeón de PoketGame", "Completar la Pokédex", "El desafío del Legendario"

]
const ZONE_REQUIREMENTS := [0, 1, 2, 3, 3, 4, 5, 5, 6, 6]
const ZONE_COLORS := [
	Color("#75ad65"), Color("#8dbd68"), Color("#527f49"), Color("#6e9e64"), Color("#65a4a1"),
	Color("#7a9d76"), Color("#777c86"), Color("#9c8466"), Color("#625c60"), Color("#779cbd")
]
const ZONE_BACKGROUND_PATHS := [
	"res://assets/graphics/worlds/zone_00_pueblo_raiz.png",
	"res://assets/graphics/worlds/zone_01_ruta_1.png",
	"res://assets/graphics/worlds/zone_02_bosque_verde.png",
	"res://assets/graphics/worlds/zone_03_claro_del_bosque.png",
	"res://assets/graphics/worlds/zone_04_arroyo_claro.png",
	"res://assets/graphics/worlds/zone_05_puente_viejo.png",
	"res://assets/graphics/worlds/zone_06_ruinas_grises.png",
	"res://assets/graphics/worlds/zone_07_ladera_roca.png",
	"res://assets/graphics/worlds/zone_08_cueva_roca.png",
	"res://assets/graphics/worlds/zone_09_cima_del_cielo.png"
]
const PATH_COLORS := [
	Color("#cfb078"), Color("#d4bb82"), Color("#b69b65"), Color("#d0b685"), Color("#91b3a8"),
	Color("#c4b08a"), Color("#9a9aa0"), Color("#b09470"), Color("#888084"), Color("#c1d3dd")
]
const ARENAS := ["arena1.png", "arena2.png", "arena3.jpg", "arena4.jpg", "arena5.jpg", "arena6.jpg"]
const HIDDEN_LEGENDARY_SITES := {
	1: {"name": "Zapdos", "title": "Santuario del Trueno", "position": Vector2(198, 52), "color": Color("#f4d35e")},
	2: {"name": "Celebi", "title": "Árbol del Tiempo", "position": Vector2(48, 64), "color": Color("#77e08b")},
	4: {"name": "Moltres", "title": "Nido de la Brasa", "position": Vector2(218, 56), "color": Color("#ff765c")},
	8: {"name": "Dragonite", "title": "Círculo del Dragón", "position": Vector2(210, 54), "color": Color("#9b91ff")}
}
const CHARACTER_DATA := {
	"Adrián": {"starter": "Llampi", "type": "Fuego", "portrait": "adrian_portrait.png", "map": "res://assets/graphics/characters/adrian_map.png", "bonus": "Una Poción extra", "color": Color("#e85d4a")},
	"Ángel": {"starter": "Burbuja", "type": "Agua", "portrait": "angel_portrait.png", "map": "res://assets/graphics/characters/angel_map.png", "bonus": "Un equipo resistente", "color": Color("#f2c94c")},
	"Ailen": {"starter": "Florita", "type": "Planta", "portrait": "alien_portrait.png", "map": "res://assets/graphics/characters/ailen_map.png", "bonus": "Una Pokébola extra", "color": Color("#4aa3df")}
}
const WORLD_RIVALS := [
	{"name": "Lía", "gender": "Mujer", "pokemon": "Eevee", "shirt": Color("#d47e9b"), "position": Vector2(197, 80)},
	{"name": "Bruno", "gender": "Hombre", "pokemon": "Ponyta", "shirt": Color("#4b83b8"), "position": Vector2(199, 108)},
	{"name": "Mara", "gender": "Mujer", "pokemon": "Butterfree", "shirt": Color("#a56db5"), "position": Vector2(195, 103)},
	{"name": "Leo", "gender": "Hombre", "pokemon": "Oddish", "shirt": Color("#568e68"), "position": Vector2(192, 77)},
	{"name": "Nerea", "gender": "Mujer", "pokemon": "Poliwag", "shirt": Color("#58a7aa"), "position": Vector2(198, 108)},
	{"name": "Tomás", "gender": "Hombre", "pokemon": "Magnemite", "shirt": Color("#cb9250"), "position": Vector2(194, 76)},
	{"name": "Dalia", "gender": "Mujer", "pokemon": "Gastly", "shirt": Color("#8266a8"), "position": Vector2(197, 107)},
	{"name": "Raúl", "gender": "Hombre", "pokemon": "Rhyhorn", "shirt": Color("#9b7253"), "position": Vector2(194, 76)},
	{"name": "Selene", "gender": "Mujer", "pokemon": "Lapras", "shirt": Color("#568bb2"), "position": Vector2(198, 108)},
	{"name": "Iván", "gender": "Hombre", "pokemon": "Dragonite", "shirt": Color("#cf9b48"), "position": Vector2(196, 72)}
]
const AILEN_STORY_IMAGES := [
	"res://assets/graphics/story/ailen_angel_1.png",
	"res://assets/graphics/story/ailen_angel_2.png",
	"res://assets/graphics/story/ailen_angel_3.png",
	"res://assets/graphics/story/ailen_angel_4.jpg",
	"res://assets/graphics/story/ailen_angel_5.png"
]
const AILEN_STORY_AUDIO := [
	"res://assets/audio/story/ailen_01.ogg",
	"res://assets/audio/story/ailen_02.ogg",
	"res://assets/audio/story/ailen_03.ogg",
	"res://assets/audio/story/ailen_04.ogg",
	"res://assets/audio/story/ailen_05.ogg"
]
const AILEN_STORY_LINES := [
	"Ailen llegó al laboratorio con su hermano Ángel. Era observadora, valiente y sentía curiosidad por las criaturas que vivían más allá de su pueblo. Desde pequeña soñaba con explorar el mundo Pokémon.",
	"Al descubrir vacía la sala blindada, Ailen preguntó por Mew. Aunque todos creían que estaba muy lejos, ella decidió que algún día volvería a encontrarlo y demostraría que la amistad abre caminos.",
	"El Profesor DC le presentó a Florita. Ailen reconoció de inmediato su ternura y su fuerza; juntas aprenderían a confiar, a cuidar de cada compañero y a crecer en cada desafío.",
	"En los caminos y bosques, Ailen entrenó a Florita, hizo nuevas amistades y descubrió que cada Pokémon tiene un talento especial que puede ayudar a todo el equipo.",
	"Los retos la hicieron más paciente y decidida. Con Florita a su lado, Ailen siguió avanzando, con la esperanza de volver a ver a Mew y convertirse en una gran Maestra Pokémon."
]
const ANGEL_STORY_IMAGES := [
	"res://assets/graphics/story/angel/angel_cover.jpg",
	"res://assets/graphics/story/angel/angel_lab.jpg",
	"res://assets/graphics/story/angel/angel_lab.jpg",
	"res://assets/graphics/story/angel/angel_advice.jpg",
	"res://assets/graphics/story/angel/angel_advice.jpg",
	"res://assets/graphics/story/angel/angel_advice.jpg",
	"res://assets/graphics/story/angel/angel_journey.jpg",
	"res://assets/graphics/story/angel/angel_journey.jpg",
	"res://assets/graphics/story/angel/angel_journey.jpg",
	"res://assets/graphics/story/angel/angel_journey.jpg",
	"res://assets/graphics/story/angel/angel_journey.jpg",
	"res://assets/graphics/story/angel/angel_journey.jpg",
	"res://assets/graphics/story/angel/angel_cover.jpg"
]
const ANGEL_STORY_AUDIO := [
	"res://assets/audio/story/angel_01.ogg",
	"res://assets/audio/story/angel_02.ogg",
	"res://assets/audio/story/angel_03.ogg",
	"res://assets/audio/story/angel_04.ogg",
	"res://assets/audio/story/angel_05.ogg",
	"res://assets/audio/story/angel_06.ogg",
	"res://assets/audio/story/angel_07.ogg",
	"res://assets/audio/story/angel_08.ogg",
	"res://assets/audio/story/angel_09.ogg",
	"res://assets/audio/story/angel_10.ogg",
	"res://assets/audio/story/angel_11.ogg",
	"res://assets/audio/story/angel_12.ogg",
	"res://assets/audio/story/angel_13.ogg"
]
const ANGEL_STORY_LINES := [
	"Había una vez un niño pequeño llamado Ángel, que vivía en un pueblecito rodeado de árboles y caminos de tierra. Desde muy chiquito, soñaba con recorrer el mundo, conocer criaturas increíbles y convertirse en Maestro Pokémon.",
	"Una mañana, el sol entró suave por su ventana. Ángel abrió los ojos, estiró los brazos y sintió que ese día era diferente. Se puso sus zapatos, tomó su mochila vieja y corrió hacia la casa de su tío DC.",
	"Su tío DC era el mejor conocedor de Pokémon de toda la región. Lo esperaba en el porche con una sonrisa cálida: «Sabía que vendrías hoy, Ángel».",
	"«El camino no siempre será fácil. Habrá días de lluvia, batallas difíciles y momentos en que te sentirás perdido. Por eso quiero darte algo muy especial».",
	"Se acercó y le susurró tres enseñanzas: «Confía en tu corazón, no solo en la fuerza. Trata a cada Pokémon como a tu mejor amigo. Nunca te rindas, incluso cuando todo parezca perdido».",
	"«Recuerda estas palabras en cada apuro. No son hechizos, pero te ayudarán más que cualquier herramienta». Ángel asintió con los ojos brillantes, se despidió y comenzó su viaje.",
	"Los primeros pasos fueron emocionantes, pero pronto llegaron los retos. En el primer gimnasio, su pequeño Pokémon perdió. Ángel se sentó en el suelo, con lágrimas en los ojos.",
	"Entonces recordó la primera enseñanza: confiar en su corazón, no solo en la fuerza. Se secó las lágrimas, abrazó a su compañero y juntos practicaron hasta el amanecer.",
	"Meses después, se perdió en un bosque oscuro y no sabía por dónde salir. Cansado y solo, recordó que nunca debía rendirse. Respiró hondo, siguió las estrellas y encontró el camino de regreso.",
	"Con el tiempo, su equipo creció en fuerza, pero sobre todo en amistad. Ángel no ganaba por tener Pokémon poderosos, sino porque los amaba y ellos lo amaban a él.",
	"Pasaron los años. Ángel superó gimnasios, desafíos y la Liga. Frente al último y más fuerte rival, recordó las palabras de DC, miró a sus compañeros y luchó con el corazón.",
	"Cuando terminó el combate, el estadio estalló en aplausos. Ángel levantó la copa como alguien que había crecido junto a sus amigos. Se convirtió en el mejor Maestro Pokémon.",
	"Aunque recorrió regiones enteras y conoció lugares maravillosos, siempre supo que lo más valioso lo recibió en el porche de su tío: tres enseñanzas que ningún trofeo podría igualar."
]
const ADRIAN_STORY_AUDIO := [
	"res://assets/audio/story/adrian_01.ogg",
	"res://assets/audio/story/adrian_02.ogg",
	"res://assets/audio/story/adrian_03.ogg",
	"res://assets/audio/story/adrian_04.ogg",
	"res://assets/audio/story/adrian_05.ogg",
	"res://assets/audio/story/adrian_06.ogg",
	"res://assets/audio/story/adrian_07.ogg"
]
const AILEN_ANGEL_STORY_LINES := [
	"Una camioneta cargada de cajas deja a Ailen y Ángel frente al laboratorio. Mamá los encarga al Profesor DC y les pide que esperen a Adrián.",
	"Ailen pregunta por Mew y Mewtwo, desaparecidos de la sala blindada. El Profesor cree que están lejos; ella promete encontrar a Mew y ser la mejor Maestra Pokémon.",
	"El Profesor presenta a Florita, una criatura verde con flores rosas, y a Burbuja, de tipo Agua. Ailen y Ángel reciben emocionados a sus nuevos compañeros.",
	"Con su Pokébola en alto, Ángel hace una promesa: «¡Seré el Maestro Pokémon y atraparé a todos los legendarios del mundo!».",
	"Ailen lo mira orgullosa y el Profesor ríe satisfecho. Con sus nuevos compañeros, la gran aventura de sus sobrinos apenas comienza."
]
const ZONE_EVENTS := {
	"enter": [-1, 5, 10, 15, 19, 24, 26, 30, 34, 36],
	"capture": [3, 6, 11, 17, 20, -1, -1, 32, -1, -1],
	"pickup": [-1, 7, 12, 16, 21, 25, 27, 31, -1, 37],
	"talk": [2, 8, 13, 18, 22, -1, 28, 33, -1, 38]
}

var selected_character := ""
var starter := ""
var current_zone := ZONES[0]
var zone_index := 0
var unlocked_zones := 1
var mission_index := 0
var battle_instance: Node2D
var player_position := Vector2(150, 108)
var phase := "title"
var player: Sprite2D
var message_label: Label
var mission_label: Label
var zone_label: Label
var party_label: Label
var encounter_cooldown := 0.0
var encounter_counter := 0
var encounter_kind := "wild"
var current_rival := ""
var enemy_profile: Dictionary = {}
var enemy_hp := 1
var enemy_max_hp := 1
var enemy_level := 3
var active_index := 0
var team: Array[Dictionary] = []
var pikachu_unlocked := false
var pikachu1_unlocked := false
var pikachu2_unlocked := false
var failed_secret_attempts := 0
var dc_unlocked := false
var cd_unlocked := false
var mew_unlocked := false
var mewtwo_unlocked := false
var drive_legendaries_unlocked: Array[String] = []
var secret_swap_target := ""
var battle_wins := 0
var wild_capture_count := 0
var professor_code_input: LineEdit
var professor_code_feedback: Label
var inventory := {"Pociones": 3, "Pokébolas": 5, "Monedas": 0}
var seen_creatures: Array[String] = []
var caught_creatures: Array[String] = []
var completed_mission_ids: Array[int] = []
var beaten_rivals: Array[String] = []
var postgame_unlocked := false
var legendary_defeated := false
var defeated_legendaries: Array[String] = []
var collected_zone_items: Array[int] = []
var creature_records: Array[Dictionary] = []
var enemy_records: Array[Dictionary] = []
var story_page := 0
var story_narration_player: AudioStreamPlayer
var story_narration_active := false
var story_music_ducked := false
var story_previous_music_volume_db := 0.0
var dex_page := 0
var status_text := ""
var current_map_grass: Array[Rect2] = []
var world_npcs: Array[Dictionary] = []
var rng := RandomNumberGenerator.new()
var world_touch_directions := {"left": false, "right": false, "up": false, "down": false}

var active_story_id := "adrian"
var story_lines := [
	"La campana sonó. Adrián corrió al laboratorio de su tío, el Profesor, listo para elegir compañero.",
	"Llegó tarde: los iniciales ya tenían hogar. Solo quedaba Llampi, pequeño, inquieto y de tipo Fuego.",
	"Llampi lanzó una llamarada al salir de la vitrina. Adrián no huyó: le ofreció la mano y nació una amistad.",
	"Ángel y Ailen lo esperaban. Los tres prometieron recorrer juntos cada ruta.",
	"El Profesor le entregó una Pokédex, provisiones y un mapa. Cada criatura tendría un lugar en su registro.",
	"Adrián prometió cuidar de sus amigos. Más allá del bosque, algo misterioso empezaba a despertar.",
	"Con Llampi a su lado, cruzó la puerta. Así comenzó su aventura en PoketGame."
]

func _ready() -> void:
	rng.randomize()
	creature_records = CREATURE_DB.all()
	enemy_records = CREATURE_DB.enemies()
	_show_title()

func _play_background_music(in_battle: bool) -> void:
	var track_path := BATTLE_MUSIC_PATH if in_battle else WORLD_MUSIC_PATH
	if not ResourceLoader.exists(track_path):
		return
	var audio_manager := get_node_or_null("/root/MusicPlayer")
	if audio_manager != null:
		audio_manager.call("play_music_from_path", track_path, 0.45)

func _play_sfx(sound_path: String, volume_db: float) -> void:
	var audio_manager := get_node_or_null("/root/MusicPlayer")
	if audio_manager != null:
		audio_manager.call("play_sfx_from_path", sound_path, volume_db)

func _play_ui_click() -> void:
	_play_sfx(UI_SFX_PATH, -11.0)

func _process(delta: float) -> void:
	if phase != "world":
		return
	encounter_cooldown = maxf(0.0, encounter_cooldown - delta)
	var keyboard := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var touch := Vector2(float(world_touch_directions["right"]) - float(world_touch_directions["left"]), float(world_touch_directions["down"]) - float(world_touch_directions["up"]))
	var direction := (keyboard + touch).limit_length(1.0)
	if direction.length() > 0.0:
		player_position += direction.normalized() * PLAYER_SPEED * delta
		player_position.x = clampf(player_position.x, WORLD_RECT.position.x + 7.0, WORLD_RECT.end.x - 7.0)
		player_position.y = clampf(player_position.y, WORLD_RECT.position.y + 8.0, WORLD_RECT.end.y - 10.0)
		if is_instance_valid(player):
			player.position = player_position + Vector2(0, -8)
			player.flip_h = direction.x < -0.05
		if _in_grass() and encounter_cooldown <= 0.0:
			encounter_counter += 1
			encounter_cooldown = 1.15
			if encounter_counter >= 5:
				encounter_counter = 0
				_start_wild_encounter()
				return
		if player_position.x >= WORLD_RECT.end.x - 8.0 and direction.x > 0.0:
			_try_next_zone()
			return
		if zone_index > 0 and player_position.x <= WORLD_RECT.position.x + 7.0 and direction.x < 0.0:
			_try_previous_zone()
			return
		_update_world_hud()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		match event.keycode:
			KEY_E:
				if phase == "world":
					_interact()
					get_viewport().set_input_as_handled()
			KEY_I:
				if phase == "world":
					_show_inventory()
					get_viewport().set_input_as_handled()
			KEY_P:
				if phase == "world":
					_show_pokedex()
					get_viewport().set_input_as_handled()
			KEY_TAB:
				if phase == "world":
					_show_party()
					get_viewport().set_input_as_handled()
			KEY_ESCAPE:
				if phase == "world":
					_show_pause()
					get_viewport().set_input_as_handled()
	if phase == "world" and event.is_action_pressed("ui_accept"):
		_interact()
		get_viewport().set_input_as_handled()

func _clear_ui() -> void:
	for child in ui_parent.get_children():
		ui_parent.remove_child(child)
		child.queue_free()

func _clear_world() -> void:
	for child in world_parent.get_children():
		world_parent.remove_child(child)
		child.queue_free()

func _label(text: String, pos: Vector2, size: Vector2, font_size := 8, color := Color("#f6f2df")) -> Label:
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
	# OJO (verificado en Godot 4.7): clip_text + autowrap en una etiqueta de
	# una sola línea con fuente grande hace que el texto NO se dibuje
	# (el título "¡CAMPEÓN!" desaparecía). El autowrap ya confina el texto
	# al ancho; el recorte vertical lo dan los paneles con clip_contents.
	ui_parent.add_child(label)
	label.size = size
	return label

func _button(text: String, pos: Vector2, size: Vector2, callback: Callable, font_size := 8) -> Button:
	var button := Button.new()
	button.text = text
	button.position = pos
	button.size = size
	# Pixel Core remaster (Code Master Pro): sin esto Godot expande el botón a su
	# mínimo de contenido (31 px de alto) e invade etiquetas vecinas en 320x180.
	button.custom_minimum_size = Vector2.ZERO
	button.focus_mode = Control.FOCUS_NONE
	button.clip_text = true
	button.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	button.add_theme_font_size_override("font_size", maxi(font_size, 6))
	button.add_theme_color_override("font_color", Color("#fff8e8"))
	button.add_theme_color_override("font_hover_color", Color("#fff2b0"))
	button.add_theme_color_override("font_pressed_color", Color("#ffffff"))
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color("#314154", 0.84)
	normal.border_color = Color("#d6a94e")
	normal.content_margin_left = 2.0
	normal.content_margin_right = 2.0
	normal.content_margin_top = 0.0
	normal.content_margin_bottom = 0.0
	normal.set_border_width_all(1)
	normal.set_corner_radius_all(3)
	var hover := normal.duplicate() as StyleBoxFlat
	hover.bg_color = Color("#455b70", 0.9)
	var pressed := normal.duplicate() as StyleBoxFlat
	pressed.bg_color = Color("#1f2c3d", 0.92)
	button.add_theme_stylebox_override("normal", normal)
	button.add_theme_stylebox_override("hover", hover)
	button.add_theme_stylebox_override("pressed", pressed)
	button.add_theme_stylebox_override("focus", normal)
	button.pressed.connect(_play_ui_click)
	button.pressed.connect(callback)
	ui_parent.add_child(button)
	# Godot ajusta el tamaño al entrar al árbol: se reafirma el tamaño de diseño
	# ya dentro del árbol para que el botón no crezca sobre etiquetas vecinas.
	button.size = size
	return button

func _panel(pos: Vector2, size: Vector2, color := Color("#172637"), alpha := 0.96) -> ColorRect:
	var panel := ColorRect.new()
	panel.position = pos
	panel.size = size
	panel.color = Color(color, alpha)
	ui_parent.add_child(panel)
	return panel

func _portrait(path: String, pos: Vector2, size: Vector2) -> void:
	var portrait := TextureRect.new()
	portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	portrait.texture = load(path)
	portrait.position = pos
	portrait.size = size
	portrait.mouse_filter = Control.MOUSE_FILTER_IGNORE
	ui_parent.add_child(portrait)

func _show_title() -> void:
	phase = "title"
	_play_background_music(false)
	_clear_ui()
	var background := ColorRect.new()
	background.color = Color("#142338")
	background.size = VIEW_SIZE
	ui_parent.add_child(background)
	var art := TextureRect.new()
	art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	art.texture = load("res://assets/graphics/branding/portada_principal.png")
	art.position = Vector2.ZERO
	art.size = VIEW_SIZE
	ui_parent.add_child(art)
	var shade := ColorRect.new()
	shade.position = Vector2(0, 132)
	shade.size = Vector2(320, 48)
	shade.color = Color("#101b2b", 0.90)
	ui_parent.add_child(shade)
	_label("POKETGAME", Vector2(6, 134), Vector2(308, 12), 10, Color("#f2bd51")).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	if FileAccess.file_exists(SAVE_PATH):
		_button("CONTINUAR", Vector2(26, 148), Vector2(128, 22), _continue_game, 9)
		_button("NUEVA AVENTURA", Vector2(166, 148), Vector2(128, 22), _show_selection, 8)
	else:
		_button("COMENZAR", Vector2(92, 148), Vector2(136, 22), _show_selection, 10)

func _show_selection() -> void:
	phase = "selection"
	_clear_ui()
	var bg := ColorRect.new()
	bg.color = Color("#172638")
	bg.size = VIEW_SIZE
	ui_parent.add_child(bg)
	_label("ELIGE A TU PROTAGONISTA", Vector2(58, 8), Vector2(256, 14), 11, Color("#f2bd51")).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	var names := ["Adrián", "Ángel", "Ailen"]
	var x_positions := [18.0, 116.0, 214.0]
	for i in range(names.size()):
		var name: String = names[i]
		var x: float = x_positions[i]
		_portrait("res://assets/graphics/characters/" + CHARACTER_DATA[name]["portrait"], Vector2(x, 26), Vector2(88, 58))
		_button(name.to_upper() + " · " + CHARACTER_DATA[name]["starter"], Vector2(x, 88), Vector2(88, 18), Callable(self, "_choose_character").bind(name), 7)
		_label("Tipo %s\n%s" % [CHARACTER_DATA[name]["type"], CHARACTER_DATA[name]["bonus"]], Vector2(x, 109), Vector2(88, 24), 6, Color("#d4e0e3")).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_label("Cada protagonista comienza con su criatura y un pequeño beneficio.", Vector2(8, 140), Vector2(304, 22), 7).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_button("Volver", Vector2(7, 7), Vector2(48, 16), _show_title, 7)

func _choose_character(character: String) -> void:
	selected_character = character
	starter = str(CHARACTER_DATA[character]["starter"])
	story_page = 0
	match character:
		"Ailen":
			active_story_id = "ailen"
		"Ángel":
			active_story_id = "angel"
		_:
			active_story_id = "adrian"
	_save_game()
	_show_story()

func _show_story() -> void:
	phase = "story"
	_clear_ui()
	var bg := ColorRect.new()
	bg.color = Color("#101b2b")
	bg.size = VIEW_SIZE
	ui_parent.add_child(bg)
	var is_character_story := active_story_id == "ailen" or active_story_id == "angel"
	var page_count := _story_page_count()
	var current_lines := _story_lines_for_active()
	var story_image := TextureRect.new()
	story_image.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	if is_character_story:
		story_image.texture = load(_story_image_paths()[story_page])
		story_image.position = Vector2(8, 8)
		story_image.size = Vector2(124, 136)
		story_image.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	else:
		story_image.texture = load("res://assets/graphics/story/%d.jpg" % (story_page + 1))
		story_image.position = Vector2(14, 8)
		story_image.size = Vector2(292, 105)
		story_image.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	ui_parent.add_child(story_image)
	if is_character_story:
		var text_panel := ColorRect.new()
		text_panel.position = Vector2(138, 8)
		text_panel.size = Vector2(174, 136)
		text_panel.color = Color("#172638")
		text_panel.clip_contents = true
		ui_parent.add_child(text_panel)
		var protagonist_name := "AILEN" if active_story_id == "ailen" else "ÁNGEL"
		_label("HISTORIA DE %s" % protagonist_name, Vector2(145, 11), Vector2(106, 12), 7, Color("#f2bd51"))
		_label("ESCENA %d / %d" % [story_page + 1, page_count], Vector2(145, 26), Vector2(154, 11), 7, Color("#a9d9e8"))
		_label(str(current_lines[story_page]), Vector2(145, 41), Vector2(160, 100), 7)
		_button("Saltar", Vector2(258, 9), Vector2(48, 17), _begin_adventure, 7)
		_button("Detener" if story_narration_active else "Narrar", Vector2(126, 154), Vector2(68, 19), _toggle_story_narration, 7)
	else:
		var shade := ColorRect.new()
		shade.position = Vector2(14, 88)
		shade.size = Vector2(292, 25)
		shade.color = Color("#101b2b", 0.82)
		ui_parent.add_child(shade)
		_label("PRÓLOGO  %d / %d" % [story_page + 1, page_count], Vector2(20, 91), Vector2(280, 12), 7, Color("#f2bd51"))
		_label(str(current_lines[story_page]), Vector2(14, 116), Vector2(292, 30), 7)
		_button("Saltar", Vector2(8, 8), Vector2(48, 17), _begin_adventure, 7)
		_button("Detener" if story_narration_active else "Narrar", Vector2(126, 154), Vector2(68, 19), _toggle_story_narration, 7)
		if story_page > 0:
			_button("Atrás", Vector2(52, 154), Vector2(68, 19), _previous_story_page, 7)
	_button("Continuar" if story_page < page_count - 1 else "Entrar al mundo", Vector2(200, 154), Vector2(112, 19), _next_story_page, 7)

func _story_page_count() -> int:
	return _story_lines_for_active().size()

func _story_lines_for_active() -> Array:
	match active_story_id:
		"ailen":
			return AILEN_STORY_LINES
		"angel":
			return ANGEL_STORY_LINES
		_:
			return story_lines

func _story_image_paths() -> Array:
	if active_story_id == "ailen":
		return AILEN_STORY_IMAGES
	if active_story_id == "angel":
		return ANGEL_STORY_IMAGES
	return []

func _toggle_story_narration() -> void:
	if story_narration_active:
		_stop_story_narration()
		_show_story()
		return
	_ensure_story_narration_player()
	story_narration_active = true
	_set_story_music_ducked(true)
	_show_story()
	_play_current_story_narration()

func _story_audio_paths() -> Array:
	match active_story_id:
		"ailen":
			return AILEN_STORY_AUDIO
		"angel":
			return ANGEL_STORY_AUDIO
		_:
			return ADRIAN_STORY_AUDIO

func _ensure_story_narration_player() -> void:
	if is_instance_valid(story_narration_player):
		return
	story_narration_player = AudioStreamPlayer.new()
	story_narration_player.name = "StoryNarrationPlayer"
	add_child(story_narration_player)
	story_narration_player.finished.connect(_on_story_narration_finished)

func _play_current_story_narration() -> void:
	var audio_paths: Array = _story_audio_paths()
	if story_page < 0 or story_page >= audio_paths.size():
		_stop_story_narration()
		_show_story()
		return
	var audio_path := str(audio_paths[story_page])
	if not ResourceLoader.exists(audio_path):
		push_warning("No se encontró el audio de narración: %s" % audio_path)
		_stop_story_narration()
		_show_story()
		return
	var narration := load(audio_path) as AudioStream
	if narration == null:
		push_warning("No se pudo cargar el audio de narración: %s" % audio_path)
		_stop_story_narration()
		_show_story()
		return
	story_narration_player.stream = narration
	story_narration_player.play()

func _on_story_narration_finished() -> void:
	if not story_narration_active:
		return
	var audio_paths: Array = _story_audio_paths()
	if story_page < audio_paths.size() - 1:
		story_page += 1
		_show_story()
		_play_current_story_narration()
	else:
		_stop_story_narration()
		_show_story()

func _stop_story_narration() -> void:
	story_narration_active = false
	if is_instance_valid(story_narration_player):
		story_narration_player.stop()
		story_narration_player.stream = null
		story_narration_player.queue_free()
		story_narration_player = null
	_set_story_music_ducked(false)

func _set_story_music_ducked(ducked: bool) -> void:
	if ducked == story_music_ducked:
		return
	var audio_manager := get_node_or_null("/root/MusicPlayer")
	if audio_manager == null:
		story_music_ducked = ducked
		return
	if ducked:
		story_previous_music_volume_db = audio_manager.volume_db
		audio_manager.volume_db = minf(story_previous_music_volume_db, -12.0)
	else:
		audio_manager.volume_db = story_previous_music_volume_db
	story_music_ducked = ducked

func _previous_story_page() -> void:
	_stop_story_narration()
	story_page = maxi(0, story_page - 1)
	_show_story()

func _next_story_page() -> void:
	_stop_story_narration()
	if story_page < _story_page_count() - 1:
		story_page += 1
		_show_story()
	else:
		_begin_adventure()

func _begin_adventure() -> void:
	_stop_story_narration()
	zone_index = 0
	current_zone = ZONES[0]
	unlocked_zones = 1
	player_position = Vector2(150, 108)
	active_index = 0
	team.clear()
	pikachu_unlocked = false
	pikachu1_unlocked = false
	pikachu2_unlocked = false
	failed_secret_attempts = 0
	dc_unlocked = false
	cd_unlocked = false
	mew_unlocked = false
	mewtwo_unlocked = false
	drive_legendaries_unlocked.clear()
	secret_swap_target = ""
	battle_wins = 0
	wild_capture_count = 0
	seen_creatures.clear()
	caught_creatures.clear()
	completed_mission_ids.clear()
	beaten_rivals.clear()
	collected_zone_items.clear()
	postgame_unlocked = false
	legendary_defeated = false
	defeated_legendaries.clear()
	inventory = {"Pociones": 3, "Pokébolas": 5, "Monedas": 0}
	if selected_character == "Adrián":
		inventory["Pociones"] = 4
	elif selected_character == "Ailen":
		inventory["Pokébolas"] = 6
	var start_type: String = CHARACTER_DATA[selected_character]["type"]
	var start_attacks := _starter_attacks(start_type)
	team.append(_make_creature(starter, start_type, start_attacks[0], start_attacks[1], 5))
	seen_creatures.append(starter)
	caught_creatures.append(starter)
	_complete_mission(0)
	_complete_mission(1)
	_save_game()
	_show_world("El Profesor te entrega la Pokédex. Habla con él para recibir tu primera misión.")

func _continue_game() -> void:
	if not _load_game():
		_show_selection()
		return
	_show_world("Partida cargada. ¡Tu equipo está listo para seguir!")

func _starter_attacks(element: String) -> Array[String]:
	match element:
		"Fuego":
			return ["Chispa de Llampi", "Colmillo ardiente"]
		"Planta":
			return ["Látigo de Florita", "Semilla viva"]
		_:
			return ["Burbuja veloz", "Ola compañera"]

func _make_creature(name: String, element: String, attack_one: String, attack_two: String, level: int) -> Dictionary:
	return _make_creature_with_sprite(name, element, attack_one, attack_two, level, -1)

func _make_creature_with_sprite(name: String, element: String, attack_one: String, attack_two: String, level: int, sprite_index: int) -> Dictionary:
	var max_hp := 22 + level * 3
	var result := {
		"name": name, "type": element, "level": level, "hp": max_hp, "max_hp": max_hp,
		"xp": 0, "attacks": [
			{"name": attack_one, "type": element, "power": 7},
			{"name": attack_two, "type": element, "power": 11}
		]
	}
	if sprite_index >= 0:
		result["sprite_index"] = sprite_index
	var custom_sprite_path := CREATURE_DB.sprite_path_for_name(name)
	if not custom_sprite_path.is_empty():
		result["sprite_path"] = custom_sprite_path
	return result

func _save_game() -> void:
	if selected_character.is_empty() or team.is_empty():
		return
	var cfg := ConfigFile.new()
	cfg.set_value("game", "save_version", SAVE_VERSION)
	cfg.set_value("game", "selected_character", selected_character)
	cfg.set_value("game", "starter", starter)
	cfg.set_value("game", "zone_index", zone_index)
	cfg.set_value("game", "unlocked_zones", unlocked_zones)
	cfg.set_value("game", "player_position", player_position)
	cfg.set_value("game", "active_index", active_index)
	cfg.set_value("game", "team", team)
	cfg.set_value("game", "pikachu_unlocked", pikachu_unlocked)
	cfg.set_value("game", "pikachu1_unlocked", pikachu1_unlocked)
	cfg.set_value("game", "pikachu2_unlocked", pikachu2_unlocked)
	cfg.set_value("game", "failed_secret_attempts", failed_secret_attempts)
	cfg.set_value("game", "dc_unlocked", dc_unlocked)
	cfg.set_value("game", "cd_unlocked", cd_unlocked)
	cfg.set_value("game", "mew_unlocked", mew_unlocked)
	cfg.set_value("game", "mewtwo_unlocked", mewtwo_unlocked)
	cfg.set_value("game", "drive_legendaries_unlocked", drive_legendaries_unlocked)
	cfg.set_value("game", "battle_wins", battle_wins)
	cfg.set_value("game", "wild_capture_count", wild_capture_count)
	cfg.set_value("game", "inventory", inventory)
	cfg.set_value("game", "seen_creatures", seen_creatures)
	cfg.set_value("game", "caught_creatures", caught_creatures)
	cfg.set_value("game", "completed_mission_ids", completed_mission_ids)
	cfg.set_value("game", "beaten_rivals", beaten_rivals)
	cfg.set_value("game", "collected_zone_items", collected_zone_items)
	cfg.set_value("game", "postgame_unlocked", postgame_unlocked)
	cfg.set_value("game", "legendary_defeated", legendary_defeated)
	cfg.set_value("game", "defeated_legendaries", defeated_legendaries)
	cfg.save(SAVE_PATH)

func _load_game() -> bool:
	var cfg := ConfigFile.new()
	if cfg.load(SAVE_PATH) != OK:
		return false
	selected_character = str(cfg.get_value("game", "selected_character", ""))
	if not CHARACTER_DATA.has(selected_character):
		return false
	starter = str(cfg.get_value("game", "starter", CHARACTER_DATA[selected_character]["starter"]))
	zone_index = clampi(int(cfg.get_value("game", "zone_index", 0)), 0, ZONES.size() - 1)
	current_zone = ZONES[zone_index]
	unlocked_zones = clampi(int(cfg.get_value("game", "unlocked_zones", 1)), 1, ZONES.size())
	var saved_position: Variant = cfg.get_value("game", "player_position", Vector2(150, 108))
	player_position = saved_position if saved_position is Vector2 else Vector2(150, 108)
	player_position.x = clampf(player_position.x, WORLD_RECT.position.x + 7.0, WORLD_RECT.end.x - 7.0)
	player_position.y = clampf(player_position.y, WORLD_RECT.position.y + 8.0, WORLD_RECT.end.y - 10.0)
	active_index = int(cfg.get_value("game", "active_index", 0))
	team.clear()
	var saved_team: Variant = cfg.get_value("game", "team", [])
	if saved_team is Array:
		for creature in saved_team:
			if creature is Dictionary:
				var loaded_creature: Dictionary = creature.duplicate(true)
				var custom_sprite_path := CREATURE_DB.sprite_path_for_name(str(loaded_creature.get("name", "")))
				if not custom_sprite_path.is_empty():
					loaded_creature["sprite_path"] = custom_sprite_path
				team.append(loaded_creature)
	if team.is_empty():
		return false
	pikachu_unlocked = bool(cfg.get_value("game", "pikachu_unlocked", false))
	pikachu1_unlocked = bool(cfg.get_value("game", "pikachu1_unlocked", false))
	pikachu2_unlocked = bool(cfg.get_value("game", "pikachu2_unlocked", false))
	failed_secret_attempts = clampi(int(cfg.get_value("game", "failed_secret_attempts", 0)), 0, FAILED_SECRET_UNLOCK_LIMIT)
	pikachu_unlocked = pikachu_unlocked or pikachu1_unlocked or pikachu2_unlocked
	dc_unlocked = bool(cfg.get_value("game", "dc_unlocked", false))
	cd_unlocked = bool(cfg.get_value("game", "cd_unlocked", false))
	mew_unlocked = bool(cfg.get_value("game", "mew_unlocked", false))
	mewtwo_unlocked = bool(cfg.get_value("game", "mewtwo_unlocked", false))
	drive_legendaries_unlocked = _to_string_array(cfg.get_value("game", "drive_legendaries_unlocked", []))
	for unlocked_name in drive_legendaries_unlocked.duplicate():
		if not DRIVE_LEGENDARY_NAMES.has(unlocked_name):
			drive_legendaries_unlocked.erase(unlocked_name)
	var legacy_secret_unlocked := bool(cfg.get_value("game", "legendary_secret_unlocked", false))
	battle_wins = maxi(0, int(cfg.get_value("game", "battle_wins", 0)))
	active_index = clampi(active_index, 0, team.size() - 1)
	var saved_inventory: Variant = cfg.get_value("game", "inventory", {})
	inventory = {"Pociones": 3, "Pokébolas": 5, "Monedas": 0}
	if saved_inventory is Dictionary:
		for item_name in inventory:
			inventory[item_name] = maxi(0, int(saved_inventory.get(item_name, inventory[item_name])))
	seen_creatures = _to_string_array(cfg.get_value("game", "seen_creatures", [starter]))
	caught_creatures = _to_string_array(cfg.get_value("game", "caught_creatures", [starter]))
	for legendary_name in DRIVE_LEGENDARY_NAMES:
		if not drive_legendaries_unlocked.has(legendary_name):
			team = _remove_creature_from_team(team, legendary_name)
			seen_creatures.erase(legendary_name)
			caught_creatures.erase(legendary_name)
	if legacy_secret_unlocked and battle_wins >= SECRET_BATTLE_REQUIREMENT:
		if selected_character == "Ailen":
			mew_unlocked = true
		elif selected_character == "Adrián":
			mewtwo_unlocked = true
	if selected_character != "Ailen":
		mew_unlocked = false
		team = _remove_creature_from_team(team, "Mew")
		caught_creatures.erase("Mew")
	if selected_character != "Adrián":
		mewtwo_unlocked = false
		team = _remove_creature_from_team(team, "Mewtwo")
		caught_creatures.erase("Mewtwo")
	wild_capture_count = maxi(0, int(cfg.get_value("game", "wild_capture_count", _legacy_wild_capture_count())))
	if battle_wins < SECRET_BATTLE_REQUIREMENT:
		mew_unlocked = false
		mewtwo_unlocked = false
	if not mew_unlocked:
		team = _remove_creature_from_team(team, "Mew")
		caught_creatures.erase("Mew")
	if not mewtwo_unlocked:
		team = _remove_creature_from_team(team, "Mewtwo")
		caught_creatures.erase("Mewtwo")
	if wild_capture_count < PIKACHU_CAPTURE_REQUIREMENT:
		if not pikachu1_unlocked and not pikachu2_unlocked:
			pikachu_unlocked = false
	if not pikachu_unlocked:
		team = _remove_creature_from_team(team, "Pikachu")
		caught_creatures.erase("Pikachu")
	if not pikachu1_unlocked:
		team = _remove_creature_from_team(team, PIKACHU1_SECRET_UNLOCK_NAME)
		caught_creatures.erase(PIKACHU1_SECRET_UNLOCK_NAME)
	if not pikachu2_unlocked:
		team = _remove_creature_from_team(team, PIKACHU2_SECRET_UNLOCK_NAME)
		caught_creatures.erase(PIKACHU2_SECRET_UNLOCK_NAME)
	if not dc_unlocked:
		team = _remove_creature_from_team(team, "DC")
		caught_creatures.erase("DC")
	if not cd_unlocked:
		team = _remove_creature_from_team(team, "CD")
		caught_creatures.erase("CD")
	if team.is_empty():
		return false
	active_index = clampi(active_index, 0, team.size() - 1)
	completed_mission_ids = _to_int_array(cfg.get_value("game", "completed_mission_ids", []))
	beaten_rivals = _to_string_array(cfg.get_value("game", "beaten_rivals", []))
	collected_zone_items = _to_int_array(cfg.get_value("game", "collected_zone_items", []))
	postgame_unlocked = bool(cfg.get_value("game", "postgame_unlocked", false))
	if not postgame_unlocked and beaten_rivals.has("Equipo Sombra"):
		postgame_unlocked = true
	defeated_legendaries = _normalize_defeated_legendaries(cfg.get_value("game", "defeated_legendaries", []))
	legendary_defeated = defeated_legendaries.size() >= HIDDEN_LEGENDARY_SITES.size()
	if int(cfg.get_value("game", "save_version", 1)) < SAVE_VERSION:
		_save_game()
	return true

func _legacy_wild_capture_count() -> int:
	var legacy_captures := caught_creatures.duplicate()
	for gifted_name in [starter, "Pikachu", PIKACHU1_SECRET_UNLOCK_NAME, PIKACHU2_SECRET_UNLOCK_NAME, "DC", "CD", "Mew", "Mewtwo"]:
		legacy_captures.erase(gifted_name)
	return legacy_captures.size()

func _remove_creature_from_team(source_team: Array[Dictionary], creature_name: String) -> Array[Dictionary]:
	var filtered: Array[Dictionary] = []
	for member in source_team:
		if str(member.get("name", "")) != creature_name:
			filtered.append(member)
	return filtered

func _normalize_defeated_legendaries(value: Variant) -> Array[String]:
	var normalized: Array[String] = []
	if not value is Array:
		return normalized
	for item in value:
		var candidate := str(item)
		for site in HIDDEN_LEGENDARY_SITES.values():
			if candidate == str(site["name"]) and not normalized.has(candidate):
				normalized.append(candidate)
				break
	return normalized

func _to_string_array(value: Variant) -> Array[String]:
	var result: Array[String] = []
	if value is Array:
		for item in value:
			result.append(str(item))
	return result

func _to_int_array(value: Variant) -> Array[int]:
	var result: Array[int] = []
	if value is Array:
		for item in value:
			result.append(int(item))
	return result

func _show_world(message := "") -> void:
	phase = "world"
	_play_background_music(false)
	status_text = message
	# Pixel Core remaster: el mensaje del mundo se muestra completo en dos líneas.
	# Acorta solo la presentación (el texto guardado en status_text no cambia su sentido).
	if status_text == "El Profesor te entrega la Pokédex. Habla con él para recibir tu primera misión.":
		status_text = "El Profesor te entrega la Pokédex. Habla con él para tu misión."
	elif status_text == "El Centro recuperó a tu equipo. Perdiste 10 monedas; puedes volver a intentarlo.":
		status_text = "Equipo recuperado. Perdiste 10 monedas."
	for direction in world_touch_directions:
		world_touch_directions[direction] = false
	_clear_ui()
	_build_world()
	mission_label = _label("", Vector2(8, 2), Vector2(214, 14), 7, Color("#fff4d3"))
	zone_label = _label("", Vector2(226, 2), Vector2(86, 14), 7, Color("#ffe19a"))
	zone_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	var hud := _label("Equipo %d/6   $%d   P %d   B %d" % [team.size(), inventory["Monedas"], inventory["Pociones"], inventory["Pokébolas"]], Vector2(8, 20), Vector2(220, 12), 6, Color("#f4e9c9"))
	hud.name = "InventoryHUD"
	party_label = hud
	var message_panel := ColorRect.new()
	message_panel.position = Vector2(76, 146)
	message_panel.size = Vector2(160, 32)
	message_panel.color = Color("#101b2b", 0.94)
	ui_parent.add_child(message_panel)
	message_label = _label(status_text, Vector2(80, 148), Vector2(152, 28), 6)
	message_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_world_touch_controls()
	var bag_button := _button("Bolsa", Vector2(224, 115), Vector2(50, 31), _show_inventory, 6)
	bag_button.size = Vector2(50, 31)
	var dex_button := _button("Dex", Vector2(278, 115), Vector2(38, 31), _show_pokedex, 6)
	dex_button.size = Vector2(38, 31)
	var interact_button := _button("Interactuar", Vector2(238, 149), Vector2(78, 31), _interact, 6)
	interact_button.size = Vector2(78, 31)
	_update_world_hud()
	_save_game()

func _build_world() -> void:
	_clear_world()
	current_zone = ZONES[zone_index]
	current_map_grass.clear()
	world_npcs.clear()
	var background_path: String = ZONE_BACKGROUND_PATHS[zone_index]
	if ResourceLoader.exists(background_path):
		var background_texture := load(background_path) as Texture2D
		if background_texture != null:
			var background := Sprite2D.new()
			background.texture = background_texture
			background.position = VIEW_SIZE / 2.0
			background.centered = true
			background.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
			background.z_index = -100
			world_parent.add_child(background)
		else:
			_add_zone_color_fallback()
	else:
		_add_zone_color_fallback()
	var path := ColorRect.new()
	path.color = PATH_COLORS[zone_index]
	path.position = Vector2(0, 88)
	path.size = Vector2(320, 24)
	world_parent.add_child(path)
	var north_path := ColorRect.new()
	north_path.color = Color(PATH_COLORS[zone_index], 0.62)
	north_path.position = Vector2(150, 28)
	north_path.size = Vector2(18, 70)
	world_parent.add_child(north_path)
	_add_grass(Vector2(24, 39), Vector2(62, 30))
	_add_grass(Vector2(83, 126), Vector2(67, 25))
	_add_grass(Vector2(231, 122), Vector2(65, 27))
	_add_npc("Centro", "Centro", Vector2(48, 101), Color("#e86b74"))
	_add_npc("Tienda", "Tienda", Vector2(275, 101), Color("#e0b353"))
	if zone_index == 0:
		_add_npc("Profesor", "Profesor DC", Vector2(240, 67), Color("#f1d38a"))
	else:
		_add_npc("Guia", _zone_guide_name(), Vector2(242, 68), Color("#e4d29a"))
	if zone_index == 1:
		_add_npc("Angel", "Ángel", Vector2(151, 77), CHARACTER_DATA["Ángel"]["color"])
	elif zone_index == 2:
		_add_npc("Ailen", "Ailen", Vector2(155, 77), CHARACTER_DATA["Ailen"]["color"])
	elif zone_index == 4:
		_add_npc("GuardianAgua", "Guardián", Vector2(153, 77), Color("#76d2ce"))
	elif zone_index == 6:
		_add_npc("GuardianGris", "Guardián", Vector2(153, 77), Color("#baabbc"))
	elif zone_index == 8:
		_add_npc("Adrian", "Adrián", Vector2(153, 77), CHARACTER_DATA["Adrián"]["color"])
	elif zone_index == 9:
		_add_npc("SombraFinal", "Equipo Sombra", Vector2(153, 77), Color("#6c4d7a"))
	if zone_index >= 0 and zone_index < WORLD_RIVALS.size():
		_add_world_rival(WORLD_RIVALS[zone_index])
	if postgame_unlocked and HIDDEN_LEGENDARY_SITES.has(zone_index):
		var site: Dictionary = HIDDEN_LEGENDARY_SITES[zone_index]
		_add_npc("LegendarySite" + str(zone_index), "✦ " + str(site["title"]), site["position"], site["color"])
	if zone_index < ZONES.size() - 1:
		_label_world("SALIDA →", Vector2(274, 79), 7, Color("#fff4d3"))
	if zone_index > 0:
		_label_world("← PUEBLO", Vector2(4, 79), 7, Color("#fff4d3"))
	var pickup_pos := _pickup_position()
	if not collected_zone_items.has(zone_index):
		var item := ColorRect.new()
		item.name = "ObjetoMision"
		item.color = Color("#f6d15e")
		item.position = pickup_pos - Vector2(4, 4)
		item.size = Vector2(8, 8)
		world_parent.add_child(item)
		_label_world("✦", pickup_pos + Vector2(-4, -11), 7, Color("#fff0a1"))
	player = Sprite2D.new()
	player.texture = load(str(CHARACTER_DATA[selected_character]["map"]))
	player.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	player.centered = true
	var art_size: Vector2 = player.texture.get_size()
	player.scale = Vector2.ONE * (38.0 / maxf(1.0, art_size.y))
	player.position = player_position + Vector2(0, -8)
	player.z_index = 10
	world_parent.add_child(player)
	_label_world(selected_character, player_position + Vector2(-15, -29), 6, Color("#fff7df"))

func _add_zone_color_fallback() -> void:
	var background := ColorRect.new()
	background.color = ZONE_COLORS[zone_index]
	background.size = VIEW_SIZE
	world_parent.add_child(background)

func _label_world(text: String, pos: Vector2, font_size: int, color: Color) -> void:
	var label := Label.new()
	label.text = text
	label.position = pos
	label.size = Vector2(100, 14)
	label.add_theme_font_size_override("font_size", maxi(font_size, 6))
	label.add_theme_color_override("font_color", color)
	label.add_theme_color_override("font_shadow_color", Color("#17202b"))
	label.add_theme_constant_override("shadow_offset_x", 1)
	label.add_theme_constant_override("shadow_offset_y", 1)
	label.clip_text = true
	world_parent.add_child(label)

func _add_scenery() -> void:
	var tree_color := Color("#34734c") if zone_index < 3 else Color("#477058")
	if zone_index >= 6:
		tree_color = Color("#5f5c68")
	var tree_positions := [Vector2(12, 28), Vector2(54, 73), Vector2(103, 31), Vector2(198, 38), Vector2(301, 38), Vector2(303, 132)]
	for i in range(tree_positions.size()):
		var tree := ColorRect.new()
		tree.color = tree_color.lightened(0.06 if i % 2 == 0 else 0.0)
		tree.position = tree_positions[i]
		tree.size = Vector2(12, 18)
		tree.z_index = 2
		world_parent.add_child(tree)
	if zone_index == 0:
		var house := ColorRect.new()
		house.color = Color("#d16e58")
		house.position = Vector2(220, 38)
		house.size = Vector2(47, 31)
		house.z_index = 1
		world_parent.add_child(house)
		var roof := ColorRect.new()
		roof.color = Color("#793e49")
		roof.position = Vector2(214, 31)
		roof.size = Vector2(59, 9)
		world_parent.add_child(roof)
	elif zone_index == 4:
		var water := ColorRect.new()
		water.color = Color("#448eaa")
		water.position = Vector2(115, 44)
		water.size = Vector2(90, 15)
		world_parent.add_child(water)
	elif zone_index == 9:
		var peak := ColorRect.new()
		peak.color = Color("#d3e2e5")
		peak.position = Vector2(132, 33)
		peak.size = Vector2(53, 24)
		world_parent.add_child(peak)

func _add_grass(pos: Vector2, size: Vector2) -> void:
	var grass := ColorRect.new()
	grass.color = Color("#387b4b") if zone_index < 6 else Color("#557461")
	grass.position = pos
	grass.size = size
	grass.z_index = 3
	world_parent.add_child(grass)
	for i in range(4):
		var blade := ColorRect.new()
		blade.color = Color("#82b965", 0.62)
		blade.position = pos + Vector2(6 + i * (size.x - 12) / 4.0, 7 + (i % 2) * 9)
		blade.size = Vector2(2, 7)
		blade.z_index = 4
		world_parent.add_child(blade)
	current_map_grass.append(Rect2(pos, size))

func _add_npc(id: String, title: String, pos: Vector2, color: Color) -> void:
	var npc := ColorRect.new()
	npc.name = "NPC_" + id
	npc.color = color
	npc.position = pos
	npc.size = Vector2(10, 13)
	npc.z_index = 8
	world_parent.add_child(npc)
	_label_world(title, pos + Vector2(-11, -12), 6, Color("#fff4d7"))
	world_npcs.append({"id": id, "title": title, "position": pos})

func _add_world_rival(profile: Dictionary) -> void:
	var rival_name := str(profile["name"])
	var gender := str(profile["gender"])
	var rival_pos: Vector2 = profile["position"]
	var rival_sprite := Sprite2D.new()
	rival_sprite.name = "WorldRival_%02d" % zone_index
	rival_sprite.texture = _make_rival_texture(gender, profile["shirt"])
	rival_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	rival_sprite.position = rival_pos
	rival_sprite.z_index = 9
	world_parent.add_child(rival_sprite)
	var marker := "✓" if beaten_rivals.has(rival_name) else "★"
	var label_color := Color("#c9f0c9") if beaten_rivals.has(rival_name) else Color("#fff4d7")
	_label_world("%s %s" % [marker, rival_name], rival_pos + Vector2(-25, -18), 6, label_color)
	world_npcs.append({"id": "WorldRival", "title": rival_name, "position": rival_pos})

func _make_rival_texture(gender: String, shirt_color: Color) -> Texture2D:
	var image := Image.create(16, 24, false, Image.FORMAT_RGBA8)
	image.fill(Color.TRANSPARENT)
	var hair_color := Color("#49334f") if gender == "Mujer" else Color("#293a50")
	var skin_color := Color("#f1c79e")
	var eye_color := Color("#263342")
	var pants_color := Color("#39495f")
	image.fill_rect(Rect2i(4, 1, 8, 3), hair_color)
	if gender == "Mujer":
		image.fill_rect(Rect2i(3, 3, 2, 10), hair_color)
		image.fill_rect(Rect2i(11, 3, 2, 10), hair_color)
	image.fill_rect(Rect2i(5, 3, 6, 5), skin_color)
	image.fill_rect(Rect2i(6, 5, 1, 1), eye_color)
	image.fill_rect(Rect2i(9, 5, 1, 1), eye_color)
	image.fill_rect(Rect2i(4, 8, 8, 7), shirt_color)
	image.fill_rect(Rect2i(6, 9, 4, 1), shirt_color.lightened(0.3))
	if gender == "Mujer":
		image.fill_rect(Rect2i(4, 15, 8, 4), shirt_color.darkened(0.12))
		image.fill_rect(Rect2i(5, 19, 2, 3), pants_color)
		image.fill_rect(Rect2i(9, 19, 2, 3), pants_color)
	else:
		image.fill_rect(Rect2i(4, 15, 8, 6), pants_color)
	image.fill_rect(Rect2i(4, 22, 4, 1), hair_color)
	image.fill_rect(Rect2i(9, 22, 4, 1), hair_color)
	return ImageTexture.create_from_image(image)

func _zone_guide_name() -> String:
	var names := ["", "Guía de Ruta", "Guardabosques", "Cuidadora", "Pescador", "Mensajero", "Arqueóloga", "Montañista", "Explorador", "Vigía"]
	return names[zone_index]

func _pickup_position() -> Vector2:
	return Vector2(112 + (zone_index % 3) * 18, 56 + (zone_index % 2) * 22)

func _in_grass() -> bool:
	for patch in current_map_grass:
		if patch.has_point(player_position):
			return true
	return false

func _update_world_hud() -> void:
	if phase != "world":
		return
	if mission_label:
		mission_label.text = "MISIÓN %02d/%02d · %s" % [min(mission_index + 1, TOTAL_MAIN_MISSIONS), TOTAL_MAIN_MISSIONS, MISSIONS[mission_index]]
	if zone_label:
		zone_label.text = current_zone
	if party_label:
		party_label.text = "Equipo %d/6   $%d   P %d   B %d" % [team.size(), inventory["Monedas"], inventory["Pociones"], inventory["Pokébolas"]]

func _complete_mission(index: int) -> void:
	if index < 0 or index >= MISSIONS.size() or completed_mission_ids.has(index):
		return
	completed_mission_ids.append(index)
	completed_mission_ids.sort()
	mission_index = 0
	while mission_index < MISSIONS.size() and completed_mission_ids.has(mission_index):
		mission_index += 1
	mission_index = clampi(mission_index, 0, MISSIONS.size() - 1)
	_save_game()

func _complete_zone_event(event_name: String) -> void:
	var rows: Array = ZONE_EVENTS.get(event_name, [])
	if zone_index >= 0 and zone_index < rows.size():
		_complete_mission(int(rows[zone_index]))

func _try_next_zone() -> void:
	if zone_index >= ZONES.size() - 1:
		player_position.x = WORLD_RECT.end.x - 18.0
		_set_message("La Cima del Cielo no tiene otra salida. Busca al Equipo Sombra.")
		return
	var destination := zone_index + 1
	var required: int = ZONE_REQUIREMENTS[destination]
	if team.size() < required:
		player_position.x = WORLD_RECT.end.x - 18.0
		_set_message("El camino está bloqueado. Tu equipo necesita %d criaturas." % required)
		return
	if destination == 2 and not beaten_rivals.has("Ángel"):
		player_position.x = WORLD_RECT.end.x - 18.0
		_set_message("Ángel espera en Ruta 1. Supera su reto para abrir el Bosque Verde.")
		return
	if destination == 3 and not beaten_rivals.has("Ailen"):
		player_position.x = WORLD_RECT.end.x - 18.0
		_set_message("Ailen te espera en el Bosque Verde. Gana su reto para avanzar.")
		return
	if destination == 9 and not beaten_rivals.has("Adrián"):
		player_position.x = WORLD_RECT.end.x - 18.0
		_set_message("Adrián custodia la entrada a la Cima. Supera su reto primero.")
		return
	zone_index = destination
	unlocked_zones = maxi(unlocked_zones, zone_index + 1)
	player_position = Vector2(20, 105)
	encounter_counter = 0
	_complete_zone_event("enter")
	_show_world("Llegaste a %s. Explora la hierba y busca a los personajes." % ZONES[zone_index])

func _try_previous_zone() -> void:
	if zone_index <= 0:
		return
	zone_index -= 1
	current_zone = ZONES[zone_index]
	player_position = Vector2(WORLD_RECT.end.x - 18.0, 105)
	encounter_counter = 0
	_show_world("Volviste a %s. Sigue hacia el oeste para regresar al Profesor DC." % current_zone)

func _set_message(text: String) -> void:
	status_text = text
	if is_instance_valid(message_label):
		message_label.text = text

func _world_touch_controls() -> void:
	_world_direction_button("▲", Vector2(26, 111), "up")
	_world_direction_button("◀", Vector2(2, 144), "left")
	_world_direction_button("▼", Vector2(26, 144), "down")
	_world_direction_button("▶", Vector2(50, 144), "right")

func _world_direction_button(text: String, pos: Vector2, direction: String) -> void:
	var button := Button.new()
	button.text = text
	button.position = pos
	button.size = Vector2(24, 24)
	button.focus_mode = Control.FOCUS_NONE
	button.add_theme_font_size_override("font_size", 9)
	button.add_theme_color_override("font_color", Color("#fff4d3"))
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#223948", 0.88)
	style.border_color = Color("#a8c1c5", 0.75)
	style.content_margin_left = 0.0
	style.content_margin_right = 0.0
	style.content_margin_top = 0.0
	style.content_margin_bottom = 0.0
	style.set_border_width_all(1)
	style.set_corner_radius_all(3)
	button.add_theme_stylebox_override("normal", style)
	button.add_theme_stylebox_override("hover", style)
	button.add_theme_stylebox_override("pressed", style)
	button.modulate = Color(1.0, 1.0, 1.0, 0.88)
	button.button_down.connect(_play_ui_click)
	button.button_down.connect(Callable(self, "_set_world_touch_direction").bind(direction, true))
	button.button_up.connect(Callable(self, "_set_world_touch_direction").bind(direction, false))
	ui_parent.add_child(button)
	button.size = Vector2(24, 24)

func _set_world_touch_direction(direction: String, pressed: bool) -> void:
	world_touch_directions[direction] = pressed

func _interact() -> void:
	if phase != "world":
		return
	var nearest: Dictionary = {}
	var nearest_distance := 999.0
	for npc in world_npcs:
		var distance: float = player_position.distance_to(npc["position"])
		if distance < nearest_distance:
			nearest_distance = distance
			nearest = npc
	if not nearest.is_empty() and nearest_distance <= 25.0:
		_interact_with_npc(str(nearest["id"]))
		return
	if not collected_zone_items.has(zone_index) and player_position.distance_to(_pickup_position()) <= 16.0:
		_collect_zone_item()
		return
	if player_position.x >= 278.0:
		_try_next_zone()
		return
	_set_message("No hay nadie cerca. Busca a los personajes marcados o explora la hierba.")

func _interact_with_npc(id: String) -> void:
	if id.begins_with("LegendarySite"):
		_start_hidden_legendary(int(id.substr("LegendarySite".length())))
		_save_game()
		return
	match id:
		"Profesor":
			_complete_mission(2)
			_ask_professor_about_secret()
		"Centro":
			for creature in team:
				creature["hp"] = creature["max_hp"]
			inventory["Pociones"] = maxi(int(inventory["Pociones"]), 2)
			_save_game()
			_set_message("Centro de Criaturas: equipo recuperado y dos Pociones de cortesía.")
		"Tienda":
			_show_shop()
		"Guia":
			_complete_zone_event("talk")
			_set_message("%s: el camino del este se abre al reunir el equipo necesario." % _zone_guide_name())
		"WorldRival":
			_challenge_world_rival()
		"Angel":
			_start_named_rival("Ángel")
		"Ailen":
			_start_named_rival("Ailen")
		"Adrian":
			_start_named_rival("Adrián")
		"GuardianAgua":
			_start_named_rival("Guardián del Agua")
		"GuardianGris":
			_start_named_rival("Guardián Gris")
		"SombraFinal":
			if beaten_rivals.has("Adrián") and team.size() >= 6:
				_start_final_battle()
			else:
				_set_message("Equipo Sombra bloquea la cima. Reúne seis criaturas y supera el reto de Adrián.")
	_save_game()
	_update_world_hud()

func _ask_professor_about_secret() -> void:
	if not _secret_creatures_not_in_team().is_empty():
		_show_legendary_swap_menu()
		return
	_show_professor_code_entry()

func _show_professor_code_entry() -> void:
	phase = "professor_code"
	_clear_ui()
	var bg := ColorRect.new()
	bg.color = Color("#172638")
	bg.size = VIEW_SIZE
	ui_parent.add_child(bg)
	_label("PROFESOR DC", Vector2(0, 12), Vector2(320, 22), 14, Color("#f2bd51")).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	# Dos líneas completas (h=24 con fs7 recortaba la 2ª): intro en y38 h24,
	# hint dorado en y64; el input empieza en y80 sin solape.
	_label("El Profesor te escucha en silencio.\nPuedes escribir una clave o volver cuando quieras.", Vector2(20, 38), Vector2(280, 24), 6, Color("#d9e6e8"))
	_label("Pregúntale a tu tío por las claves.", Vector2(20, 65), Vector2(280, 11), 7, Color("#f2bd51")).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	professor_code_input = LineEdit.new()
	professor_code_input.position = Vector2(30, 80)
	professor_code_input.size = Vector2(260, 23)
	professor_code_input.placeholder_text = "Escribe aquí"
	professor_code_input.virtual_keyboard_enabled = true
	professor_code_input.clear_button_enabled = true
	professor_code_input.add_theme_font_size_override("font_size", 9)
	ui_parent.add_child(professor_code_input)
	professor_code_feedback = _label("", Vector2(18, 106), Vector2(284, 20), 6, Color("#ffb6a8"))
	professor_code_feedback.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_button("Enviar", Vector2(66, 130), Vector2(88, 22), _redeem_professor_code, 8)
	_button("Volver", Vector2(166, 130), Vector2(88, 22), _return_to_world, 8)
	_label("Puedes retirarte y regresar más tarde.", Vector2(12, 162), Vector2(296, 12), 6, Color("#b6c5ce")).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	professor_code_input.text_submitted.connect(func(_submitted: String) -> void: _redeem_professor_code())
	professor_code_input.grab_focus()

func _redeem_professor_code() -> void:
	if not is_instance_valid(professor_code_input):
		return
	var submitted := professor_code_input.text.strip_edges().to_lower()
	while submitted.contains("  "):
		submitted = submitted.replace("  ", " ")
	if _is_recognized_secret_input(submitted):
		failed_secret_attempts = 0
	if DRIVE_LEGENDARY_CODES.has(submitted):
		_unlock_drive_legendary(str(DRIVE_LEGENDARY_CODES[submitted]))
		return
	if submitted == PIKACHU2_SECRET_CODE:
		_unlock_pikachu_variant(PIKACHU2_SECRET_UNLOCK_NAME)
		return
	if submitted == PIKACHU_SECRET_CODE:
		if wild_capture_count < PIKACHU_CAPTURE_REQUIREMENT:
			professor_code_feedback.text = "Primero captura tres Pokémon salvajes con Pokébolas."
			professor_code_input.grab_focus()
			return
		pikachu_unlocked = true
		if not seen_creatures.has("Pikachu"):
			seen_creatures.append("Pikachu")
		_save_game()
		if _team_contains("Pikachu"):
			_show_world("Pikachu ya forma parte de tu equipo.")
		elif team.size() < 6:
			_add_pikachu_to_team()
		else:
			_show_pikachu_swap_menu()
		return
	if submitted == DC_SECRET_CODE:
		dc_unlocked = true
		if not seen_creatures.has("DC"):
			seen_creatures.append("DC")
		_save_game()
		if _team_contains("DC"):
			_show_world("DC ya forma parte de tu equipo.")
		elif team.size() < 6:
			_add_dc_to_team()
		else:
			_show_dc_swap_menu()
		return
	if submitted == CD_SECRET_CODE:
		cd_unlocked = true
		if not seen_creatures.has("CD"):
			seen_creatures.append("CD")
		_save_game()
		if _team_contains("CD"):
			_show_world("CD ya forma parte de tu equipo.")
		elif team.size() < 6:
			_add_cd_to_team()
		else:
			_show_cd_swap_menu()
		return
	if submitted == AILEN_MEW_SECRET_CODE and selected_character == "Ailen":
		if battle_wins < SECRET_BATTLE_REQUIREMENT:
			professor_code_feedback.text = "Aún necesitas ganar veinte batallas."
			professor_code_input.grab_focus()
			return
		_unlock_secret_creature("Mew")
		return
	if submitted == ADRIAN_MEWTWO_SECRET_CODE and selected_character == "Adrián":
		if battle_wins < SECRET_BATTLE_REQUIREMENT:
			professor_code_feedback.text = "Aún necesitas ganar veinte batallas."
			professor_code_input.grab_focus()
			return
		_unlock_secret_creature("Mewtwo")
		return
	failed_secret_attempts += 1
	if failed_secret_attempts >= FAILED_SECRET_UNLOCK_LIMIT:
		_unlock_pikachu_variant(PIKACHU1_SECRET_UNLOCK_NAME)
		professor_code_feedback.text = "¡Tres intentos fallidos! Una variante secreta de Pikachu se ha desbloqueado para todos."
	else:
		professor_code_feedback.text = "El Profesor no puede validar la respuesta. Sigue intentando: aún no alcanzas el límite de fallos."
	professor_code_input.grab_focus()
	_save_game()

func _is_recognized_secret_input(submitted: String) -> bool:
	return DRIVE_LEGENDARY_CODES.has(submitted) or submitted in [
		PIKACHU_SECRET_CODE, PIKACHU2_SECRET_CODE, DC_SECRET_CODE, CD_SECRET_CODE,
		AILEN_MEW_SECRET_CODE, ADRIAN_MEWTWO_SECRET_CODE
	]

func _unlock_pikachu_variant(variant_name: String) -> void:
	if variant_name == PIKACHU1_SECRET_UNLOCK_NAME:
		pikachu1_unlocked = true
	elif variant_name == PIKACHU2_SECRET_UNLOCK_NAME:
		pikachu2_unlocked = true
	else:
		return
	pikachu_unlocked = true
	failed_secret_attempts = 0
	if not seen_creatures.has(variant_name):
		seen_creatures.append(variant_name)
	_save_game()
	if _team_contains(variant_name):
		_show_world("%s ya forma parte de tu equipo." % variant_name)
	elif team.size() < 6:
		team.append(_make_creature_with_sprite(variant_name, "Eléctrico", "Impactrueno", "Ataque rápido", 8, 94))
		_mark_captured_seen(variant_name)
		_save_game()
		_show_world("¡%s se unió a tu equipo!" % variant_name)
	else:
		_show_pikachu_swap_menu()

func _unlock_secret_creature(creature_name: String) -> void:
	if creature_name == "Mew" and selected_character == "Ailen":
		mew_unlocked = true
	elif creature_name == "Mewtwo" and selected_character == "Adrián":
		mewtwo_unlocked = true
	else:
		return
	var already_in_team := _team_contains(creature_name)
	if not seen_creatures.has(creature_name):
		seen_creatures.append(creature_name)
		var missing := _secret_creatures_not_in_team()
		while team.size() < 6 and not missing.is_empty():
			var incoming_name: String = missing.pop_front()
			var creature := _make_secret_creature(incoming_name)
			team.append(creature)
			_mark_captured_seen(incoming_name)
		_save_game()
	if not _secret_creatures_not_in_team().is_empty():
		_show_legendary_swap_menu()
	elif already_in_team:
		_show_world("%s ya forma parte de tu equipo." % creature_name)
	else:
		_show_world("¡%s se unió a tu equipo!" % creature_name)

func _unlock_drive_legendary(creature_name: String) -> void:
	if not DRIVE_LEGENDARY_NAMES.has(creature_name):
		return
	if not drive_legendaries_unlocked.has(creature_name):
		drive_legendaries_unlocked.append(creature_name)
	if not seen_creatures.has(creature_name):
		seen_creatures.append(creature_name)
	if _team_contains(creature_name):
		_save_game()
		_show_world("%s ya forma parte de tu equipo." % creature_name)
		return
	if team.size() < 6:
		team.append(_make_secret_creature(creature_name))
		_mark_captured_seen(creature_name)
		_save_game()
		_show_world("¡%s se unió a tu equipo!" % creature_name)
	else:
		_save_game()
		_show_legendary_swap_menu(creature_name)

func _secret_creatures_not_in_team() -> Array[String]:
	var missing: Array[String] = []
	var eligible_name := ""
	if selected_character == "Ailen" and mew_unlocked:
		eligible_name = "Mew"
	elif selected_character == "Adrián" and mewtwo_unlocked:
		eligible_name = "Mewtwo"
	if not eligible_name.is_empty() and not _team_contains(eligible_name):
		missing.append(eligible_name)
	for legendary_name in drive_legendaries_unlocked:
		if not _team_contains(legendary_name) and not missing.has(legendary_name):
			missing.append(legendary_name)
	return missing

func _make_secret_creature(creature_name: String) -> Dictionary:
	match creature_name:
		"Mew":
			return _make_creature_with_sprite("Mew", "Psíquico", "Eco mental", "Esfera psíquica", 14, -1)
		"Mewtwo":
			return _make_creature_with_sprite("Mewtwo", "Psíquico", "Pulso psíquico", "Onda mental", 15, -1)
		"Zeraora":
			return _make_creature_with_sprite("Zeraora", "Eléctrico", "Puño plasma", "Rayo cruzado", 16, -1)
		"Charizard":
			return _make_creature_with_sprite("Charizard", "Fuego", "Lanzallamas", "Garra dragón", 15, -1)
		"Ho-Oh":
			return _make_creature_with_sprite("Ho-Oh", "Fuego", "Llama sagrada", "Viento sagrado", 17, -1)
		"Mewtwo (variante)":
			return _make_creature_with_sprite("Mewtwo (variante)", "Psíquico", "Pulso psíquico", "Esfera mental", 15, -1)
	return {}

func _show_legendary_swap_menu(target_name: String = "") -> void:
	var missing := _secret_creatures_not_in_team()
	secret_swap_target = target_name
	if not target_name.is_empty() and not missing.has(target_name):
		missing.append(target_name)
	if missing.is_empty():
		_show_world("No hay ningún compañero pendiente de intercambio.")
		return
	var displayed_name := target_name if not target_name.is_empty() else missing[0]
	phase = "legendary_swap"
	_clear_ui()
	var bg := ColorRect.new()
	bg.color = Color("#152236")
	bg.size = VIEW_SIZE
	ui_parent.add_child(bg)
	_label("EQUIPO COMPLETO", Vector2(0, 7), Vector2(320, 18), 13, Color("#f2bd51")).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_label("Elige a quién cambiar por %s:" % displayed_name, Vector2(15, 25), Vector2(290, 14), 7, Color("#d9e6e8"))
	for i in range(team.size()):
		var member: Dictionary = team[i]
		var row := "%s · Nv.%d · %d/%d PS" % [member.get("name", "Criatura"), member.get("level", 1), member.get("hp", 0), member.get("max_hp", 1)]
		_button(row, Vector2(17, 41 + i * 17), Vector2(286, 15), Callable(self, "_replace_with_secret_creature").bind(i), 6)
	_button("Otra clave", Vector2(47, 151), Vector2(104, 19), _show_professor_code_entry, 7)
	_button("Volver", Vector2(169, 151), Vector2(104, 19), _return_to_world, 7)

func _replace_with_secret_creature(index: int) -> void:
	var missing := _secret_creatures_not_in_team()
	var incoming_name := secret_swap_target
	if incoming_name.is_empty() and not missing.is_empty():
		incoming_name = missing[0]
	if index < 0 or index >= team.size() or not missing.has(incoming_name):
		return
	team[index] = _make_secret_creature(incoming_name)
	active_index = index
	secret_swap_target = ""
	_mark_captured_seen(incoming_name)
	_save_game()
	var remaining := _secret_creatures_not_in_team()
	if not remaining.is_empty():
		_show_legendary_swap_menu(remaining[0])
	else:
		_show_world("¡%s se unió a tu equipo!" % incoming_name)

func _team_contains(creature_name: String) -> bool:
	for member in team:
		if str(member.get("name", "")) == creature_name:
			return true
	return false

func _add_dc_to_team() -> void:
	if _team_contains("DC") or team.size() >= 6:
		return
	team.append(_make_creature_with_sprite("DC", "Dragón", "Llama azul", "Garra oscura", 12, -1))
	_mark_captured_seen("DC")
	_save_game()
	_show_world("¡DC se unió a tu equipo! Ya puedes usarlo en las batallas.")

func _show_dc_swap_menu() -> void:
	phase = "dc_swap"
	_clear_ui()
	var bg := ColorRect.new()
	bg.color = Color("#152236")
	bg.size = VIEW_SIZE
	ui_parent.add_child(bg)
	_label("EQUIPO COMPLETO", Vector2(0, 7), Vector2(320, 18), 13, Color("#f2bd51")).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_label("Elige a quién cambiar por DC:", Vector2(15, 25), Vector2(290, 14), 7, Color("#d9e6e8"))
	for i in range(team.size()):
		var member: Dictionary = team[i]
		var row := "%s · Nv.%d · %d/%d PS" % [member.get("name", "Criatura"), member.get("level", 1), member.get("hp", 0), member.get("max_hp", 1)]
		_button(row, Vector2(17, 41 + i * 17), Vector2(286, 15), Callable(self, "_replace_with_dc").bind(i), 6)
	_button("Cancelar", Vector2(104, 151), Vector2(112, 19), _return_to_world, 7)

func _replace_with_dc(index: int) -> void:
	if index < 0 or index >= team.size() or not dc_unlocked:
		return
	var replaced_name := str(team[index].get("name", "Criatura"))
	team[index] = _make_creature_with_sprite("DC", "Dragón", "Llama azul", "Garra oscura", 12, -1)
	active_index = index
	_mark_captured_seen("DC")
	_save_game()
	_show_world("DC se unió al equipo en lugar de %s. Ya puedes usarlo en las batallas." % replaced_name)

func _add_cd_to_team() -> void:
	if _team_contains("CD") or team.size() >= 6:
		return
	team.append(_make_creature_with_sprite("CD", "Acero", "Filo lunar", "Golpe celestial", 12, -1))
	_mark_captured_seen("CD")
	_save_game()
	_show_world("¡CD se unió a tu equipo! Ya puedes usarlo en las batallas.")

func _show_cd_swap_menu() -> void:
	phase = "cd_swap"
	_clear_ui()
	var bg := ColorRect.new()
	bg.color = Color("#152236")
	bg.size = VIEW_SIZE
	ui_parent.add_child(bg)
	_label("EQUIPO COMPLETO", Vector2(0, 7), Vector2(320, 18), 13, Color("#f2bd51")).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_label("Elige a quién cambiar por CD:", Vector2(15, 25), Vector2(290, 14), 7, Color("#d9e6e8"))
	for i in range(team.size()):
		var member: Dictionary = team[i]
		var row := "%s · Nv.%d · %d/%d PS" % [member.get("name", "Criatura"), member.get("level", 1), member.get("hp", 0), member.get("max_hp", 1)]
		_button(row, Vector2(17, 41 + i * 17), Vector2(286, 15), Callable(self, "_replace_with_cd").bind(i), 6)
	_button("Cancelar", Vector2(104, 151), Vector2(112, 19), _return_to_world, 7)

func _replace_with_cd(index: int) -> void:
	if index < 0 or index >= team.size() or not cd_unlocked:
		return
	var replaced_name := str(team[index].get("name", "Criatura"))
	team[index] = _make_creature_with_sprite("CD", "Acero", "Filo lunar", "Golpe celestial", 12, -1)
	active_index = index
	_mark_captured_seen("CD")
	_save_game()
	_show_world("CD se unió al equipo en lugar de %s. Ya puedes usarlo en las batallas." % replaced_name)

func _add_pikachu_to_team() -> void:
	if _team_contains("Pikachu") or team.size() >= 6:
		return
	team.append(_make_creature_with_sprite("Pikachu", "Eléctrico", "Impactrueno", "Ataque rápido", 8, 94))
	_mark_captured_seen("Pikachu")
	_save_game()
	_show_world("¡Pikachu se unió a tu equipo! Puedes seleccionarlo desde Equipo.")

func _show_pikachu_swap_menu() -> void:
	phase = "pikachu_swap"
	_clear_ui()
	var bg := ColorRect.new()
	bg.color = Color("#152236")
	bg.size = VIEW_SIZE
	ui_parent.add_child(bg)
	_label("EQUIPO COMPLETO", Vector2(0, 7), Vector2(320, 18), 13, Color("#f2bd51")).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_label("Elige a quién cambiar por Pikachu:", Vector2(15, 25), Vector2(290, 14), 7, Color("#d9e6e8"))
	for i in range(team.size()):
		var member: Dictionary = team[i]
		var row := "%s · Nv.%d · %d/%d PS" % [member.get("name", "Criatura"), member.get("level", 1), member.get("hp", 0), member.get("max_hp", 1)]
		_button(row, Vector2(17, 41 + i * 17), Vector2(286, 15), Callable(self, "_replace_with_pikachu").bind(i), 6)
	_button("Cancelar", Vector2(104, 151), Vector2(112, 19), _return_to_world, 7)

func _replace_with_pikachu(index: int) -> void:
	if index < 0 or index >= team.size() or not pikachu_unlocked:
		return
	var replaced_name := str(team[index].get("name", "Criatura"))
	team[index] = _make_creature_with_sprite("Pikachu", "Eléctrico", "Impactrueno", "Ataque rápido", 8, 94)
	active_index = index
	_mark_captured_seen("Pikachu")
	_save_game()
	_show_world("Pikachu se unió al equipo en lugar de %s. Ya puedes usarlo en las batallas." % replaced_name)

func _collect_zone_item() -> void:
	collected_zone_items.append(zone_index)
	inventory["Monedas"] += 10 + zone_index * 2
	if zone_index % 2 == 0:
		inventory["Pociones"] += 1
	else:
		inventory["Pokébolas"] += 1
	_complete_zone_event("pickup")
	_save_game()
	_set_message("Encontraste un objeto de la misión. +monedas y una provisión.")
	_show_world(status_text)

func _start_legendary_battle() -> void:
	for site_zone_variant in HIDDEN_LEGENDARY_SITES.keys():
		var site_zone := int(site_zone_variant)
		var site: Dictionary = HIDDEN_LEGENDARY_SITES[site_zone]
		if not defeated_legendaries.has(str(site["name"])):
			_start_hidden_legendary(site_zone)
			return
	_set_message("Ya completaste todos los desafíos legendarios disponibles.")

func _start_hidden_legendary(site_zone: int) -> void:
	if not postgame_unlocked:
		_set_message("Los santuarios ocultos reaccionarán después de la historia principal.")
		return
	if not HIDDEN_LEGENDARY_SITES.has(site_zone):
		_set_message("Aquí solo quedan ecos de una antigua batalla.")
		return
	var site: Dictionary = HIDDEN_LEGENDARY_SITES[site_zone]
	var legendary_name := str(site["name"])
	if defeated_legendaries.has(legendary_name):
		_set_message("Ya superaste el desafío de %s. Busca otro santuario oculto." % legendary_name)
		return
	var legendary_record: Dictionary = {}
	for record in creature_records:
		if str(record.get("name", "")) == legendary_name:
			legendary_record = record.duplicate(true)
			break
	if legendary_record.is_empty():
		_set_message("El santuario está vacío por ahora.")
		return
	current_rival = "Legendario:" + legendary_name
	encounter_kind = "legendary"
	enemy_profile = legendary_record
	_start_battle_state(16 + site_zone)

func _start_named_rival(rival_name: String) -> void:
	if beaten_rivals.has(rival_name):
		_set_message("Ya superaste el reto de %s. La ruta está despejada." % rival_name)
		return
	var requirement := 2
	if rival_name == "Ailen":
		requirement = 4
	elif rival_name == "Adrián":
		requirement = 6
	if team.size() < requirement:
		_set_message("%s espera un equipo de %d criaturas. Explora la hierba y captura más." % [rival_name, requirement])
		return
	current_rival = rival_name
	encounter_kind = "rival"
	var enemy_index := 0 if rival_name == "Ángel" else 1 if rival_name == "Ailen" else 2 if rival_name == "Adrián" else 3
	enemy_profile = enemy_records[enemy_index % enemy_records.size()].duplicate(true)
	enemy_profile["name"] = rival_name if rival_name.begins_with("Guardián") else "Compañero de " + rival_name
	_start_battle_state(5 + zone_index + team.size() / 2)

func _challenge_world_rival() -> void:
	if zone_index < 0 or zone_index >= WORLD_RIVALS.size():
		return
	var rival: Dictionary = WORLD_RIVALS[zone_index]
	var rival_name := str(rival["name"])
	if beaten_rivals.has(rival_name):
		_set_message("Ya superaste el desafío de %s. Puedes continuar explorando." % rival_name)
		return
	var pokemon_name := str(rival["pokemon"])
	var profile: Dictionary = {}
	for record in creature_records:
		if str(record.get("name", "")) == pokemon_name:
			profile = record.duplicate(true)
			break
	if profile.is_empty():
		_set_message("No se pudo preparar el desafío de %s." % rival_name)
		return
	current_rival = rival_name
	encounter_kind = "trainer"
	enemy_profile = profile
	enemy_profile["trainer_name"] = rival_name
	_set_message("%s, rival %s, te reta con %s." % [rival_name, str(rival["gender"]).to_lower(), pokemon_name])
	_start_battle_state(4 + zone_index)

func _start_final_battle() -> void:
	current_rival = "Equipo Sombra"
	encounter_kind = "final"
	enemy_profile = enemy_records[enemy_records.size() - 1].duplicate(true)
	enemy_profile["name"] = "Líder del Equipo Sombra"
	_start_battle_state(10)

func _start_wild_encounter() -> void:
	encounter_kind = "wild"
	var habitat: String = ZONES[zone_index]
	var candidates: Array[Dictionary] = []
	for record in creature_records:
		if str(record.get("name", "")) == "Pikachu" and not pikachu_unlocked:
			continue
		if str(record["habitat"]) == habitat and str(record["rarity"]) != "legendaria" and str(record["rarity"]) != "inicial":
			candidates.append(record)
	if candidates.is_empty():
		for record in creature_records:
			if str(record.get("name", "")) == "Pikachu" and not pikachu_unlocked:
				continue
			if str(record["rarity"]) != "legendaria" and str(record["rarity"]) != "inicial":
				candidates.append(record)
	enemy_profile = candidates[rng.randi_range(0, candidates.size() - 1)].duplicate(true)
	if not seen_creatures.has(str(enemy_profile["name"])):
		seen_creatures.append(str(enemy_profile["name"]))
	_complete_mission(2)
	_start_battle_state(3 + zone_index + rng.randi_range(0, 2))

func _start_battle_state(level: int) -> void:
	if team.is_empty():
		_show_world("No tienes criaturas en tu equipo.")
		return
	if int(team[active_index]["hp"]) <= 0:
		var next_alive := _first_healthy_creature()
		if next_alive < 0:
			_show_defeat("Todo tu equipo necesita descansar en el Centro de Criaturas.")
			return
		active_index = next_alive
	enemy_level = level
	phase = "battle"
	_play_background_music(true)
	_clear_ui()
	_clear_world()
	var arena_node := Node2D.new()
	arena_node.set_script(load("res://src/combat/arena_action_battle.gd"))
	world_parent.add_child(arena_node)
	battle_instance = arena_node
	battle_instance.connect("battle_finished", _on_action_battle_finished)
	var arena_path: String = "res://assets/graphics/arenas/" + str(ARENAS[zone_index % ARENAS.size()])
	var can_capture: bool = encounter_kind == "wild" and int(inventory["Pokébolas"]) > 0 and team.size() < 6
	if encounter_kind in ["rival", "trainer", "final"] and str(enemy_profile.get("trainer_name", "")).is_empty():
		enemy_profile["trainer_name"] = current_rival
	battle_instance.call("setup", team[active_index], enemy_profile, enemy_level, arena_path, encounter_kind == "wild", can_capture)

func _first_healthy_creature() -> int:
	for i in range(team.size()):
		if int(team[i]["hp"]) > 0:
			return i
	return -1

func _on_action_battle_finished(result: Dictionary) -> void:
	if is_instance_valid(battle_instance):
		battle_instance.queue_free()
	battle_instance = null
	var action := str(result.get("action", "escape"))
	match action:
		"capture":
			if encounter_kind != "wild":
				_show_world("Solo puedes capturar Pokémon salvajes después de vencerlos.")
				return
			if int(inventory["Pokébolas"]) <= 0 or team.size() >= 6:
				_show_world("No tienes una Pokébola o el equipo está completo.")
				return
			inventory["Pokébolas"] -= 1
			var attacks: Array = enemy_profile.get("attacks", [])
			var first_attack := "Ataque veloz"
			var second_attack := "Ataque especial"
			if attacks.size() >= 2:
				first_attack = str(attacks[0].get("name", first_attack))
				second_attack = str(attacks[1].get("name", second_attack))
			var name := str(enemy_profile.get("name", "Criatura"))
			team.append(_make_creature_with_sprite(name, str(enemy_profile.get("type", "Normal")), first_attack, second_attack, enemy_level, int(enemy_profile.get("sprite_index", -1))))
			_mark_captured_seen(name)
			wild_capture_count += 1
			battle_wins += 1
			inventory["Monedas"] += 10
			_play_sfx(CAPTURE_SFX_PATH, -5.0)
			_complete_zone_event("capture")
			_complete_mission(3)
			_save_game()
			_show_world("¡Capturaste a %s! Se unió al equipo y quedó registrada en la Pokédex." % name)
		"win":
			battle_wins += 1
			if encounter_kind == "wild":
				inventory["Monedas"] += 5 + enemy_level
				var active: Dictionary = team[active_index]
				active["xp"] = int(active.get("xp", 0)) + 10 + enemy_level
				if int(active["xp"]) >= int(active["level"]) * 12:
					active["xp"] = int(active["xp"]) - int(active["level"]) * 12
					active["level"] = int(active["level"]) + 1
					active["max_hp"] = int(active["max_hp"]) + 3
					active["hp"] = mini(int(active["max_hp"]), int(active["hp"]) + 3)
					_show_world("¡Victoria! %s subió al nivel %d." % [active["name"], active["level"]])
				else:
					_show_world("¡Victoria! Ganaste a %s y recibiste monedas." % enemy_profile.get("name", "la criatura"))
				_save_game()
				return
			if encounter_kind == "trainer":
				var trainer_reward := 12 + zone_index * 3
				inventory["Monedas"] += trainer_reward
				if not beaten_rivals.has(current_rival):
					beaten_rivals.append(current_rival)
				_save_game()
				_show_world("¡Venciste el desafío de %s! +%d monedas. Esta victoria cuenta para tu progreso." % [current_rival, trainer_reward])
				return
			inventory["Monedas"] += 30 + zone_index * 10
			if not beaten_rivals.has(current_rival):
				beaten_rivals.append(current_rival)
			_complete_mission(_rival_mission_index())
			if current_rival == "Equipo Sombra":
				_complete_mission(39)
				postgame_unlocked = true
				_save_game()
				_show_world("La historia principal terminó. Registra toda la Pokédex y busca el Santuario Legendario.")
				return
			if current_rival.begins_with("Legendario:"):
				var defeated_name := current_rival.trim_prefix("Legendario:")
				if not defeated_legendaries.has(defeated_name):
					defeated_legendaries.append(defeated_name)
				legendary_defeated = defeated_legendaries.size() >= HIDDEN_LEGENDARY_SITES.size()
				if legendary_defeated:
					_complete_mission(40)
					_complete_mission(41)
					_save_game()
					_show_ending()
				else:
					_save_game()
					_show_world("¡Venciste a %s! Santuarios completados: %d/%d. Aún quedan otros ocultos." % [defeated_name, defeated_legendaries.size(), HIDDEN_LEGENDARY_SITES.size()])
				return
			var reward_text := "¡Venciste a %s! Recibiste %d monedas." % [current_rival, 30 + zone_index * 10]
			if current_rival == "Ángel":
				unlocked_zones = maxi(unlocked_zones, 2)
				reward_text += " El Bosque Verde podrá abrirse con dos criaturas."
			elif current_rival == "Ailen":
				unlocked_zones = maxi(unlocked_zones, 3)
				reward_text += " El sendero hacia el bosque queda despejado."
			elif current_rival == "Adrián":
				unlocked_zones = maxi(unlocked_zones, ZONES.size() - 1)
				reward_text += " La entrada a la Cima del Cielo está abierta."
			elif current_rival.begins_with("Entrenador"):
				reward_text += " El entrenador te entrega una insignia de mundo."
			_save_game()
			_show_world(reward_text)
		"defeat":
			_show_defeat("Tu criatura se quedó sin energía. El Centro puede recuperarla.")
		"escape":
			_show_world("Te retiraste de la batalla. La criatura volvió a la hierba.")
	_save_game()

func _rival_mission_index() -> int:
	match current_rival:
		"Ángel":
			return 9
		"Ailen":
			return 14
		"Adrián":
			return 35
		"Guardián del Agua":
			return 23
		"Guardián Gris":
			return 29
		"Equipo Sombra":
			return 38
		_:
			return -1

func _show_defeat(message: String) -> void:
	phase = "defeat"
	_play_background_music(false)
	_clear_ui()
	var bg := ColorRect.new()
	bg.color = Color("#17202d")
	bg.size = VIEW_SIZE
	ui_parent.add_child(bg)
	_label("REPLIEGUE", Vector2(0, 24), Vector2(320, 25), 16, Color("#f2bd51")).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_label(message, Vector2(30, 66), Vector2(260, 48), 9).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_button("Volver al Centro", Vector2(75, 124), Vector2(170, 23), _recover_after_defeat, 8)
	_save_game()

func _recover_after_defeat() -> void:
	for creature in team:
		creature["hp"] = maxi(1, int(creature["max_hp"]) / 2)
	inventory["Monedas"] = maxi(0, int(inventory["Monedas"]) - 10)
	_save_game()
	_show_world("El Centro recuperó a tu equipo. Perdiste 10 monedas; puedes volver a intentarlo.")

func _show_ending() -> void:
	phase = "ending"
	_play_background_music(false)
	_clear_ui()
	var bg := ColorRect.new()
	bg.color = Color("#18263a")
	bg.size = VIEW_SIZE
	ui_parent.add_child(bg)
	var art := TextureRect.new()
	art.texture = load("res://assets/graphics/branding/poketgameportada.jpg")
	art.position = Vector2(194, 16)
	art.size = Vector2(110, 122)
	art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	ui_parent.add_child(art)
	art.size = Vector2(110, 122)
	# Pixel Core remaster: la ilustración queda en una franja superior que
	# termina en y=138; la fila de botones va debajo, sin pisarla. Ojo: NO
	# usar z_index negativo aquí, porque el ColorRect de fondo (opaco) la
	# taparía por completo. custom_minimum_size evita la expansión natural.
	art.custom_minimum_size = Vector2.ZERO
	_label("¡CAMPEÓN!", Vector2(12, 14), Vector2(174, 20), 15, Color("#f2bd51"))
	_label("Has protegido las piedras legendarias, vencido al Equipo Sombra y completado PoketGame.", Vector2(15, 40), Vector2(164, 50), 8)
	_label("Pokédex: %d/%d   Misiones: %d/%d" % [seen_creatures.size(), creature_records.size(), completed_mission_ids.size(), TOTAL_MAIN_MISSIONS], Vector2(14, 98), Vector2(175, 14), 7, Color("#d6e5e9"))
	_button("Seguir explorando", Vector2(16, 150), Vector2(154, 21), _show_world, 7)
	_button("Título", Vector2(176, 150), Vector2(68, 21), _show_title, 7)
	_button("Nueva", Vector2(246, 150), Vector2(65, 21), _show_selection, 7)
	_save_game()

func _show_inventory() -> void:
	phase = "menu"
	_clear_ui()
	var bg := ColorRect.new()
	bg.color = Color("#152236")
	bg.size = VIEW_SIZE
	ui_parent.add_child(bg)
	_label("MOCHILA", Vector2(0, 10), Vector2(320, 22), 15, Color("#f2bd51")).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_label("Pokébolas  %d\nPociones  %d\nMonedas  %d" % [inventory["Pokébolas"], inventory["Pociones"], inventory["Monedas"]], Vector2(34, 45), Vector2(136, 53), 10)
	_label("Equipo %d / 6\nActivo: %s  ·  %d/%d PS" % [team.size(), team[active_index]["name"], team[active_index]["hp"], team[active_index]["max_hp"]], Vector2(170, 45), Vector2(130, 46), 8, Color("#d7e3e5"))
	_button("Usar Poción", Vector2(18, 112), Vector2(92, 21), _use_field_potion, 7)
	_button("Comprar", Vector2(116, 112), Vector2(86, 21), _show_shop, 7)
	_button("Equipo", Vector2(208, 112), Vector2(94, 21), _show_party, 7)
	_button("Volver", Vector2(104, 148), Vector2(112, 20), _return_to_world, 8)
	_label("I: mochila   P: Pokédex   Tab: equipo   Esc: pausa", Vector2(10, 135), Vector2(300, 10), 6, Color("#b6c5ce")).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER

func _use_field_potion() -> void:
	if int(inventory["Pociones"]) <= 0:
		_show_inventory()
		return
	var active: Dictionary = team[active_index]
	if int(active["hp"]) >= int(active["max_hp"]):
		_show_inventory()
		return
	inventory["Pociones"] -= 1
	active["hp"] = mini(int(active["max_hp"]), int(active["hp"]) + 18)
	_save_game()
	_show_inventory()

func _show_shop() -> void:
	phase = "menu"
	_clear_ui()
	var bg := ColorRect.new()
	bg.color = Color("#1b2939")
	bg.size = VIEW_SIZE
	ui_parent.add_child(bg)
	_label("TIENDA DE PUEBLO", Vector2(0, 12), Vector2(320, 21), 14, Color("#f2bd51")).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_label("Monedas: %d\nPoción: 18 monedas   ·   cura 18 PS\nPokébola: 12 monedas   ·   captura criaturas" % inventory["Monedas"], Vector2(28, 48), Vector2(264, 44), 8)
	_button("Comprar Poción", Vector2(22, 105), Vector2(126, 22), _buy_potion, 8)
	_button("Comprar Pokébola", Vector2(168, 105), Vector2(130, 22), _buy_ball, 8)
	_button("Volver a mochila", Vector2(85, 143), Vector2(150, 21), _show_inventory, 8)

func _buy_potion() -> void:
	if int(inventory["Monedas"]) >= 18:
		inventory["Monedas"] -= 18
		inventory["Pociones"] += 1
		_save_game()
	_show_shop()

func _buy_ball() -> void:
	if int(inventory["Monedas"]) >= 12:
		inventory["Monedas"] -= 12
		inventory["Pokébolas"] += 1
		_save_game()
	_show_shop()

func _pokedex_sprite_path(creature_name: String) -> String:
	var custom_path := CREATURE_DB.sprite_path_for_name(creature_name)
	if not custom_path.is_empty():
		return custom_path
	for record in creature_records:
		if str(record.get("name", "")) != creature_name:
			continue
		var explicit_path := str(record.get("sprite_path", ""))
		if not explicit_path.is_empty():
			return explicit_path
		return CREATURE_DB.sprite_path_for_index(int(record.get("sprite_index", -1)))
	return ""

func _show_pokedex() -> void:
	phase = "menu"
	_clear_ui()
	var bg := ColorRect.new()
	bg.color = Color("#172438")
	bg.size = VIEW_SIZE
	ui_parent.add_child(bg)
	_label("POKÉDEX  ·  %d vistas / %d capturadas" % [seen_creatures.size(), caught_creatures.size()], Vector2(0, 8), Vector2(320, 20), 11, Color("#f2bd51")).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	var all_names: Array[String] = []
	for record in creature_records:
		all_names.append(str(record["name"]))
	var page_count := maxi(1, int(ceil(float(all_names.size()) / 8.0)))
	var start := dex_page * 8
	for i in range(start, mini(start + 8, all_names.size())):
		var name := all_names[i]
		var seen := seen_creatures.has(name) or caught_creatures.has(name)
		var caught := caught_creatures.has(name)
		var mark := "✓" if caught else "◉" if seen else "—"
		var column_x := 6.0 if (i - start) < 4 else 160.0
		var label_x := column_x + 18.0
		var y := 38.0 + float((i - start) % 4) * 19.0
		if seen:
			var sprite_path := _pokedex_sprite_path(name)
			if not sprite_path.is_empty() and ResourceLoader.exists(sprite_path):
				var icon := TextureRect.new()
				icon.texture = load(sprite_path) as Texture2D
				icon.position = Vector2(column_x, y - 1.0)
				icon.size = Vector2(16, 16)
				icon.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
				icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
				icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
				ui_parent.add_child(icon)
		_label("%s  %s" % [mark, name if seen else "????????"], Vector2(label_x, y), Vector2(136, 15), 8, Color("#d9e6e8") if seen else Color("#87939d"))
	_button("‹", Vector2(104, 123), Vector2(35, 19), Callable(self, "_change_dex_page").bind(-1), 9)
	_label("%d / %d" % [dex_page + 1, page_count], Vector2(142, 125), Vector2(39, 14), 7).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_button("›", Vector2(182, 123), Vector2(35, 19), Callable(self, "_change_dex_page").bind(1), 9)
	_button("Volver", Vector2(104, 150), Vector2(112, 20), _return_to_world, 8)

func _change_dex_page(delta: int) -> void:
	var pages := maxi(1, int(ceil(float(creature_records.size()) / 8.0)))
	dex_page = posmod(dex_page + delta, pages)
	_show_pokedex()

func _show_party() -> void:
	phase = "menu"
	_clear_ui()
	var bg := ColorRect.new()
	bg.color = Color("#152236")
	bg.size = VIEW_SIZE
	ui_parent.add_child(bg)
	_label("EQUIPO  ·  %d / 6" % team.size(), Vector2(0, 7), Vector2(320, 20), 13, Color("#f2bd51")).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	for i in range(team.size()):
		var creature: Dictionary = team[i]
		var selected := "▶ " if i == active_index else ""
		var row := "%s%s  ·  %s Nv.%d  ·  %d/%d PS" % [selected, creature["name"], creature["type"], creature["level"], creature["hp"], creature["max_hp"]]
		_button(row, Vector2(18, 34 + i * 19), Vector2(284, 17), Callable(self, "_set_active_creature").bind(i), 7)
	_button("Volver", Vector2(104, 153), Vector2(112, 19), Callable(self, "_close_party"), 8)

func _set_active_creature(index: int) -> void:
	if index < 0 or index >= team.size() or int(team[index]["hp"]) <= 0:
		return
	active_index = index
	_save_game()
	_show_party()

func _close_party() -> void:
	_return_to_world()

func _show_pause() -> void:
	phase = "pause"
	_save_game()
	_clear_ui()
	var bg := ColorRect.new()
	bg.color = Color("#142236", 0.98)
	bg.size = VIEW_SIZE
	ui_parent.add_child(bg)
	_label("PAUSA", Vector2(0, 17), Vector2(320, 24), 17, Color("#f2bd51")).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_label("Flechas / WASD: moverte\nE: hablar / recoger\nI: mochila · P: Pokédex · Tab: equipo\nEsc: volver", Vector2(76, 51), Vector2(200, 54), 8)
	_button("Continuar", Vector2(30, 126), Vector2(110, 22), _return_to_world, 8)
	_button("Guardar y título", Vector2(176, 126), Vector2(114, 22), _show_title, 8)
	_label("La partida se guarda automáticamente.", Vector2(32, 158), Vector2(256, 12), 7, Color("#b9c9d2")).horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER

func _return_to_world() -> void:
	_show_world("")

func _mark_captured_seen(name: String) -> void:
	if not seen_creatures.has(name):
		seen_creatures.append(name)
	if not caught_creatures.has(name):
		caught_creatures.append(name)

func _first_alive_index() -> int:
	return _first_healthy_creature()

func _set_battle_feedback(message: String) -> void:
	status_text = message

func _show_world_after_battle(message: String) -> void:
	_save_game()
	_show_world(message)
