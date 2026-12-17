extends Label

# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	visible = false;
	text = GameManager.funny_msg;
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var tss:int = get_parent().title_sequence_stage;
	visible = (tss==1);
