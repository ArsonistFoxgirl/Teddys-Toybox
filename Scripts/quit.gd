extends Button



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if self.button_pressed:
		get_tree().quit()
