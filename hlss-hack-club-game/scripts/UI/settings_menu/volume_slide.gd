extends HSlider

# Called every frame. 'delta' is the elapsed time since the previous frame.
func ready():
	value = GameManager.master_volume * 100;

func _on_value_changed(new_value: float) -> void:
	Luacmds.lua_set_music_volume(new_value); 
