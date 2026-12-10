function gprint(string)
	print("funnyquote:\t" .. string);
end

local quotes = { "We need anime girls in this game", "Minesweeper roguelike dating sim horror game", "Why orb",
  "Multithreading power 🔥",
  "YOU UNLOCK CHARACTERS TO DATE. IM A GENIOUS", "if you leave it in the oven too long it gets burnt", "hip hip hooray" };

QUOTE = quotes[math.random(0, #quotes)];
gprint("generated quote '"..QUOTE .. "'");