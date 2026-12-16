function gprint(string)
  print("funnyquote:\t" .. string);
end

local quotes = { "We need anime girls in this game", "Minesweeper roguelike dating sim horror game", "Why orb",
  "Multithreading power 🔥",
  "YOU UNLOCK CHARACTERS TO DATE. IM A GENIOUS", "if you leave it in the oven too long it gets burnt", "hip hip hooray",
  "I just use it when I know I need it for example when larping I mean lerping I mean larping I mean LERPING @Corny Jokes HELP"
  , "¯\\_(ツ)_/¯Im not artimatologist" };

if NUMBER % #quotes == 0 then
  math.randomseed(os.time())
  NUMBER = math.random(0, #quotes);
end

gprint(str(NUMBER % #quotes));
QUOTE = quotes[NUMBER % #quotes];
--gprint("generated quote '" .. QUOTE .. "'");