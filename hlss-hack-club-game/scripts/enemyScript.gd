extends CharacterBody3D

@onready var flashMesh = $flashMesh
var canSlash = true
@onready var invincibilityTimer = $Sword/invincibilityTimer
var invincible = false
@onready var slashCooldown = $Sword/slashCooldown
@onready var animationPlayer = $Sword/AnimationPlayer
@onready var camera = $Camera3D
@onready var sword = $Sword
@export var target:Node3D
const speed = 3.0
const JUMP_VELOCITY = 4.5
const tiltLimit = 60
var knockback = Vector3.ZERO
var health = 100

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	var targetDirection = target.global_position - global_position
	rotation.y = atan2(-targetDirection.x, -targetDirection.z)
	
	
	
	velocity.x = -transform.basis.z.x * speed + -knockback.x
	velocity.z = -transform.basis.z.z * speed + -knockback.z
	
	knockback = knockback.lerp(Vector3.ZERO, 2 * delta)
	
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
	if !invincible:
		invincible = true
		invincibilityTimer.start()
		flash(0.3)
		knockback = -transform.basis.z * 10.0
		health -= 30
		if health <= 0:
			die()

func _on_invincibility_timer_timeout() -> void:
	invincible = false

func die():
	queue_free()

func flash(duration: float):
	var timeElapsed = 0.0
	var timeStep = 0.04
	while timeElapsed < duration:
		await get_tree().create_timer(timeStep).timeout
		flashMesh.visible = true
		await get_tree().create_timer(timeStep).timeout
		flashMesh.visible = false
		timeElapsed += timeStep * 2

func _on_body_body_entered(body: Node3D) -> void:
	print("I'm being touched")
	if body.is_in_group("bullet"):
		if !invincible:
			invincible = true
			invincibilityTimer.start()
			body.queue_free()
			flash(0.3)
			health -= 30
			if health <= 0:
				die()
