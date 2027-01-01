extends Node

# Environment
var main_scene = "res://scenes/UI/main_menu.tscn" #Scene to load after GameSetup is done
var debug_enabled:bool = true; # set in game_loader
var game_name:String = "GameManager.game_name";
var display_refresh_rate:float = 0;
var music_player:AudioStreamPlayer;
var main_menu_music;
var master_volume:float = 0;
var music_volume:float = 0;
var sfx_volume:float = 0;
var exit_game_tscn:PackedScene;

# Player
var player_money:int = 5000
var bought_parts = {}
var parts_used = {}

# Game state
var in_game:bool = false
var godmode:bool; #set in game_loader
var console_open:bool = false; #if this is true the developer console allows the player to type in commands
var funny_msg:String # set by Luacmds.get_funny_message()


# Levels
var selected_levels = ["res://Scenes/Rooms/Basic/basic_room_1.tscn", "res://Scenes/Rooms/Basic/basic_room_2.tscn", "res://Scenes/Rooms/shop_room.tscn"] as Array

# Config (these are all set by game_loader)
var jump_bind:StringName
var dash_bind:StringName;
var left_bind:StringName;
var right_bind:StringName;
var attack_bind:StringName;
var drop_bind:StringName;
var up_bind:StringName;
var down_bind:StringName;
var reload_bind:StringName;
var interact_bind:StringName;

# Helper functions
func change_scene(scene:PackedScene): # requires a packedScene
	music_player.stop();
	music_player.stream = null;
	GameManager.music_player.volume_db = linear_to_db(music_volume);
	get_tree().change_scene_to_packed(scene);
	
func load_and_change_scene(scene:String): #loads a packedScene and calls change_scene
	var level = load(scene);
	change_scene(level);

func exit_game():
	change_scene(exit_game_tscn);

func sleep(seconds: float) -> void:
	OS.delay_msec(seconds *1000);

func get_approx_runtime() -> float:
	return Engine.get_process_frames() / GameManager.display_refresh_rate;

func init():
	music_player = AudioStreamPlayer.new();
	GameManager.music_player.volume_db = linear_to_db(music_volume);
	call_deferred("add_child",music_player);
	print("gamemanager_init\tSet audio volume to ",music_volume);
	print("gamemanager_init\tLoading files");
	exit_game_tscn = load("res://common/game_exit/game_exit.tscn");

	print("gamemanager_init\tReady.");
