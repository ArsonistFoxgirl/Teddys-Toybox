extends Node

@export var Commons : Array[PackedScene]
@export var Uncommons : Array[PackedScene]
@export var Rares : Array[PackedScene]
@export var Epics : Array[PackedScene]
@export var Legendarys : Array[PackedScene]
@export var Specials : Array[PackedScene]

var healthAdd : int
var healthMult : float = 1
var damageAdd : int
var damageMult : float = 1
var fireRateAdd : float
var fireRateMult : float = 1
var bombsAdd : int
var bombsMult : int = 1

var healthUp : bool
var damageUp : bool
var firerateUp : bool
var bombsUp : bool
var Mult : bool
var card_description : String


@export var maxHealth : int
@export var health : int

@export var damage : int

var Current_Mag : int
var Max_Mag : int

@onready var timeout: Timer = $Timeout
var timer : float
@onready var hitstun: Timer = $Hitstun
var player: CharacterBody2D
var Cam: Camera2D

@onready var iframes: Timer = $Iframes
var invincible : bool
var hitting : bool
var kbDirection : Vector2
var knockback : float

var canMove : bool

var Bombs : int = 5

var Enemies : Array = []

#Debug
var debug : bool

@export var EnemyRooms : Array[PackedScene]
@export var EmptyRooms : Array[PackedScene]

var camPoint : Vector2
var roomCleared : bool
var enemyNumber : int

var entered : bool = false

var starting : bool
@export var GameScene : String

var dead : bool
var won : bool

@export var cardUI : PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	canMove = true
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	maxHealth = (100 + healthAdd) * healthMult
	if dead:
		canMove = false
	
	if enemyNumber == 0:
		roomCleared = true
		Enemies.clear()
	else:
		roomCleared = false
		
	
	
	timer = timeout.time_left
	
	if Input.is_action_just_pressed("Debug"):
		Engine.time_scale = 1
		if debug:
			timeout.paused = false
			debug = false
		else:
			timeout.paused = true
			debug = true
			
	if debug:
		health = 100
		
func pickup():
	print(":3")
	canMove = false
	player.velocity = Vector2(0, 0)
	var sibling
	sibling = cardUI.instantiate()
	Cam.add_child(sibling)
	sibling.position = Vector2(-240, -135)
	
	health = maxHealth
	

func start():
	canMove = false
	player.starting = true
	#start fade out
	get_tree().change_scene_to_file(GameScene)
	Bombs = floor((5 + bombsAdd) * bombsMult)
	health = maxHealth
	timeout.start()
	canMove = true
	Enemies.clear()
	enemyNumber = 0
	#fade in

func die():
	print("Dead lul :3")
	canMove = false
	dead = true
	
func win():
	print("Won lul :3")
	canMove = false
	won = true
	for enemy: Node in Enemies:
		enemy.die()
	Enemies.clear()

func _on_timeout_timeout() -> void:
	die()
	
func _on_iframes_timeout() -> void:
	invincible = false
func _on_hitstun_timeout() -> void:
	canMove = true
