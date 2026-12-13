extends CharacterBody2D

@export var damage : int

@export var Knockback : float

@export var movementSpeed : float
@onready var sprite: AnimatedSprite2D = $Sprite

var direction : Vector2

@onready var hurtbox: CollisionShape2D = $Hurtbox/CollisionShape2D

func _physics_process(delta: float) -> void:
	
		
	velocity = direction.normalized() * movementSpeed
	move_and_slide()

func _on_hurtbox_area_entered(area: Area2D) -> void:
	if area.get_collision_layer_value(2):
		GameManager.damage = damage
		GameManager.kbDirection = direction
		GameManager.knockback = Knockback
		GameManager.hitting = true
		queue_free()
		
func _on_hurtbox_area_exited(area: Area2D) -> void:
	if area.get_collision_layer_value(2):
		GameManager.hitting = false

func _on_hurtbox_body_entered(body: Node2D) -> void:
	self.queue_free()
