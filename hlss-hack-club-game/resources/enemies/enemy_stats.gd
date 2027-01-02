extends Resource
class_name EnemyStats

@export var model:Mesh
@export var speed:float = 3
@export var health:int = 100
@export var attack_cooldown:float = 0.1
@export var damage:int = 0
@export var bullet:PackedScene
@export var firepoint:Vector3 ## Relative to Enemy
@export_enum("Normal", "Fly") var behaivor:String = "Normal"
@export var melee_attack:bool = false
@export var melee_damage:int = 0
@export var melee_cooldown:float = 0.1
