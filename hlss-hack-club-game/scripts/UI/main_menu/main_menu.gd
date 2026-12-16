extends Control

# Called when the node enters the scene tree for the first time.
# music drops 6 seconds in
func _ready() -> void:
	var music_player := AudioStreamPlayer.new();
	add_child(music_player);
	music_player.stream = preload("res://assets/audio/title.ogg");
	music_player.play();


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
