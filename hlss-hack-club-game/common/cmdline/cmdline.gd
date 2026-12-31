extends Control

var ShellOutputStr:String;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide();
	ShellOutputStr = "";
	
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("key_quote_left"):
		GameManager.console_open = !GameManager.console_open ;
		
	if GameManager.console_open and visible == false:
		print("Started interactive shell");
		ShellOutputStr = "Type \"help\" for a list of commands.\n";
		show();
		
	if GameManager.console_open == false and visible == true:
		print("Exited interactive shell");
		ShellOutputStr = "";
		get_child(2).text = "";
		get_child(3).text = "";
		hide();


func _on_text_change_rejected(rejected_substring: String) -> void:
	ShellOutputStr+="Maximum character limit reached";
	print("cmdline:\tMaximum character limit reached");
