extends RefCounted
class_name CreatureCatalog

## Catálogo de la aventura y sprites recortados de las hojas entregadas.
const SPRITE_DIRECTORY := "res://assets/graphics/creatures/pokemon/"
const CUSTOM_SPRITE_DIRECTORY := "res://assets/graphics/creatures/custom/"
const CombatRules = preload("res://src/combat/combat_rules.gd")
const POKEMON_SPRITE_COUNT := 95
const HABITATS := [
	"Pueblo Raíz", "Ruta 1", "Bosque Verde", "Claro del Bosque", "Arroyo Claro",
	"Puente Viejo", "Ruinas Grises", "Ladera Roca", "Cueva Roca", "Cima del Cielo"
]
const EXTRA_TYPES := ["Normal", "Planta", "Agua", "Fuego", "Eléctrico", "Bicho", "Roca", "Fantasma"]

static func all() -> Array[Dictionary]:
	var records: Array[Dictionary] = [
		_record("Eevee", "Normal", "Pueblo Raíz", "comun", ["Placaje curvo", "Cola en arco"]),
		_record("Clefairy", "Hada", "Pueblo Raíz", "rara", ["Onda lunar", "Estrella curva"]),
		_record("Jigglypuff", "Normal", "Pueblo Raíz", "rara", ["Burbuja sonora", "Eco ondulado"]),
		_record("Ponyta", "Fuego", "Ruta 1", "comun", ["Ascuas en arco", "Carga serpenteante"]),
		_record("Vulpix", "Fuego", "Ruta 1", "rara", ["Llama curva", "Brasa en abanico"]),
		_record("Meowth", "Normal", "Ruta 1", "comun", ["Moneda boomerang", "Zarpazo diagonal"]),
		_record("Butterfree", "Bicho", "Bosque Verde", "rara", ["Polvo espiral", "Ráfaga ondulada"]),
		_record("Venonat", "Bicho", "Bosque Verde", "comun", ["Picadura curva", "Polvo zigzag"]),
		_record("Oddish", "Planta", "Bosque Verde", "comun", ["Semilla arqueada", "Absorción ondulada"]),
			_record("Poliwag", "Agua", "Arroyo Claro", "comun", ["Burbuja curva", "Chorro serpenteante"]),
			_record("Poliwhirl", "Agua", "Arroyo Claro", "rara", ["Espiral de agua", "Pulso en arco"]),
			_record("Pikachu", "Eléctrico", "Ruta 1", "rara", ["Chispa desviada", "Rayo en zigzag"], 94),
			_record("Pikachu1", "Eléctrico", "Especial", "secreta", ["Chispa de escape", "Rayo veloz"], 94),
			_record("Pikachu2", "Eléctrico", "Especial", "secreta", ["Chispa arcoíris", "Rayo corazón"], 94),
			_record("Magnemite", "Acero", "Puente Viejo", "rara", ["Imán orbital", "Rayo curvo"]),
		_record("Gastly", "Fantasma", "Ruinas Grises", "rara", ["Sombra ondulada", "Niebla espiral"]),
		_record("Haunter", "Fantasma", "Ruinas Grises", "muy rara", ["Garra en arco", "Orbe errante"]),
		_record("Rhyhorn", "Tierra", "Ladera Roca", "comun", ["Roca rebotada", "Carga arqueada"]),
		_record("Machop", "Lucha", "Ladera Roca", "comun", ["Golpe de onda", "Piedra en abanico"]),
		_record("Onix", "Roca", "Cueva Roca", "rara", ["Roca serpiente", "Terremoto circular"]),
		_record("Lapras", "Agua", "Cueva Roca", "muy rara", ["Ola curva", "Rayo de hielo arqueado"]),
		_record("Dragonite", "Dragón", "Cima del Cielo", "legendaria", ["Cometa curvo", "Vendaval espiral"]),
		_record("Zapdos", "Eléctrico", "Ruta 1", "legendaria", ["Trueno quebrado", "Arco eléctrico"]),
		_record("Celebi", "Planta", "Bosque Verde", "legendaria", ["Semilla temporal", "Látigo en espiral"]),
		_record("Moltres", "Fuego", "Cueva Roca", "legendaria", ["Llama gigante curva", "Pluma en abanico"])
	]
	var llampi_record := _record("Llampi", "Fuego", "Pueblo Raíz", "inicial", ["Chispa de Llampi", "Colmillo ardiente"])
	llampi_record["sprite_path"] = sprite_path_for_name("Llampi")
	records.append(llampi_record)
	var florita_record := _record("Florita", "Planta", "Pueblo Raíz", "inicial", ["Látigo de Florita", "Semilla viva"])
	florita_record["sprite_path"] = sprite_path_for_name("Florita")
	records.append(florita_record)
	var burbuja_record := _record("Burbuja", "Agua", "Pueblo Raíz", "inicial", ["Burbuja veloz", "Ola compañera"])
	burbuja_record["sprite_path"] = sprite_path_for_name("Burbuja")
	records.append(burbuja_record)
	var mew_record := _record("Mew", "Psíquico", "Especial", "legendaria", ["Eco mental", "Esfera psíquica"])
	mew_record["sprite_path"] = sprite_path_for_name("Mew")
	records.append(mew_record)
	var mewtwo_record := _record("Mewtwo", "Psíquico", "Especial", "legendaria", ["Pulso psíquico", "Onda mental"])
	mewtwo_record["sprite_path"] = sprite_path_for_name("Mewtwo")
	records.append(mewtwo_record)
	var drive_legendary_records: Array[Dictionary] = [
		_record("Zeraora", "Eléctrico", "Especial", "legendaria", ["Puño plasma", "Rayo cruzado"]),
		_record("Charizard", "Fuego", "Especial", "legendaria", ["Lanzallamas", "Garra dragón"]),
		_record("Ho-Oh", "Fuego", "Especial", "legendaria", ["Llama sagrada", "Viento sagrado"]),
		_record("Mewtwo (variante)", "Psíquico", "Especial", "legendaria", ["Pulso psíquico", "Esfera mental"])
	]
	for record in drive_legendary_records:
		record["sprite_path"] = sprite_path_for_name(str(record["name"]))
		records.append(record)
	var dc_record := _record("DC", "Dragón", "Especial", "legendaria", ["Llama azul", "Garra oscura"])
	dc_record["sprite_path"] = sprite_path_for_name("DC")
	records.append(dc_record)
	var cd_record := _record("CD", "Acero", "Especial", "legendaria", ["Filo lunar", "Golpe celestial"])
	cd_record["sprite_path"] = sprite_path_for_name("CD")
	records.append(cd_record)
	for sprite_index in range(94):
		var habitat: String = HABITATS[sprite_index % HABITATS.size()]
		var element: String = EXTRA_TYPES[sprite_index % EXTRA_TYPES.size()]
		var rarity := "rara" if sprite_index % 11 == 0 else "comun"
		var number := sprite_index + 1
		records.append(_record(
			"Pokémon %03d" % number, element, habitat, rarity,
			["Proyectil de color %d" % (sprite_index % 3 + 1), "Ataque de arena %d" % number],
			sprite_index
		))
	return records

