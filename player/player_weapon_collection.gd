extends Resource
class_name PlayerWeaponCollection

const WEAPON_COUNT:int = 4

@export var current_weapon:int
@export var weapon_unlocks:Array[bool]
@export var weapon_ammo_supplies:Array[int]

func reset() -> void:
	current_weapon = 0
	weapon_unlocks.resize(WEAPON_COUNT)
	weapon_ammo_supplies.resize(WEAPON_COUNT)
	weapon_unlocks[0] = true
