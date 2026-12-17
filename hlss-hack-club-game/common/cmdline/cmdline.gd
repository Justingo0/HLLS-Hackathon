extends Control

var ShellOutputStr:String;

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide();
	
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("key_quote_left"):
		GameManager.console_open = !GameManager.console_open ;
		
	if GameManager.console_open == false:
		return;
		
	if GameManager.console_open and visible == false:
		print("Started interactive shell");
		ShellOutputStr = "Type \"help\" for a list of commands.\n";
		show();
	if GameManager.console_open == false and visible == true:
		print("Exited interactive shell");
		ShellOutputStr = "";
		get_child(1).text = "";
		get_child(2).text = "";
		hide();