static func enemies() -> Array[Dictionary]:
	return [
		_enemy("Recluta Sombra", "Sombra", ["Orbe oscuro curvo", "Ráfaga diagonal"], 90),
		_enemy("Explorador Sombra", "Veneno", ["Gas ondulante", "Aguja arqueada"], 91),
		_enemy("Capitán Sombra", "Oscuro", ["Cuchilla boomerang", "Espiral nocturna"], 92),
		_enemy("Líder Sombra", "Caos", ["Tormenta en abanico", "Lanza curva"], 93)
		]

static func sprite_path_for_name(creature_name: String) -> String:
	match creature_name:
		"Llampi":
			return CUSTOM_SPRITE_DIRECTORY + "llampi.png"
		"Florita":
			return CUSTOM_SPRITE_DIRECTORY + "florita.png"
		"Burbuja":
			return CUSTOM_SPRITE_DIRECTORY + "burbuja.png"
		"Mew":
			return CUSTOM_SPRITE_DIRECTORY + "mew.png"
		"Mewtwo":
			return CUSTOM_SPRITE_DIRECTORY + "mewtwo.png"
		"Zeraora":
			return CUSTOM_SPRITE_DIRECTORY + "legendary_zeraora.png"
		"Charizard":
			return CUSTOM_SPRITE_DIRECTORY + "legendary_charizard.png"
		"Ho-Oh":
			return CUSTOM_SPRITE_DIRECTORY + "legendary_ho_oh.png"
		"Mewtwo (variante)":
			return CUSTOM_SPRITE_DIRECTORY + "legendary_mewtwo_drive.png"
		"DC":
			return CUSTOM_SPRITE_DIRECTORY + "dc.png"
		"CD":
			return CUSTOM_SPRITE_DIRECTORY + "cd.png"
		_:
			return ""

static func sprite_path_for_index(sprite_index: int) -> String:
	if sprite_index < 0 or sprite_index >= POKEMON_SPRITE_COUNT:
		return ""
	return SPRITE_DIRECTORY + "pokemon_%03d.png" % (sprite_index + 1)

static func _record(name: String, type: String, habitat: String, rarity: String, attacks: Array[String], sprite_index := -1) -> Dictionary:
	var record := {
		"name": name,
		"type": type,
		"habitat": habitat,
		"rarity": rarity,
		"sprite_index": sprite_index,
		"attacks": [_attack(attacks[0], type, "medio"), _attack(attacks[1], type, "largo")]
	}
	if sprite_index >= 0:
		record["sprite_path"] = sprite_path_for_index(sprite_index)
	return record

static func _enemy(name: String, type: String, attacks: Array[String], sprite_index: int) -> Dictionary:
	return {
		"name": name,
		"type": type,
		"habitat": "misión",
		"rarity": "enemigo",
		"sprite_index": sprite_index,
		"sprite_path": sprite_path_for_index(sprite_index),
		"attacks": [_attack(attacks[0], type, "corto"), _attack(attacks[1], type, "medio")]
	}

static func _attack(name: String, type: String, range_kind: String) -> Dictionary:
	var profile: Dictionary = CombatRules.PROJECTILES[range_kind]
	return {
		"name": name,
		"type": type,
		"range": range_kind,
		"speed": profile["speed"],
		"max_distance": profile["range"],
		"curve": profile["curve"],
		"spread": profile["spread"],
		"pattern": "curved"
	}
