extends TextureRect

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var tss:int = get_parent().title_sequence_stage;
	visible = (tss==1);
