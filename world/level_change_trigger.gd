extends Area3D
class_name LevelChangeTrigger


@export_file var level_to_load_uid:String

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	
	
func _on_body_entered(body:Node) -> void:
	if body is Player:
		save_player_persistance(body)
		load_next_level()
		
		
func save_player_persistance(player:Player) -> void:
	PlayerPersistance.health = player.current_hp
	player.head.weapon_handler.set_to_weapon_collection()
	PlayerPersistance.checkpoint = 0
	
	
func load_next_level() -> void:
	get_tree().change_scene_to_file(level_to_load_uid)
