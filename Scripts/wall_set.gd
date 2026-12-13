extends Node2D

@export var greybox: TileMapLayer
@onready var door: TileMapLayer = $Doors/Door
@onready var hitboxes: TileMapLayer = $Doors/Hitboxes

var greyboxvisible : bool


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	greybox.enabled = greyboxvisible
	door.enabled = !GameManager.roomCleared
	hitboxes.enabled = !GameManager.roomCleared
