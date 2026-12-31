extends CharacterBody3D

@export var damage:int

func _physics_process(_delta: float) -> void:
	move_and_slide()

func _on_lifetime_timeout() -> void:
	queue_free()
