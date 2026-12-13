extends Button

@export var GameScene : String

func _ready() -> void:
	grab_focus()
	
	
func _process(delta: float) -> void:
	if self.button_pressed:
		print("Start")
		start_game()
		
		
func start_game():
	get_tree().change_scene_to_file(GameScene)
	
	
