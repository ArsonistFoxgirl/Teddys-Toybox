extends Control

@onready var red_add: Sprite2D = $RedAdd
@onready var black_add: Sprite2D = $BlackAdd
@onready var red_mult: Sprite2D = $RedMult
@onready var black_mult: Sprite2D = $BlackMult
@onready var health: Sprite2D = $Health
@onready var damage: Sprite2D = $Damage
@onready var fire_rate: Sprite2D = $"Fire Rate"
@onready var bombs: Sprite2D = $Bombs
@onready var label: Label = $Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if GameManager.Mult:
		if GameManager.healthUp:
			health.visible = true
			black_mult.visible = true
		if GameManager.damageUp:
			damage.visible = true
			black_mult.visible = true
		if GameManager.firerateUp:
			fire_rate.visible = true
			red_mult.visible = true
		if GameManager.bombsUp:
			bombs.visible = true
			red_mult.visible = true
	else:
		if GameManager.healthUp:
			health.visible = true
			black_add.visible = true
		if GameManager.damageUp:
			damage.visible = true
			black_add.visible = true
		if GameManager.firerateUp:
			fire_rate.visible = true
			red_add.visible = true
		if GameManager.bombsUp:
			bombs.visible = true
			red_add.visible = true
			
		label.text = GameManager.card_description


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("Primary Fire"):
		GameManager.canMove = true
		self.queue_free()
		
