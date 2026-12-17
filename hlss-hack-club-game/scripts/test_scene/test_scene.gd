extends Node

func _ready():
	GameManager.music_player.stream = load("res://assets/audio/main_theme.ogg");
	GameManager.music_player.play();
	GameManager.music_player.seek(0);
	
func _process(delta: float) -> void:
	if GameManager.music_player.playing == false: #loop da audio
		GameManager.music_player.seek(0);
		GameManager.music_player.play();
