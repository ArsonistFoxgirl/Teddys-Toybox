extends CharacterBody2D

@onready var health_slider: HSlider = $HealthSlider
var health : int
@export var MaxHealth : int
@export var damage : int

@export var Knockback : float
@export var Recoil : float

@export var movementSpeed : float
var player: CharacterBody2D
@onready var sprite: AnimatedSprite2D = $Sprite

var direction : Vector2
var lockon : Vector2
var facing : int

var charging : bool
var looking : bool
var recoiling : bool
@onready var look: Timer = $Look
@onready var recoil: Timer = $recoil

@onready var hurtbox_h: CollisionShape2D = $Hurtbox/HurtboxH
@onready var hurtbox_v: CollisionShape2D = $Hurtbox/HurtboxV
@onready var hitbox_h: CollisionShape2D = $HitboxH
@onready var hitbox_v: CollisionShape2D = $HitboxV


func _ready() -> void:
	GameManager.Enemies.push_front(self)
	GameManager.enemyNumber += 1
	
	health = MaxHealth

func _physics_process(delta: float) -> void:
	direction = to_local(GameManager.player.position)
	
	if !charging and !looking and !recoiling:
		look.start()
		looking = true
		lockon.lerp(direction, look.wait_time)

	if !charging:
		lockon = direction
		sprite.play("Idle_" + str(facing))
	elif charging:
		velocity = lockon.normalized() * movementSpeed
		sprite.play("Charge_" + str(facing))

	if !recoiling and !charging:
		velocity = lerp(velocity, Vector2(0, 0), 0.05)

	if health <= 0:
		die()
		
	if lockon.normalized().y > 0.5:
		facing = 2
		sprite.flip_h = false
		hurtbox_h.disabled = true
		hitbox_h.disabled = true
		hurtbox_v.disabled = false
		hitbox_v.disabled = false
	elif lockon.normalized().y < -0.5:
		facing = 3
		sprite.flip_h = false
		hurtbox_h.disabled = true
		hitbox_h.disabled = true
		hurtbox_v.disabled = false
		hitbox_v.disabled = false
	elif lockon.normalized().x != 0:
		facing = 1
		hurtbox_h.disabled = false
		hitbox_h.disabled = false
		hurtbox_v.disabled = true
		hitbox_v.disabled = true
		if lockon.normalized().x < 0:
			sprite.flip_h = true
		elif lockon.normalized().x > 0:
			sprite.flip_h = false
			
	if is_on_ceiling() or is_on_floor() or is_on_wall():
		velocity = lockon.normalized() * Recoil
		charging = false
		recoiling = true
		recoil.start()
		

	move_and_slide()
	
func die():
	#anim stuffs
	hurtbox_h.disabled = true
	hurtbox_v.disabled = true
	GameManager.enemyNumber -= 1
	#on anim finish
	self.queue_free()

func _on_hurtbox_area_entered(area: Area2D) -> void:
	if area.get_collision_layer_value(2):
		GameManager.damage = damage
		GameManager.kbDirection = direction.normalized()
		GameManager.knockback = Knockback
		GameManager.hitting = true
	else:
		var parent
		parent = area.get_parent()
		health -= parent.damage
func _on_hurtbox_area_exited(area: Area2D) -> void:
	if area.get_collision_layer_value(2):
		GameManager.hitting = false


func _on_look_timeout() -> void:
	looking = false
	charging = true


func _on_recoil_timeout() -> void:
	recoiling = false
