extends Node3D

@onready var spawnTimer = $spawnTimer
@export var enemy:PackedScene
@export var target:Node3D

func _on_spawn_timer_timeout() -> void:
	var newEnemy = enemy.instantiate()
	newEnemy.target = target
	add_child(newEnemy)
	newEnemy.global_position = global_position
