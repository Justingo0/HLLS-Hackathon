extends LineEdit



# Called every frame. 'delta' is the elapsed time since the previous frame.

func _on_text_submitted(new_text: String) -> void:
	get_parent().ShellOutputStr = get_parent().ShellOutputStr + str(Luacmds.eval_cmdline(new_text));
	text = ""

func _on_editing_toggled(toggled_on: bool) -> void:
	if toggled_on:
		text = ""
