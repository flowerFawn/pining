extends Control
class_name MainMenu

@export var keybinds_menu:PanelContainer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func quit() -> void:
	get_tree().quit()
	
	
func toggle_keybinds_menu() -> void:
	keybinds_menu.visible = not keybinds_menu.visible

func reset_persistence() -> void:
	PlayerPersistance.reset()
