extends Control

@onready var template: Button = $Template
@onready var parts_container: HBoxContainer = $Vertical/PartsContainer
@onready var viewport: SubViewport = $"../Model/Viewport"

var parts = [preload("res://resources/parts/data/placeholder_handle.tres"), preload("res://resources/parts/data/placeholder_blade.tres")]

func _ready() -> void:
	for part in parts:
		var temp = template.duplicate()
		temp.get_node("Label").text = part.name
		temp.name = part.name_id
		temp.text = part.name
		temp.resource = part
		temp.pressed.connect(func():
			if temp.selected:
				temp.selected = false
				var deleting_piece = viewport.get_node_or_null(part.type)
				if deleting_piece:
					deleting_piece.queue_free()
				var counter = 0
				for child in parts_container.get_children():
					if child.selected or child == temp:
						counter += 1
					else:
						break
				parts_container.move_child(temp, counter)
				return
			var piece = part.scene.instantiate()
			piece.name = part.type
			viewport.add_child(piece)
			temp.selected = true
			parts_container.move_child(temp, 0))
		parts_container.add_child(temp)

func _on_search_bar_text_changed(new_text: String) -> void:
	for part_ui in parts_container.get_children():
		if part_ui.text.to_lower().contains(new_text.to_lower()) and new_text != "":
			part_ui.visible = true
		elif new_text != "":
			part_ui.visible = false
		else:
			part_ui.visible = true
