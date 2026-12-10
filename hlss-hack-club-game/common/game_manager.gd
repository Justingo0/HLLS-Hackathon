extends Node

# Environment
var main_scene = "res://Scenes/UI/title_screen.tscn" #Scene to load after GameSetup is done
var debug_enabled:bool = true # set in game_loader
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

func get_funny_message():
	#setup lua
	var lua = LuaState.new()
	lua.open_libraries()
	
	var result = lua.do_file("res://Resources/lua/confloader.lua")
	var output = lua.globals.get("MESSAGE");# store lua output
	
	if result is LuaError:
		printerr("Error in Lua code: ", result)#oh no lua error :(
		get_tree().quit()
		
	return output;

func eval_cmdline(input:String):


func config_get(key:String):#this function gets the value of a key from the config / settings
	#setup lua
	var lua = LuaState.new()
	lua.open_libraries()
	
	var lua_root = ProjectSettings.globalize_path("res://Resources/lua/")# create lua-readable path for libraries

	var pattern1 = lua_root.path_join("?.lua")      #idk what this does
	var pattern2 = lua_root.path_join("?/init.lua")
	var package_obj = lua.globals.get("package")
	var current_path = package_obj.get("path")
	package_obj.set("path", current_path + ";" + pattern1 + ";" + pattern2) #it works so idc thanks stackoverflow
	
	lua.globals.set("CONFIG_KEY",key) #pass the config key to the script
	lua.globals.set("DATA_ROOT",ProjectSettings.globalize_path("res://Resources/Data")) #pass the data folder to the script
	lua.globals.set("CONFIG_TYPE",false) #tell the loader that it should load the value
	
	var result = lua.do_file("res://Resources/lua/confloader.lua")
	var output = lua.globals.get("CONFIG_OUT");# store lua output
	
	if result is LuaError:
		printerr("Error in Lua code: ", result)#oh no lua error :(
		printerr("Loading config key '" + key +"' failed");
		get_tree().quit()
		
	return output;

func config_set(key:String,value):#this function stores a value into a key from the config / settings
	#setup lua
	var lua = LuaState.new()
	lua.open_libraries()
	var lua_root = ProjectSettings.globalize_path("res://Resources/lua/")# create lua-readable path for libraries
	
	var pattern1 = lua_root.path_join("?.lua")      #idk what this does
	var pattern2 = lua_root.path_join("?/init.lua")
	var package_obj = lua.globals.get("package")
	var current_path = package_obj.get("path")
	package_obj.set("path", current_path + ";" + pattern1 + ";" + pattern2) #it works so idc thanks stackoverflow
	
	lua.globals.set("DATA_ROOT",ProjectSettings.globalize_path("res:///gamedata")) #pass the data folder to the script
	lua.globals.set("CONFIG_KEY",key) #pass the config key to the script
	lua.globals.set("CONFIG_TYPE",true) #tell the loader that it should store the value
	lua.globals.set("CONFIG_VALUE",value) #pass the config key to the script
	
	var result = lua.do_file("res://Resources/lua/confloader.lua")
	var output = lua.globals.get("CONFIG_OUT");# store lua output
	
	if result is LuaError:
		printerr("Error in Lua code: ", result)#oh no lua error :(
		printerr("Loading config key '" + key +"' failed");
		get_tree().quit()
		
	return output;
