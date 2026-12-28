extends CharacterBody3D

var canSlash = true
@onready var slashCooldown = $Sword/slashCooldown
@onready var animationPlayer = $Sword/AnimationPlayer
@onready var camera = $Camera3D
@onready var sword = $Sword
@export var target:Node3D
const speed = 3.0
const JUMP_VELOCITY = 4.5
const tiltLimit = 60

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	var targetDirection = target.global_position - global_position
	rotation.y = atan2(-targetDirection.x, -targetDirection.z)

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var dir = Input.get_vector("left", "right", "forward", "backward")
	var direction := (transform.basis * Vector3(dir.x, 0, dir.y)).normalized()
	if direction:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = 0
		velocity.z = 0
	
	if Input.is_action_just_pressed("attack"):
		slash()
	move_and_slide()
	
func slash():
	if !canSlash: return
	animationPlayer.play("slash")
	slashCooldown.start()
	canSlash = false

func _on_combo_timer_timeout() -> void:
	animationPlayer.play("slashReturn")

func _on_slash_cooldown_timeout() -> void:
	canSlash = true

func takeDamage(damage: int):
	print("ahh I took " + str(damage) + " damage")
