extends Node
class_name PlayerPersistanceClass

var weapon_collection:PlayerWeaponCollection
var health:int

func _ready() -> void:
	weapon_collection = PlayerWeaponCollection.new()
	weapon_collection.reset()
	health = 100
