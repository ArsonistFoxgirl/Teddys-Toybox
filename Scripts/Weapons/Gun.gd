extends Node2D

@export var Mag_Size : int
@export var Fire_Rate : float
@export var Reload_Speed : float
@export var Recoil : float
@onready var Sprite: Sprite2D = $Sprite2D

@onready var flash: CPUParticles2D = $Sprite2D/CPUParticles2D
@export var flashpoint : float
@export var Bullet : PackedScene

var ammo : int
var canFire : bool
@onready var reload: Timer = $Reload
@onready var fire_cooldown: Timer = $Fire_Cooldown

@onready var player: CharacterBody2D = %Player
@onready var fire_position: Node2D = $"Fire Position"

var direction : Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if (Fire_Rate + GameManager.fireRateAdd) * GameManager.fireRateMult >= 0.01:
		Fire_Rate = (Fire_Rate + GameManager.fireRateAdd) * GameManager.fireRateMult
	else:
		Fire_Rate = 0.01
	
	canFire = true
	player.Recoil = Recoil
	ammo = Mag_Size
	
	GameManager.Max_Mag = Mag_Size
	GameManager.Current_Mag = ammo


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	self.position = player.position
	if global_rotation_degrees > 90:
		Sprite.flip_v = true
		flash.position.y = flashpoint
	elif global_rotation_degrees < -90:
		Sprite.flip_v = true
		flash.position.y = flashpoint
	else:
		Sprite.flip_v = false
		flash.position.y = -flashpoint
	#Sets the direction to aim at the mouse
	direction = self.position.direction_to(get_global_mouse_position())
	self.look_at(get_global_mouse_position())
	
	if Input.is_action_just_pressed("Reload") and reload.is_stopped():
		canFire = false
		reload.start(Reload_Speed)
	
	if canFire and Input.is_action_pressed("Primary Fire") and reload.is_stopped():
		if ammo > 0:
			canFire = false
			ammo -= 1
			fire_cooldown.start(Fire_Rate)
			flash.emitting = true
			var child
			child = Bullet.instantiate()
			add_sibling(child)
			child.direction = position.direction_to(get_global_mouse_position())
			child.transform = fire_position.global_transform
			player.recoilCheck = true
			
			GameManager.Current_Mag = ammo
		else:
			canFire = false
			reload.start(Reload_Speed)
			
			

func _on_reload_timeout() -> void:
	canFire = true
	ammo = Mag_Size
	GameManager.Current_Mag = ammo

func _on_fire_cooldown_timeout() -> void:
	canFire = true
