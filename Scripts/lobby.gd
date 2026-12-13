extends Node2D
@onready var gate_ui: Control = $GateUI
@onready var gate: AnimatedSprite2D = $Gate/AnimatedSprite2D

@onready var label: Label = $Label
var startcheck : bool
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if startcheck:
		if Input.is_action_just_pressed("Primary Fire"):
			gate_ui.visible = true
		label.self_modulate.a = ease(lerp(label.self_modulate.a, 1.0, 0.1), -1.3)
	else:
		label.self_modulate.a = lerp(label.self_modulate.a, 0.0, 0.1)
	
	if gate_ui.visible:
		label.modulate.a = 0
		GameManager.canMove = false
		if Input.is_action_just_pressed("Pause"):
			gate_ui.visible = false
			GameManager.canMove = true
	else:
		label.modulate.a = 1
		
	if GameManager.starting:
		GameManager.canMove = false
		GameManager.starting = false
		gate.play("Open")

		
		


func _on_start_area_entered(area: Area2D) -> void:
	startcheck = true


func _on_start_area_exited(area: Area2D) -> void:
	startcheck = false


func _on_animated_sprite_2d_animation_finished() -> void:
	GameManager.start()
