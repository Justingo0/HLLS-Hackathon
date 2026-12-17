extends Polygon2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	color = Color8(0,0,0,255);


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var tss:int = get_parent().title_sequence_stage;
	if tss == 0:
		color = Color8(0,0,0,255);
	elif tss == 1:
		color = Color8(0,0,0,128);
