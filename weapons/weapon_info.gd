extends Resource
class_name WeaponInfo
##Resource that holds static information about a weapon

enum WeaponType {
	MELEE,
	GUN,
}


@export_group("Details")

##Name of the weapon
@export var name:String
##Damage dealt by the weapon
@export var damage:int
##Minimum time after shooting before shooting again (in seconds)
@export var cooldown:float
##Distance the weapon can cover, generally the length of a ray (in metres)
@export var range:float
##If the weapon uses ammo
@export var uses_ammo:bool = true
##Maximum amount of ammo in the "chamber" if the weapon uses ammo
@export var mag_size:int = 30
##Time to reload the weapon (in seconds)
@export var reload_time:float = 1
##Type of automatic shooting
##Manual:Currently same as semi
##Semi:Shoots once each time the trigger is pulled/mouse clicked
##Full:Shoots when the trigger is pulled and the weapon is not on cooldown
@export var auto_mode:Weapon.AutoMode
##Loudness of the weapon. 1 is almost silent, 3 is quiet, 4 is standard, 5 is loud.
##Affects effective hearing distance
@export var weapon_loudness:int = 4

@export_group("Alt Fire")

##Scene used for alt fire
@export var alt_fire:PackedScene

##How an enemy will behave when using this weapon
@export_group("AI Behaviour")
##Distance an enemy will get within of the player before stopping while
##while simple positioning
@export var desired_shooting_distance:float
##Distance an enemy can be from the player while in simple shooting before
##repositioning
@export var maximum_comfortable_shooting_distance:float
##Distance an enemy must be from the player while in simple shooting without
##repositioning (if the player comes this close, they will walk away)
@export var minimum_comfortable_shooting_distance:float

@export_group("Audio & Visuals")
##Mesh to be used for the weapon. Created in blender, and single mesh isolated
##via save-to-file in import
@export var mesh:Mesh
##How long a visual effect created by this weapon will last eg.  bullet trails (seconds)
@export var visual_effect_time:float
##What decal the weapon will create if needed (as a packed scene)
@export var weapon_decal:PackedScene
##Sound that plays when shooting
@export var shot_sound:AudioStream = preload("uid://bv3nubxjh8s1f")
##Sound that plays when starting a reload
@export var reload_start_sound:AudioStream = preload("uid://dpi5t42rvko2k")
##Sound that plays when finishing a reload
@export var reload_end_sound:AudioStream = preload("uid://cs8il5km6xd41")
##Sound that plays when attempting to fire while out of ammo
@export var out_of_ammo_sound:AudioStream = preload("uid://de0xlbbj2scjj")

##Technical parts of the weapon
@export_group("Technical")
##Type of weapon (relating to a class) that this weapon_info is for.
##This is used for creating a new instance of this weapon
@export var weapon_type:WeaponType


func create_instance() -> Weapon:
	var new_weapon_instance:Weapon
	match weapon_type:
		WeaponType.MELEE:
			new_weapon_instance = WeaponMelee.new()
		WeaponType.GUN:
			new_weapon_instance = WeaponGun.new()
	new_weapon_instance.weapon_info = self
	return new_weapon_instance
