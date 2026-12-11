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
	#	GameManager.godmode = strToBool(Files.config_get("godmode"));
	#GameManager.debug_enabled = strToBool(Files.config_get("debug"));
	if GameManager.godmode:
		print("God mode is on!");

func _process(delta: float):
	GameManager.jump_bind = Files.config_get("jump_bind");
	GameManager.dash_bind = Files.config_get("dash_bind");
	GameManager.up_bind = Files.config_get("up_bind");
	GameManager.down_bind = Files.config_get("down_bind");
	GameManager.left_bind = Files.config_get("left_bind");
	GameManager.right_bind = Files.config_get("right_bind");
	GameManager.drop_bind = Files.config_get("drop_bind");
	GameManager.attack_bind = Files.config_get("attack_bind");
	GameManager.reload_bind = Files.config_get("reload_bind");
	GameManager.interact_bind = Files.config_get("interact_bind");
	
	print("game_loader:\tInitializing Random");
	Random.init();
	
	print("game_loader:\tLoading main scene");

	var main_scene = load(GameManager.main_scene);
	GameManager.change_scene(main_scene);
