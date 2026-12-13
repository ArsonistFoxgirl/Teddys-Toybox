extends Camera2D

@onready var player: CharacterBody2D = %Player
@onready var outside: Sprite2D = $Outside
@onready var outside_2: Sprite2D = $Outside2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position = GameManager.camPoint
	
	GameManager.Cam = self


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if !GameManager.debug:
		position = lerp(position, GameManager.camPoint, 0.05)
	else:
		position = player.position
		
	outside.visible != GameManager.roomCleared
