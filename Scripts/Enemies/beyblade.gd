extends CharacterBody2D

@onready var health_slider: HSlider = $HealthSlider
var health : int
@export var MaxHealth : int
@export var damage : int

@export var Knockback : float

@export var movementSpeed : float
@export var maxSpeed : float
@onready var sprite: AnimatedSprite2D = $Sprite

@onready var left: RayCast2D = $Left
@onready var right: RayCast2D = $Right

var direction : Vector2

@onready var hurtbox: CollisionShape2D = $Hurtbox/CollisionShape2D

func _ready() -> void:
	GameManager.Enemies.push_front(self)
	GameManager.enemyNumber += 1
	
	health = MaxHealth
	var randH
	var randV
	randH = randi() % 2
	randV = randi() % 2
	
	if randH == 1:
		direction.x = -1
	else:
		direction.x = 1
		
	if randV == 1:
		direction.y = -1
	else:
		direction.y = 1

func _physics_process(delta: float) -> void:
	
	if health <= 0:
		die()
		
	if is_on_ceiling():
		direction.y = 1
		if movementSpeed < maxSpeed:
			movementSpeed += 1
	if is_on_floor():
		direction.y = -1
		if movementSpeed < maxSpeed:
			movementSpeed += 1
	if is_on_wall():
		if left.is_colliding():
			direction.x = 1
			if movementSpeed < maxSpeed:
				movementSpeed += 1
		if right.is_colliding():
			direction.x = -1
			if movementSpeed < maxSpeed:
				movementSpeed += 1
	velocity = direction.normalized() * movementSpeed
	#Handle Movement
	move_and_slide()

func die():
	#anim stuffs
	hurtbox.disabled = true
	GameManager.enemyNumber -= 1
	#on anim finish
	self.queue_free()

func _on_hurtbox_area_entered(area: Area2D) -> void:
	if area.get_collision_layer_value(2):
		GameManager.damage = damage
		GameManager.kbDirection = direction
		GameManager.knockback = Knockback
		GameManager.hitting = true
	else:
		var parent
		parent = area.get_parent()
		health -= parent.damage
func _on_hurtbox_area_exited(area: Area2D) -> void:
	if area.get_collision_layer_value(2):
		GameManager.hitting = false
