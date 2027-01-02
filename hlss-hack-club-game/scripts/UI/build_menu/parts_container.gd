extends Control

@onready var template: Button = $Template
@onready var parts_container: HBoxContainer = $Vertical/PartsContainer
@onready var viewport: SubViewport = $Model/Viewport

var parts = [preload("res://resources/parts/data/sword/placeholder_handle.tres"), 
preload("res://resources/parts/data/sword/placeholder_blade.tres"),
preload("res://resources/parts/data/gun/placeholder_gunhandle.tres"),
preload("res://resources/parts/data/gun/placeholder_gunbody.tres")]

var non_handle_types = ["SwordBlade", "GunBody", "GunAcc"]
var has_handle = false
var has_body = false
var type = ""

func _ready() -> void:
	for part in parts:
		var temp = template.duplicate()
		temp.get_node("Name").text = part.name
		temp.name = part.name_id
		temp.text = part.name
		temp.resource = part
		temp.pressed.connect(func():
			if not part.type.contains("Handle") and has_handle == false: return
			
			if temp.selected:
				if part.type.contains("Handle"):
					if has_body: return
					has_handle = false
					type = ""
				else:
					has_body = false
				temp.selected = false
				var deleting_piece = viewport.get_node_or_null(part.type)
				if deleting_piece:
					deleting_piece.queue_free()
				var counter = -1
				for child in parts_container.get_children():
					if child.selected or child == temp:
						counter += 1
					else:
						break
				parts_container.move_child(temp, counter)
				return
			
			if part.type.contains("Gun") and type == "Sword":
				return
			elif part.type.contains("Sword") and type == "Gun":
				return
			
			if part.type.contains("Handle"):
				if has_handle: return
				has_handle = true
			else:
				if has_body: return
				has_body = true
			var piece = part.scene.instantiate()
			piece.name = part.type
			viewport.add_child(piece)
			temp.selected = true
			if part.type.contains("Handle") and part.type.contains("Gun"):
				type = "Gun"
			elif part.type.contains("Sword"):
				type = "Sword"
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

func _on_types_item_selected(index: int) -> void:
	pass # Replace with function body.
