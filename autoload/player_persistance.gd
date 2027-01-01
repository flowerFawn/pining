extends Node
class_name PlayerPersistanceClass

var weapon_collection:PlayerWeaponCollection
var checkpoint:int
var health:int

func _ready() -> void:
	reset()

func reset() -> void:
	checkpoint = 0
	weapon_collection = PlayerWeaponCollection.new()
	weapon_collection.reset()
	health = 100
