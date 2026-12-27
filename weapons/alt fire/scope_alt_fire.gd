extends AltFire
class_name AltFireScope

@export var camera:Camera3D


func trigger_alt_fire() -> void:
	camera.current = not camera.current
	
