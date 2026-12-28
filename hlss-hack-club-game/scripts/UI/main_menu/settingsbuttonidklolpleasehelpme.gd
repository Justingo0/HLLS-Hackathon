extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:		
	var tss:int = get_parent().title_sequence_stage;
	visible = (tss==1);
	
func _on_pressed() -> void:
	print("Settings button pressed");
	GameManager.load_and_change_scene("res://scenes/UI/settings_menu/settings_menu.tscn");
