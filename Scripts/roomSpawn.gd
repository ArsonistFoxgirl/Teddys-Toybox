extends Node2D

@export var enemy : bool
@export var chest : bool

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var scene
	if !enemy:
		scene = GameManager.EmptyRooms.pick_random()
		var child
		child = scene.instantiate()
		add_child(child)
	if enemy:
		scene = GameManager.EnemyRooms.pick_random()
		var child
		child = scene.instantiate()
		add_child(child)
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
