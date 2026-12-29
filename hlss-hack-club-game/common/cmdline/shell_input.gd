extends LineEdit


func _ready():
	max_length = 123456;

func _on_text_submitted(new_text: String) -> void:
	get_parent().ShellOutputStr = get_parent().ShellOutputStr + str(Luacmds.eval_cmdline(new_text));
	text = ""

func _on_editing_toggled(toggled_on: bool) -> void:
	if toggled_on:
		text = ""


	#func _on_text_change_rejected(rejected_substring: String) -> void:
		#
