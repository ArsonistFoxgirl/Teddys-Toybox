extends Area2D

@onready var cardSpawner: Node2D = $CardSpawner
@onready var sprite: AnimatedSprite2D = $sprite
var open : bool


func _on_area_entered(area: Area2D) -> void:
	if !open:
		sprite.play("open")
		open = true


func _on_sprite_animation_finished() -> void:
	cardSpawner.spawn()
