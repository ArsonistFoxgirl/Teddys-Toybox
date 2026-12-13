extends CharacterBody2D

var health : int
@export var MaxHealth : int
@export var damage : int

@export var Knockback : float

@export var movementSpeed : float
@onready var Goal = GameManager.player
@onready var sprite: AnimatedSprite2D = $Sprite

@onready var hurtbox: CollisionShape2D = $Hurtbox/CollisionShape2D


var facing : int
var nav_point_direction

func _ready() -> void:
	GameManager.Enemies.push_front(self)
	GameManager.enemyNumber += 1
	
	health = MaxHealth
	var randH : float
	var randV : float
	var flip : int
	
	randH = randf()
	randV = randf()
	flip = randi() % 4 + -3
	$NavigationAgent2D.target_position = Goal.global_position + Vector2(randH * flip, randV * flip)
	$Timer.start()

func _physics_process(delta: float) -> void:
	nav_point_direction = to_local($NavigationAgent2D.get_next_path_position())
	if !$NavigationAgent2D.is_target_reached():
		velocity = nav_point_direction.normalized() * movementSpeed
	
	
	if health <= 0:
		die()

	if nav_point_direction.normalized().y > 0.5:
		sprite.play("2")
		sprite.flip_h = false
	elif nav_point_direction.normalized().y < -0.5:
		sprite.play("3")
		sprite.flip_h = false
	elif nav_point_direction.normalized().x != 0:
		sprite.play("1")
		if nav_point_direction.normalized().x < 0:
			sprite.flip_h = true
		elif nav_point_direction.normalized().x > 0:
			sprite.flip_h = false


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
		GameManager.kbDirection = nav_point_direction.normalized()
		GameManager.knockback = Knockback
		GameManager.hitting = true
	else:
		var parent
		parent = area.get_parent()
		health -= parent.damage
func _on_hurtbox_area_exited(area: Area2D) -> void:
	if area.get_collision_layer_value(2):
		GameManager.hitting = false

func _on_timer_timeout() -> void:
	if $NavigationAgent2D.target_position != Goal.global_position:
		var randH : float
		var randV : float
		var flip : int
		
		randH = randf()
		randV = randf()
		flip = randi() % 4 + -3
		$NavigationAgent2D.target_position = Goal.global_position + Vector2(randH * flip, randV * flip)
	$Timer.start()
