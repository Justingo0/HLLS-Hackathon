extends Control

# Called when the node enters the scene tree for the first time.
# music drops 6 seconds in
var title_sequence_stage:int = 0;


func _ready() -> void:
	GameManager.music_player.stream = GameManager.main_menu_music;
	GameManager.music_player.play();
	GameManager.music_player.bus = &"Music"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	title_sequence_stage = GameManager.get_approx_runtime() >=6;
