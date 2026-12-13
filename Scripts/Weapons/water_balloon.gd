extends Node2D

var color : int
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var bomb_hitbox: Area2D = $BombHitbox
@onready var explosion_hitbox: Area2D = $ExplosionHitbox
@onready var bomb_shape: CollisionShape2D = $BombHitbox/CollisionShape2D
@onready var explosion_shape: CollisionShape2D = $ExplosionHitbox/CollisionShape2D


var exploding : bool
@export var Knockback : float

@export var damage : int

@onready var fuse: Timer = $Fuse

@export var puddle : PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	explosion_hitbox.monitorable = false
	bomb_hitbox.monitorable = false
	color = randi() % 4
	
	sprite.play("Spawn_" + str(color))
	
	damage = (damage + GameManager.damageAdd) * GameManager.damageMult
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if exploding == true:
		if sprite.frame == 0:
			explosion_shape.shape.radius = 8
		elif sprite.frame == 1:
			explosion_shape.shape.radius = 12
		elif sprite.frame == 2:
			explosion_shape.shape.radius = 15
	
		
func _on_animated_sprite_2d_animation_finished() -> void:
	if !exploding:
		bomb_hitbox.monitorable = true
		fuse.start()
	else:
		var child
		child = puddle.instantiate()
		add_sibling(child)
		child.position = position
		self.queue_free()
		GameManager.hitting = false

func explode():
	bomb_hitbox.monitorable = false
	explosion_hitbox.monitorable = true
	sprite.play("Explode_" + str(color))
	exploding = true

func _on_fuse_timeout() -> void:
	explode()
func _on_bomb_hitbox_area_entered(area: Area2D) -> void:
	explode()

func _on_explosion_hitbox_area_entered(area: Area2D) -> void:
	print(":3")
	if area.get_collision_layer_value(2):
		var has_hit
		if !has_hit:
			has_hit = true
			GameManager.damage = damage
			GameManager.kbDirection = self.to_local(area.global_position).normalized()
			GameManager.knockback = Knockback
			GameManager.hitting = true
	else:
		var parent
		parent = area.get_parent()
		if parent.is_in_group("Bomb"):
			damage -= parent.health
