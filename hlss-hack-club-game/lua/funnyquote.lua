function gprint(string)
  print("funnyquote:\t" .. string);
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

local splashes = readFile(DATA_ROOT .. "/splashes");

local quotes = {};         -- list of commands from the init file

local index = 1;           -- keep track of what string is being built

local tmp = "";            -- variable for storing building strings

for i = 1, #splashes do
  local char = splashes:sub(i, i);
  if char ~= "\n" and i < #splashes then
    tmp = tmp .. char;
  elseif i >= #splashes then
    if char ~= "\n" then
      tmp = tmp .. char;
    else
      table.insert(quotes, index, tmp)
      index = index + 1;
      tmp = "";
    end
  else
    table.insert(quotes, index, tmp)
    index = index + 1;
    tmp = "";
  end
end

if (NUMBER % #quotes) == 0 then
  print("Index was 0!");
  NUMBER = 2;
end

gprint(str(NUMBER % #quotes));
QUOTE = quotes[NUMBER % #quotes];
--gprint("generated quote '" .. QUOTE .. "'");
