extends Node

func get_funny_message():
	#setup lua
	var lua = LuaState.new()
	lua.open_libraries()
	lua.globals.set("NUMBER",Random.roll(1,256)); # idk

	var result = lua.do_file("res://lua/funnyquote.lua")
	
	var output = lua.globals.get("QUOTE");# store lua output
	
	if result is LuaError:
		printerr("Error in Lua code: ", result);#oh no lua error :(
		output = str(result);
		
	return output;

func eval_cmdline(input:String):
	var lua = LuaState.new()
	lua.open_libraries()
	
	var lua_root = ProjectSettings.globalize_path("res://lua/");# create lua-readable path for libraries

	var pattern1 = lua_root.path_join("?.lua");      #idk what this does
	var pattern2 = lua_root.path_join("?/init.lua")
	var package_obj = lua.globals.get("package")
	var current_path = package_obj.get("path")
	package_obj.set("path", current_path + ";" + pattern1 + ";" + pattern2); #it works so idc thanks stackoverflow
	
	lua.globals.set("CMDLINE_INPUT",input); #pass the config key to the script
	lua.globals.set("DATA_ROOT",ProjectSettings.globalize_path("res://gamedata")); #pass the data folder to the script
	
	var result = lua.do_file("res://lua/confloader.lua")
	var output = lua.globals.get("CONFIG_OUT");# store lua output
	
	if result is LuaError:
		printerr("Error in Lua code: ", result);#oh no lua error :(
		output = "null";
		get_tree().quit();
		
	return output;
