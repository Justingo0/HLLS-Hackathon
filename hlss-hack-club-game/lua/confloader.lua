function gprint(string)
	print("configloader:\t" .. string);
end

function readFile(path) -- simple wrapper function for reading from kv
	if string == nil or path == nil then
		gprint("readFile(): Not enough arguments");
		return "nil";
	end
	local file = assert(io.open(path, "r"));
	if not file then
		gprint("Could not open file: " .. path);
	end
	local out = file:read("*all");
	file:close();
	return out;
end

function writeFile(path, data) -- simple wrapper function for writing to kv
	if string == nil or path == nil then
		gprint("writeFile(): Not enough arguments");
		return "nil";
	end
	local file, err = io.open(path, "w");
	if not file then
		gprint("Could not open file: " .. path .. " because" .. err);
		return;
	end

	file:write(data);
	file:close();
end

-- require("run-n-gun-game.Resources.lua.libraries.dkjson");

CONFIG_OUT = 0; -- global variable that godot will read from

local json = require("lua.libraries.dkjson");

print(DATA_ROOT);

local json_str = readFile(DATA_ROOT .. "/settings.json");

if CONFIG_TYPE == false then -- if loading a value
	gprint("Loading configuration key: " .. CONFIG_KEY);
	local dat = json.decode(json_str);
	CONFIG_OUT = dat[CONFIG_KEY];
	gprint("Finished loading value from key: " .. CONFIG_KEY);
else -- if writing a value
	gprint("Config writing is not implemented yet!"); -- lol fix this
	-- gprint("Writing configuration key: " .. CONFIG_KEY);

	-- gprint("Finished writing value from key: " .. CONFIG_KEY);
end
