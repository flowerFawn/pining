extends Node3D
class_name Checkpoints

@export var player:Player

func _ready() -> void:
	set_player_to_checkpoint()

func set_player_to_checkpoint() -> void:
	player.global_position = get_child(PlayerPersistance.checkpoint).global_position
