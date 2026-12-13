extends CharacterBody2D

@export var speed : float
var direction : Vector2
@onready var delete: Timer = $Delete
@export var damage : int

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	damage = (damage + GameManager.damageAdd) * GameManager.damageMult
	delete.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	velocity = direction * speed
	move_and_slide()


func _on_bullet_body_entered(body: Node2D) -> void:
	self.queue_free()
func _on_bullet_area_entered(area: Area2D) -> void:
	self.queue_free()
func _on_delete_timeout() -> void:
	self.queue_free()
