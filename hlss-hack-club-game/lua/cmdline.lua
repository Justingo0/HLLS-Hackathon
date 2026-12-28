<<<<<<< Updated upstream
if CMDLINE_INPUT == "funnyquote" then
    CMD_OUT = gdscript_get_funny_message();
elseif  CMDLINE_INPUT == "sayhi" then
    CMD_OUT = "Hello, world!";
end
=======
CMDLINE_OUT = "";

function cprint(str, newln)
    CMDLINE_OUT = CMDLINE_OUT .. str;
    if newln ~= false then
        CMDLINE_OUT = CMDLINE_OUT .. "\n";
    end
end

function log(str)
    print("cmdline:\t" .. str);
end

local in_raw = CMDLINE_IN:gsub("%s+$", "");
log("inraw: '" .. in_raw .. "'");
cprint("> " .. in_raw .. "");
local args = {};


local index = 1; -- keep track of what string is being built
local tmp = "";  -- variable for storing building strings

for i = 1, #in_raw do
    local char = in_raw:sub(i, i);
    if char == " " then
        tmp = tmp:gsub("%s+$", "");
        table.insert(args, index, tmp);
        tmp = "";
        index = index + 1;
    else
        tmp = tmp .. char;
    end
end
table.insert(args, index, tmp);

if args[1] == nil then
    cprint("Internal exception: failed to parse command input");
    log("Internal exception: failed to parse command input");
    return;
end

if args[1] == "" then
    log("User provided no input");
    return;
end

function game()
    if args[2] == nil then
        cprint("Error: missing subbcommand.\nAvailable subbcommands: \n\t'exit'");
        return;
    end

    if args[2] == "exit" then
        log("exiting");
        gdscript_exit_game();
    end
end

function audio_volume(cmd, vol)
    if cmd == "music" then
        gdscript_set_music_volume(vol)
    else
        cprint("Error: unknown subcommand.");
    end
end

function audio()
    if args[2] == nil then
        cprint("Error: missing subbcommand.\nAvailable subbcommands: \n\t'volume'\n\t'play'\n\t'stop'");
        return;
    end
    if args[2] == "volume" then
        audio_volume(args[3], tonumber(args[4]));
    else
        cprint("Error: unknown subcommand.");
    end
end

if args[1] == "funnyquote" then
    cprint(gdscript_get_funny_message());
elseif args[1] == "game" then
    game();
elseif args[1] == "exit" then
    GDSCRIPT_GLOBAL_CONSOLE_OPEN = false;
elseif args[1] == "audio" then
    audio();
elseif args[1] == "sayhi" then
    cprint("Hello, world!");
elseif args[1] == "help" then
    cprint(
    "Commands:\n\tsayhi: says hi\n\tgame: Change game parameters\n\tfunnyquote: prints random quote\n\thelp: prints this message\n\texit: close the console\n\taudio change audio parameters");
else
    cprint("Command '" .. args[1] .. "' not found ");
end
>>>>>>> Stashed changes
