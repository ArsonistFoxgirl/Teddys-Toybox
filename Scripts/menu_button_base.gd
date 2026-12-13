extends Button
@export var currentMenu : Panel
@export var nextMenu : Panel

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if self.button_pressed:
		currentMenu.visible = false
		nextMenu.visible = true
		
