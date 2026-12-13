extends Control

var held : bool

@onready var crank: Sprite2D = $Crank
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if held and crank.rotation_degrees != 270:
		crank.look_at(get_global_mouse_position())
	if crank.rotation_degrees >= 270:
		crank.rotation_degrees = 270
		GameManager.starting = true
		crank.rotation_degrees = 0
		self.visible = false
		


func _on_button_button_down() -> void:
	held = true
func _on_button_button_up() -> void:
	held = false
