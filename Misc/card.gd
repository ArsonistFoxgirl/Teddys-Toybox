extends Area2D

@export var healthAdd : int
@export var healthMult : float
@export var healthUp : bool
@export var damageAdd : int
@export var damageMult : float
@export var damageUp : bool
@export var fireRateAdd : float
@export var fireRateMult : float
@export var firerateUp : bool
@export var bombsAdd : int
@export var bombsMult : float
@export var bombsUp : bool

@export var Mult : bool

@export var description : String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_entered(area: Area2D) -> void:
	GameManager.healthAdd += healthAdd
	GameManager.healthMult += healthMult
	GameManager.healthUp = healthUp
	GameManager.damageAdd += damageAdd
	GameManager.damageMult += damageMult
	GameManager.damageUp = damageUp
	GameManager.fireRateAdd += fireRateAdd
	GameManager.fireRateMult += fireRateMult
	GameManager.firerateUp = firerateUp
	GameManager.bombsAdd += bombsAdd
	GameManager.bombsMult += bombsMult
	GameManager.bombsUp = bombsUp
	GameManager.Mult = Mult
	GameManager.card_description = description
	
	GameManager.Bombs = (GameManager.Bombs + bombsAdd) * bombsMult
	GameManager.health = (GameManager.health + healthAdd) * healthMult
	
	GameManager.pickup()
	self.queue_free()
