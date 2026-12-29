extends CharacterBody3D
# Movement stuff ⬇
@onready var camera = $Camera3D
@onready var dashTimer = $dashTimer
@onready var inDash = false
const speed = 5.0
const dashSpeed = 35.0
const JUMP_VELOCITY = 6.5
const mouseSensitivity = 0.003
const tiltLimit = 60
# Sword nodes ⬇
@onready var sword = $Sword
@onready var animationPlayer = $Sword/AnimationPlayer
# Sword timers ⬇
@onready var hitboxTimer = $Sword/hitboxTimer
@onready var slashCooldown = $Sword/slashCooldown
@onready var comboTimer = $Sword/comboTimer
# Variables relating to sword ⬇
@onready var hitbox = false
var canSlash = true
var slashCount = 0
var slashDamage = 30
# Gun variables + timers ⬇
@onready var fireCooldown = $Gun/fireCooldown
const gunDamage = 25
@export var bullet:PackedScene

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotation.y += -event.relative.x * mouseSensitivity
		camera.rotation.x = clampf(
			camera.rotation.x - event.relative.y * mouseSensitivity,
			-deg_to_rad(tiltLimit),
			deg_to_rad(tiltLimit)
		)
	if event is InputEventKey:
		if event.keycode == KEY_ESCAPE:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var dir = Input.get_vector("left", "right", "forward", "backward")
	var direction := (transform.basis * Vector3(dir.x, 0, dir.y)).normalized()
	if direction and not inDash:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	elif not inDash:
		velocity.x = 0
		velocity.z = 0
	
	if Input.is_action_just_pressed("attack"):
		slash()
	
	if Input.is_action_just_pressed("dash"):
		velocity.x = direction.x * dashSpeed
		velocity.z = direction.z * dashSpeed
		inDash = true
		dashTimer.start()

	if Input.is_action_just_pressed("secondary"):
		fire()

	move_and_slide()
	
func slash():
	if !canSlash: return
	animationPlayer.play("slash" + str(slashCount % 4))
	slashCount += 1
	comboTimer.start()
	slashCooldown.start()
	canSlash = false
	hitbox = true
	hitboxTimer.start()

func _on_combo_timer_timeout() -> void:
	slashCount -= 1
	if slashCount == 3:
		slashCount = 0
		return
	animationPlayer.play("slashReturn" + str(slashCount % 4))
	slashCount = 0

func _on_hitbox_timer_timeout() -> void:
	hitbox = false

func _on_slash_cooldown_timeout() -> void:
	canSlash = true

func _on_sword_body_entered(body: Node3D) -> void:
	if hitbox and body.is_in_group("enemy"):
		body.takeDamage(slashDamage)
		shakeCamera(0.06, 0.1)

func shakeCamera(shakeStrength: float, shakeDuration: float):
	var originalPosition = camera.position
	var elapsedTime = 0
	while elapsedTime < shakeDuration:
		camera.position += Vector3(
			randf_range(-shakeStrength, shakeStrength),
			randf_range(-shakeStrength, shakeStrength),
			0
		)
		await get_tree().create_timer(0.02).timeout
		elapsedTime += 0.02
	camera.position = originalPosition

func _on_dash_timer_timeout() -> void:
	inDash = false

func fire(): 
	var newBullet = bullet.instantiate()
	get_tree().current_scene.add_child(newBullet)
	newBullet.global_position = global_position
	newBullet.rotation.y = rotation.y + 90
	newBullet.velocity = -global_transform.basis.z * 15
