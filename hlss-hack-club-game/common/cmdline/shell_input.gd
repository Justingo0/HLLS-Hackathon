extends LineEdit


func _ready():
	max_length = 123456;
	grab_focus.call_deferred();
	text = "";

func _process(delta: float) -> void:
	if GameManager.console_open and visible:
		grab_focus();
		
func _on_text_submitted(new_text: String) -> void:
	get_parent().ShellOutputStr += str(Luacmds.eval_cmdline(new_text));
	text = "";

func _on_editing_toggled(toggled_on: bool) -> void:
	if toggled_on:
		text = "";

func _on_focus_exited() -> void:
	grab_focus();
