extends Node

# Environment
var main_scene = "res://scenes/UI/main_menu.tscn" #Scene to load after GameSetup is done
var debug_enabled:bool = true # set in game_loader
var game_name:String = "GameManager.game_name";

# Player


# Game state
var in_game:bool = false
var godmode:bool = true #set in game_loader
var console_open:bool = false; #if this is true the developer console allows the player to type in commands

# Levels
var levels_unlocked: int = 1
var selected_levels = ["res://Scenes/Rooms/Basic/basic_room_1.tscn", "res://Scenes/Rooms/Basic/basic_room_2.tscn", "res://Scenes/Rooms/shop_room.tscn"] as Array

# Config (these are all set by game_loader)

var jump_bind:StringName = ""
var dash_bind:StringName = ""
var left_bind:StringName = ""
var right_bind:StringName = ""
var attack_bind:StringName = ""
var drop_bind:StringName = ""
var up_bind:StringName = ""
var down_bind:StringName = ""
var reload_bind:StringName = ""
var interact_bind:StringName = ""

func change_scene(scene:PackedScene): # requires a packedScene
	get_tree().change_scene_to_packed(scene);
	
func load_and_change_scene(scene:StringName): #loads a packedScene and calls change_scene
	var level = load(scene);
	change_scene(level);


func sleep(seconds: float) -> void:
	await get_tree().create_timer(seconds).timeout;
