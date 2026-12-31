extends Label


# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	text = "null";

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var tss:int = get_parent().title_sequence_stage;
	if tss == 0:
		text = "Created by Juicy Epic Cookie Chompers";
	elif tss == 1:
		hide();
		
