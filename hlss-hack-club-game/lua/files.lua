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
        gprint("Could not read file: " .. path .. " because" .. err);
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
        gprint("Could not write file: " .. path .. " because" .. err);
        return;
    end

    file:write(data);
    file:close();
end

if MODE then --  readFile
    DATA_OUT = writeFile(PATH, FILEDAT);
else
    DATA_OUT = readFile(PATH);
end