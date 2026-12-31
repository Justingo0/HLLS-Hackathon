extends CharacterBody3D

@onready var flashMesh = $BodyRotate/flashMesh
@onready var invincibilityTimer = $InvincibilityTimer
@onready var attack_cooldown: Timer = $AttackCooldown
@onready var melee_cooldown: Timer = $MeleeCooldown
@onready var camera = $"../../Player/Camera3D"
@onready var body_rotate: Node3D = $BodyRotate
@onready var mesh_instance_3d: MeshInstance3D = $BodyRotate/MeshInstance3D

@export var target:Node3D
@export var type:EnemyStats

var speed := 3.0
var health := 100

var knockback := Vector3.ZERO
var invincible := false
var melee_attacking := false

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	if type:
		health = type.health
		speed = type.speed
		attack_cooldown.wait_time = type.attack_cooldown
		melee_cooldown.wait_time = type.melee_cooldown
		attack_cooldown.start()
		mesh_instance_3d.mesh = type.model

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor() and type.behaivor == "Normal":
		velocity += get_gravity() * delta
	
	var targetDirection = target.global_position - global_position
	rotation.y = atan2(-targetDirection.x, -targetDirection.z)
	
	velocity.x = -transform.basis.z.x * speed + -knockback.x
	velocity.z = -transform.basis.z.z * speed + -knockback.z
	
	if type.behaivor == "Normal":
		body_rotate.look_at(Vector3(camera.global_position.x, global_position.y, camera.global_position.z))
	else:
		global_position.y = move_toward(global_position.y, 15, 0.2)
		body_rotate.look_at(Vector3(camera.global_position.x, camera.global_position.y, camera.global_position.z))
	
	knockback = knockback.lerp(Vector3.ZERO, 2 * delta)
	
	move_and_slide()

func takeDamage(damage: int):
	if !invincible:
		invincible = true
		invincibilityTimer.start()
		attack_cooldown.start()
		flash(0.3)
		knockback = -transform.basis.z * 10.0
		health -= damage
		if health <= 0:
			die()

func _on_invincibility_timer_timeout() -> void:
	invincible = false

func die():
	queue_free()

func attack():
	if not attack_cooldown.is_stopped(): return
	attack_cooldown.start()
	
	if type.bullet:
		var bullet = type.bullet.instantiate() as CharacterBody3D
		get_tree().current_scene.add_child(bullet)
		bullet.global_position = global_position+type.firepoint
		if type.behaivor == "Normal":
			bullet.look_at(target.global_position)
			bullet.velocity = -bullet.basis.z * 10
			bullet.damage = type.damage
			bullet.remove_from_group("bullet")
			bullet.add_to_group("enemyBullet")

func melee_attack():
	if not melee_cooldown.is_stopped() or not melee_attacking: return
	melee_cooldown.start()
	target.takeDamage(type.melee_attack)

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
		takeDamage(body.damage)

func _on_hitbox_body_entered(body: Node3D) -> void:
	if body == target:
		melee_attacking = true
		melee_cooldown.start()
		melee_attack()

func _on_hitbox_body_exited(body: Node3D) -> void:
	if body == target:
		melee_attacking = false

func _on_attack_cooldown_timeout() -> void:
	attack()

func _on_melee_cooldown_timeout() -> void:
	melee_attack()
