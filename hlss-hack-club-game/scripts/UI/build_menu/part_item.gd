extends Button

@onready var checkmark: TextureRect = $Checkmark

@export var resource:PartsManager
@export var selected:bool = false:
	set(new_value):
		selected = new_value
		if checkmark:
			checkmark.visible = selected

func _ready() -> void:
	button_down.connect(_button_down)
	button_up.connect(_reset)
	mouse_entered.connect(_mouse_hover)
	mouse_exited.connect(_reset)

func _mouse_hover():
	offset_transform_scale = Vector2(1.05,1.05)

func _reset():
	offset_transform_scale = Vector2(1,1)

func _button_down() -> void:
	offset_transform_scale = Vector2(0.95,0.95)
