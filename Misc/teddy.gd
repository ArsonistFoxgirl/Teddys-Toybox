extends CharacterBody2D

var health : int
@export var maxHealth : int

@onready var heartSprite: Sprite2D = $Heart

@export var damage : int
@export var knockback : float

var phase2 : bool
var attackTime : float
@onready var timer: Timer = $Timer

@export var Enemies : Array[PackedScene]

var attack : int

@export var heart : PackedScene
@export var heartMax : int
@export var bullet : PackedScene
var direction : Vector2

var waiting : bool

func _ready() -> void:
	health = maxHealth
	
	attackTime = 4
	GameManager.enemyNumber += 1

func _physics_process(delta: float) -> void:
	if health == 400:
		attackTime = 2
		heartMax = 4
	if health <= 200:
		attackTime = 0.5
		heartMax = 14
	if health <= 0:
		GameManager.win()
		queue_free()
	if !waiting:
		timer.start(attackTime)
		waiting = true
	direction = to_local(GameManager.player.position)

func throw_attack(): #1
	var child
	child = heart.instantiate()
	add_child(child)
	child.direction = direction
	child.maxBounces = heartMax
	heartSprite.visible = false
	
func spawn_attack(): #2
	var enemy
	enemy = Enemies.pick_random()
	var child
	child = enemy.instantiate()
	add_child(child)
	child.position = Vector2(randf_range(-50, 50), randf_range(-50, 50))
	enemy = Enemies.pick_random()
	child = enemy.instantiate()
	add_child(child)
	child.position = Vector2(randf_range(-50, 50), randf_range(-50, 50))
	enemy = Enemies.pick_random()
	child = enemy.instantiate()
	add_child(child)
	child.position = Vector2(randf_range(-50, 50), randf_range(-50, 50))

func bullet_attack():
	var spawn1
	var spawn2
	var spawn3
	var spawn4
	spawn1 = bullet.instantiate()
	spawn2 = bullet.instantiate()
	spawn3 = bullet.instantiate()
	spawn4 = bullet.instantiate()
	add_child(spawn1)
	add_child(spawn2)
	add_child(spawn3)
	add_child(spawn4)
	
	var attacktype = randi() % 2 + 1
	
	if attacktype == 1:
		spawn1.direction = Vector2(0, 1)
		spawn2.direction = Vector2(1, 0)
		spawn3.direction = Vector2(0, -1)
		spawn4.direction = Vector2(-1, 0)
	else:
		spawn1.direction = Vector2(1, 1).normalized()
		spawn2.direction = Vector2(-1, 1).normalized()
		spawn3.direction = Vector2(1, -1).normalized()
		spawn4.direction = Vector2(-1, -1).normalized()

func _on_timer_timeout() -> void:
	attack = randi() % 3 + 1
	waiting = false
	if attack == 1:
		throw_attack()
	elif attack == 2:
		spawn_attack()
	elif attack == 3:
		bullet_attack()
		
		
func _on_hurtbox_area_entered(area: Area2D) -> void:
	if area.get_collision_layer_value(2):
		GameManager.damage = damage
		GameManager.kbDirection = direction
		GameManager.knockback = knockback
		GameManager.hitting = true
	else:
		var parent
		parent = area.get_parent()
		health -= parent.damage
func _on_hurtbox_area_exited(area: Area2D) -> void:
	if area.get_collision_layer_value(2):
		GameManager.hitting = false
