extends Node2D

@export var Common : int
@export var Uncommon : int
@export var Rare : int
@export var Epic : int
@export var Legendary : int
@export var Special : int

var card : PackedScene
var rand : int
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	rand = randi() % 100 + 1


func spawn():
	if rand <= Common:
		card = GameManager.Commons.pick_random()
	elif rand <= (Common + Uncommon):
		card = GameManager.Uncommons.pick_random()
	elif rand <= (Common + Uncommon + Rare):
		card = GameManager.Rares.pick_random()
	elif rand <= (Common + Uncommon + Rare + Epic):
		card = GameManager.Epics.pick_random()
	elif rand <= (Common + Uncommon + Rare + Epic + Legendary):
		card = GameManager.Legendarys.pick_random()
	else:
		card = GameManager.Specials.pick_random()
		
	var sibling
	sibling = card.instantiate()
	add_sibling(sibling)
	sibling.position = self.position
	queue_free()
