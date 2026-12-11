#This script is called when the game starts so it must be the main scene - cameron
extends Control

func strToBool(str:String):
	if str == "true":
		return true;
	else:
		return false;

func _ready():
	GameManager.debug_enabled = true;
	print("game_loader:\tStarting game...");
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED);
	print("game_loader:\tLoading config...");

	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN);
	GameManager.jump_bind = Luacmds.config_get("jump_bind");
	GameManager.dash_bind = Luacmds.config_get("dash_bind");
	GameManager.up_bind = Luacmds.config_get("up_bind");
	GameManager.down_bind = Luacmds.config_get("down_bind");
	GameManager.left_bind = Luacmds.config_get("left_bind");
	GameManager.right_bind = Luacmds.config_get("right_bind");
	GameManager.drop_bind = Luacmds.config_get("drop_bind");
	GameManager.attack_bind = Luacmds.config_get("attack_bind");
	GameManager.reload_bind = Luacmds.config_get("reload_bind");
	GameManager.interact_bind = Luacmds.config_get("interact_bind");
	GameManager.mouse_sensitivity = Luacmds.config_get("mouse_sensitivity")
	
#	GameManager.godmode = strToBool(Luacmds.config_get("godmode"));
	#GameManager.debug_enabled = strToBool(Luacmds.config_get("debug"));
	if GameManager.godmode:
		print("God mode is on!");
	
	GameManager.change_scene(GameManager.main_scene);
