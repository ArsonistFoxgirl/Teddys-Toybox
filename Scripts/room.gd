extends Node2D

var entered
@export var spawners : Array[Node2D]
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
	

func _on_enter_trigger_area_entered(area: Area2D) -> void:
	if area.get_collision_layer_value(2):
		if !entered:
			GameManager.entered = true
			GameManager.roomCleared = false
			entered = true
			
			for enemy: Node2D in spawners:
				enemy.spawn()
		
func _on_cam_trigger_area_entered(area: Area2D) -> void:
	if area.get_collision_layer_value(2):
		GameManager.camPoint = self.global_position
	
