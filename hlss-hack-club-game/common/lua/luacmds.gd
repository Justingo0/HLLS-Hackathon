extends Node

func get_funny_message():
	#setup lua
	var lua = LuaState.new()
	lua.open_libraries()
	lua.globals.set("NUMBER",Random.roll(1,256)); # idk
	lua.globals.set("DATA_ROOT",ProjectSettings.globalize_path("res://gamedata")); #pass the data folder to the script
	
	var result = lua.do_file("res://lua/funnyquote.lua")
	
	var output = lua.globals.get("QUOTE");# store lua output
	
	if result is LuaError:
		printerr("Error in Lua code: ", result);#oh no lua error :(
		output = str(result);
		
	return output;

func lua_set_music_volume(volume:int):
	GameManager.music_volume = volume / 100.0;
	GameManager.music_player.volume_db = linear_to_db(GameManager.music_volume);

func lua_set_sfx_volume(volume:int):
	GameManager.sfx_volume = volume;

func lua_set_master_volume(volume:int):
	GameManager.master_volume = volume;

func eval_cmdline(input:String) -> String:
	var lua = LuaState.new()
	lua.open_libraries()
	
	var lua_root = ProjectSettings.globalize_path("res://lua/");# create lua-readable path for libraries

	var pattern1 = lua_root.path_join("?.lua");      #idk what this does
	var pattern2 = lua_root.path_join("?/init.lua")
	var package_obj = lua.globals.get("package")
	var current_path = package_obj.get("path")
	package_obj.set("path", current_path + ";" + pattern1 + ";" + pattern2); #it works so idc thanks stackoverflow
	
	lua.globals.set("GDSCRIPT_GLOBAL_CONSOLE_OPEN",GameManager.music_volume);
	lua.globals.set("GDSCRIPT_GLOBAL_MUSIC_VOLUME",GameManager.music_volume);

	lua.globals.set("CMDLINE_IN",input); #pass the input
	lua.globals.set("DATA_ROOT",ProjectSettings.globalize_path("res://gamedata")); #pass the data folder to the script
	lua.globals.set("gdscript_exit_game", GameManager.exit_game);
	lua.globals.set("gdscript_get_funny_message", Luacmds.get_funny_message);
	lua.globals.set("gdscript_set_music_volume", lua_set_music_volume);
	lua.globals.set("gdscript_set_sfx_volume", lua_set_sfx_volume);
	lua.globals.set("gdscript_set_master_volume", lua_set_master_volume);

	var result = lua.do_file("res://lua/cmdline.lua")
	var output = lua.globals.get("CMDLINE_OUT");# store lua output
	
	if result is LuaError:
		printerr("Error in Lua code: ", result);#oh no lua error :(
		return str(result);
		
	return output;
