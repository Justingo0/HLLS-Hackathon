extends Control

func exit_game():
	print("game_exit: Exiting game");
	GameManager.music_player.stop();
	GameManager.music_player.stream = null;
	# TODO: save game progress
	
	# tell godot to go die in a hole
	print("Bye!");
	get_tree().quit();

func _process(delta: float) -> void:
	if GameManager.get_approx_runtime() > 0.30:
		exit_game();
