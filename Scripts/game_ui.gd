extends Control

@onready var health_bar: TextureProgressBar = $"Main/Health Container/Health Bar"
@onready var health_text: Label = $"Main/Health Container/Health Text Container/Health Text"

@onready var timer: Label = $Main/Timer/Timer
@onready var bombs: Label = $Main/Bomb/Bombs
@onready var ammo: Label = $Main/Gun/Ammo

@onready var main: Node2D = $Main
@onready var pause: Node2D = $Pause
@onready var death_ui: Panel = $DeathUI
@onready var win_ui: Panel = $WinUI

@export var MainMenu : String
@export var Lobby : String
var paused : bool

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var value = snapped(GameManager.timeout.time_left, 0.1)
	timer.text = str(value)
	ammo.text = str(GameManager.Current_Mag) + "/" + str(GameManager.Max_Mag)
	bombs.text = str(GameManager.Bombs)
	
	health_bar.max_value = GameManager.maxHealth
	health_bar.value = GameManager.health
	health_text.text = str(GameManager.health) + "/" + str(GameManager.maxHealth)
	
	death_ui.visible = GameManager.dead
	win_ui.visible = GameManager.won
	
	if Input.is_action_just_pressed("Pause"):
		if paused:
			paused = false
			Engine.time_scale = 1
			main.visible = true
			pause.visible = false
		else:
			paused = true
			Engine.time_scale = 0
			main.visible = false
			pause.visible = true
			
			
func _on_kill_all_pressed() -> void:
	for enemy: Node in GameManager.Enemies:
		enemy.die()
	GameManager.Enemies.clear()
func _on_give_bomb_pressed() -> void:
	GameManager.Bombs += 1
func _on_kill_self_pressed() -> void:
	GameManager.die()
	
	
func _on_resume_pressed() -> void:
	paused = false
	Engine.time_scale = 1
	main.visible = true
	pause.visible = false
func _on_settings_pressed() -> void:
	pass # Replace with function body.
func _on_quit_pressed() -> void:
	get_tree().change_scene_to_file(MainMenu)
	Engine.time_scale = 1
	GameManager.canMove = true
	GameManager.dead = false
	GameManager.won = false

func _on_restart_pressed() -> void:
	get_tree().change_scene_to_file(Lobby)
	GameManager.canMove = true
	GameManager.dead = false
	GameManager.won = false
