extends RefCounted
class_name CreatureCatalog

## Catálogo inicial basado en los sprites entregados por DC.
## Cada criatura tiene ataques visuales pensados para la arena amplia.

static func all() -> Array[Dictionary]:
	return [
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
		_record("Pikachu", "Eléctrico", "Ruta 1", "rara", ["Chispa desviada", "Rayo en zigzag"]),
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

static func enemies() -> Array[Dictionary]:
	return [
		_enemy("Recluta Sombra", "Sombra", ["Orbe oscuro curvo", "Ráfaga diagonal"]),
		_enemy("Explorador Sombra", "Veneno", ["Gas ondulante", "Aguja arqueada"]),
		_enemy("Capitán Sombra", "Oscuro", ["Cuchilla boomerang", "Espiral nocturna"]),
		_enemy("Líder Sombra", "Caos", ["Tormenta en abanico", "Lanza curva"])
	]

static func _record(name: String, type: String, habitat: String, rarity: String, attacks: Array[String]) -> Dictionary:
	return {
		"name": name,
		"type": type,
		"habitat": habitat,
		"rarity": rarity,
		"attacks": [_attack(attacks[0], type, "medio"), _attack(attacks[1], type, "largo")]
	}

static func _enemy(name: String, type: String, attacks: Array[String]) -> Dictionary:
	return {
		"name": name,
		"type": type,
		"habitat": "misión",
		"rarity": "enemigo",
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
