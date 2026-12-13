extends Node2D

@export var boss : bool
@export var spawn: bool
@export var Boss : PackedScene
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if spawn:
		GameManager.camPoint = self.global_position


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_static_body_2d_area_entered(area: Area2D) -> void:
	if area.get_collision_layer_value(2):
		GameManager.camPoint = self.global_position
		GameManager.entered = true
		GameManager.roomCleared = false
		if boss:
			var child
			child = Boss.instantiate()
			add_child(child)
			
		
