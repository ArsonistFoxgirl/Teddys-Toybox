extends Area2D

@onready var cardSpawner1: Node2D = $CardSpawner1
@onready var cardSpawner2: Node2D = $CardSpawner2
@onready var cardSpawner3: Node2D = $CardSpawner3
@onready var sprite: AnimatedSprite2D = $sprite

var open : bool

func _on_area_entered(area: Area2D) -> void:
	if !open:
		sprite.play("open")
		open = true


func _on_sprite_animation_finished() -> void:
	var rand
	rand = randi() % 2
	cardSpawner1.spawn()
	cardSpawner2.spawn()
	if rand == 1:
		cardSpawner3.spawn()
	else:
		cardSpawner3.queue_free()
