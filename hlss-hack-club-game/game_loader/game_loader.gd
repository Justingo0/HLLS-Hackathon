#This script is called when the game starts so it must be the main scene - cameron
extends Control

var load_thread: Thread;
var load_complete:bool = false;
var loaded_scene:PackedScene;

func strToBool(str:String):
	if str == "true":
		return true;
	else:
		return false;


func load_data() -> void:
	print("game_loader:\tLoading config...");
	
	#GameManager.godmode = strToBool(Files.config_get("godmode"));
	#GameManager.debug_enabled = strToBool(Files.config_get("debug"));
	if GameManager.godmode:
		print("God mode is on!");

	# Load configs
	GameManager.game_name = "Mutilation";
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
	GameManager.music_volume = Files.config_get("music_volume");
	GameManager.sfx_volume = Files.config_get("sfx_volume");

	GameManager.music_volume = GameManager.music_volume / 100.0;
	GameManager.sfx_volume = GameManager.sfx_volume / 100.0;
	GameManager.console_open = false;

	GameManager.init(); # everything is loaded, then initialise the gamemanager.

	print("game_loader:\tInitializing Random");
	Random.init();

	print("game_loader:\tLoading main scene");
	GameManager.funny_msg = Luacmds.get_funny_message();
	loaded_scene = load(GameManager.main_scene);
	GameManager.main_menu_music =  load("res://assets/audio/title.ogg");

	load_complete = true;

	load_finish.call_deferred("Finished Loading");

func load_finish(result: String) -> void:
	print(result);

func _ready():
	GameManager.debug_enabled = true;
	print("game_loader:\tStarting game...");

	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN);
	GameManager.display_refresh_rate = DisplayServer.screen_get_refresh_rate();
	load_thread = Thread.new()
	# Pass the function as a Callable; use .bind() to pass arguments
	load_thread.start(load_data);

func _process(delta: float):
	if load_complete:
			if load_thread and load_thread.is_started():
				load_thread.wait_to_finish();

			var antiStupidTimer = 0.5 - GameManager.get_approx_runtime();
			if antiStupidTimer > 0.0:
				print("game_loader:\t AntiStupidTimer: " + str(antiStupidTimer));
				GameManager.sleep(antiStupidTimer); #makes the loading screen not look stupid
			
			GameManager.change_scene(loaded_scene);
