extends CharacterBody3D

@onready var hitbox: Area3D = $Hitbox
@export var damage:int

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		print("MY MAIN GOAL IS TO BLOW UP")
		for attacker in hitbox.get_overlapping_bodies():
			print(attacker)
			if attacker.is_in_group("player"):
				attacker.takeDamage(damage)
				break
		queue_free()
		return
	move_and_slide()
