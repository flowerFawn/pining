extends Area3D
class_name Checkpoint

func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body:Node) -> void:
	if body is Player:
		save_player_persistance(body)
		PlayerPersistance.checkpoint = get_index()

func save_player_persistance(player:Player) -> void:
	PlayerPersistance.health = player.current_hp
	player.head.weapon_handler.set_to_weapon_collection()
