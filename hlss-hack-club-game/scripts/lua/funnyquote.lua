function generateFunnyQuote ()
  local quotes = {"We need anime girls in this game","Minesweeper roguelike dating sim horror game", "Why orb",
  "Multithreading power 🔥",
  "Guys, IForgorMyName is right! If we work as a team, anything is possible! @Corny Jokes, the godot project! Uhh, @IForgorMyName™, the soundtrack, @averyeasytorememberusername, the github! @Ronin, the story! And @Ronin, you just be ronin!",
  "YOU UNLOCK CHARACTERS TO DATE. IM A GENIOUS", "if you leave it in the oven too long it gets burnt","hip hip hooray"};

  return quotes.at(random(0,#quotes));
end