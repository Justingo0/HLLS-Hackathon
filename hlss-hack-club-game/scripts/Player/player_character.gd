extends CharacterBody3D

@onready var cam_head = $CameraHead
@onready var cam_joint = $CameraHead/CameraJoint
@onready var cam = $CameraHead/CameraJoint/Camera

@export_group("Movement")
@export_range(0,100,1) var SPEED:float
@export_range(0,100,1) var JUMP_VELOCITY:float
@export_subgroup("Gravity")
@export_range(0,100,1) var MAX_GRAIVTY:float = 50
@export_subgroup("Camera")
@export var CAMERA_TILT_LIMIT:float = 80

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		camera_movement(event.screen_relative)

func _physics_process(delta: float) -> void:
	do_gravity(delta)
	movement(delta)
	move_and_slide()

# Acts Gravity on the Player
func do_gravity(delta:float):
	if not is_on_floor():
		velocity.y += get_gravity().y * delta
		# Caps Gravity
		velocity.y = max(velocity.y, MAX_GRAIVTY)

# Moves the Player duh
func movement(delta:float):
	# Gets Player Input and sets the 3D Direction from that
	var input = Input.get_vector(GameManager.left_bind, GameManager.right_bind, GameManager.up_bind, GameManager.down_bind)
	var direction = (cam_head.transform.basis * Vector3(input.x, 0, input.y)).normalized()
	var target_speed = SPEED*10*delta
	# Sets velocity
	velocity.x = target_speed*direction.x
	velocity.y = target_speed*direction.z

func jump():
	velocity.y += JUMP_VELOCITY

func camera_movement(mouse_position:Vector2):
	var direction = mouse_position*GameManager.mouse_sensitivity
	cam_head.rotation.x -= direction.x
	cam_head.rotation.x = clampf(cam_head.rotation.x, -CAMERA_TILT_LIMIT, CAMERA_TILT_LIMIT)
	cam_joint.rotation.y -= direction.y
