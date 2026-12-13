extends Control

@export var main_Focus : TextureButton
@export var settings_Focus: TextureButton
@export var quit_Focus: TextureButton

@onready var main_menu: Panel = $"Main Menu"
@onready var settings_menu: Panel = $"Settings Menu"
@onready var quit_menu: Panel = $"Quit Menu"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	main_Focus.has_focus()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if main_menu.visibility_changed and main_menu.visible:
		main_Focus.has_focus()
	if settings_menu.visibility_changed and settings_menu.visible:
		print("settings")
		settings_Focus.has_focus()
	if quit_menu.visibility_changed and quit_menu.visible:
		quit_Focus.has_focus()
		
		
