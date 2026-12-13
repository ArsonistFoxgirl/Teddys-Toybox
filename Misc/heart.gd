extends CharacterBody2D

@export var damage : int

@export var Knockback : float

@export var movementSpeed : float
@onready var sprite: AnimatedSprite2D = $Sprite

var direction : Vector2

var bounces : int
var maxBounces : int

@onready var hurtbox: CollisionShape2D = $Hurtbox/CollisionShape2D

func _physics_process(delta: float) -> void:
	if is_on_ceiling() or is_on_floor():
		if bounces < maxBounces:
			direction.y *= -1
			bounces += 1
		else:
			direction = to_local(self.get_parent().global_position)
	if is_on_wall():
		if bounces < maxBounces:
			direction.x *= -1
			bounces += 1
		else:
			direction = to_local(self.get_parent().global_position)
		
	velocity = direction.normalized() * movementSpeed
	move_and_slide()

func _on_hurtbox_area_entered(area: Area2D) -> void:
	if area.get_collision_layer_value(2):
		GameManager.damage = damage
		GameManager.kbDirection = direction
		GameManager.knockback = Knockback
		GameManager.hitting = true
	if area.get_collision_layer_value(4) and bounces == maxBounces:
		self.get_parent().heartSprite.visible = true
		queue_free()
		
func _on_hurtbox_area_exited(area: Area2D) -> void:
	if area.get_collision_layer_value(2):
		GameManager.hitting = false
