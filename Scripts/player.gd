extends CharacterBody2D

@export var base_speed : float
@export var sprint_speed : float
@export var dash_speed : float
@onready var dash_cooldown: Timer = $Dash_Cooldown
@onready var dashing_check: Timer = $Dashing
var dashing : bool
var canDash : bool

var direction : Vector2

var facing : int
@onready var sprite: AnimatedSprite2D = $Sprite
@onready var outline: AnimatedSprite2D = $Outline
@onready var crank: AnimatedSprite2D = $Crank
@onready var crank_outline: AnimatedSprite2D = $CrankOutline

var Speed : float

var Recoil : float
var recoilCheck : bool

@export var Bomb : PackedScene
@onready var bomb_cd: Timer = $BombCD
var canDrop : bool

var starting : bool
@onready var hitbox: CollisionShape2D = $Hitbox

func _ready() -> void:
	GameManager.player = self
	canDash = true
	facing = 3
	canDrop = true

func _physics_process(delta: float) -> void:
	if starting:
		sprite.play("Walk_2")
		velocity.y = move_toward(velocity.y, base_speed * -1, base_speed/4)
		hitbox.disabled = true
	else:
		hitbox.disabled = false
	if GameManager.dead:
		velocity = Vector2(0, 0)
	if GameManager.canMove:
	#Handle Sprinting
		if Input.is_action_pressed("Sprint"):
			Speed = sprint_speed
		else:
			Speed = base_speed
		# Get movement direction and handle velocity
		var hor_direction := Input.get_axis("Left", "Right")
		var ver_direction := Input.get_axis("Up", "Down")
		direction = Vector2(hor_direction, ver_direction)
		
		if direction:
			velocity.x = move_toward(velocity.x, direction.x * Speed, Speed/4)
			velocity.y = move_toward(velocity.y, direction.y * Speed, Speed/4)
		else:
			velocity.x = move_toward(velocity.x, 0, Speed/12)
			velocity.y = move_toward(velocity.y, 0, Speed/12)
		#Recoil from attacking
		if recoilCheck:
			velocity += position.direction_to(get_global_mouse_position()) * Recoil
			recoilCheck = false
		#Dashing
		if canDash and Input.is_action_just_pressed("Dash") and direction:
			canDash = false
			dashing = true
			dashing_check.start()
			GameManager.invincible = true
		if dashing:
			velocity = dash_speed * direction.normalized()
			
			
	if canDrop and GameManager.Bombs > 0 and Input.is_action_just_pressed("Secondary Fire"):
		var child
		child = Bomb.instantiate()
		add_sibling(child)
		child.position = position
		canDrop = false
		bomb_cd.start()
		GameManager.Bombs -= 1
			
	if GameManager.hitting and !GameManager.invincible:
		hit()
	
	#Handle animation
	if direction.y == 1:
		facing = 3
		sprite.offset.x = 0
		outline.offset.x = 0
		sprite.flip_h = false
		outline.flip_h = false
		crank.flip_h = false
		crank_outline.flip_h = false
		crank.play("Empty")
		crank_outline.play("Empty")
	elif direction.y == -1:
		facing = 2
		sprite.offset.x = 0
		outline.offset.x = 0
		sprite.flip_h = false
		outline.flip_h = false
		crank.flip_h = false
		crank_outline.flip_h = false
		crank.play("Crank_Back")
		crank_outline.play("Crank_Back")
		crank.offset.x = -0.5
		crank_outline.offset.x = -0.5
	elif direction.x != 0:
		facing = 1
		crank.play("Crank_Side")
		crank_outline.play("Crank_Side")
		if direction.x == 1:
			sprite.flip_h = false
			outline.flip_h = false
			crank.flip_h = false
			crank_outline.flip_h = false
			crank.offset.x = -2
			crank_outline.offset.x = -2
			sprite.offset.x = 0
			outline.offset.x = 0
		elif direction.x == -1:
			sprite.flip_h = true
			outline.flip_h = true
			crank.flip_h = true
			crank_outline.flip_h = true
			crank.offset.x = 2
			crank_outline.offset.x = 2
			sprite.offset.x = 0
			outline.offset.x = 0
	if dashing:
		sprite.play("Dash_" + str(facing))
		outline.play("Dash_" + str(facing))
	elif direction and Input.is_action_pressed("Sprint"):
		sprite.play("Run_" + str(facing))
		outline.play("Run_" + str(facing))
	elif direction:
		sprite.play("Walk_" + str(facing))
		outline.play("Walk_" + str(facing))
	else:
		sprite.play("Idle_" + str(facing))
		outline.play("Idle_" + str(facing))
		
	if GameManager.invincible:
		outline.visible = false
		crank_outline.visible = false
	else:
		outline.visible = true
		crank_outline.visible = true
	
	move_and_slide()
	

	

func hit():
	GameManager.health -= GameManager.damage
	GameManager.invincible = true
	GameManager.iframes.start()
	velocity += GameManager.kbDirection * GameManager.knockback
	GameManager.canMove = false
	GameManager.hitstun.start()
	
	if GameManager.health <= 0:
		GameManager.die()

func _on_dashing_timeout() -> void:
	dashing = false
	dash_cooldown.start()
	GameManager.invincible = false
func _on_dash_cooldown_timeout() -> void:
	canDash = true


func _on_bomb_cd_timeout() -> void:
	canDrop = true
