extends Control

@onready var template: Button = $Template
@onready var parts_container: HBoxContainer = $Vertical/PartsContainer
@onready var tab_bar: TabBar = $"../TabBar"
@onready var slot_1: Node3D = $"../Model/Viewport/Slot1"
@onready var slot_2: Node3D = $"../Model/Viewport/Slot2"
@onready var slot_3: Node3D = $"../Model/Viewport/Slot3"
@onready var announcement: Label = $"../Announcement"
@onready var timer: Timer = $"../Announcement/Timer"
@onready var gun_template = preload("res://scenes/weapon_templates/gun_template.tscn")
@onready var sword_template = preload("res://scenes/weapon_templates/sword_template.tscn")

var parts = [preload("res://resources/parts/data/sword/placeholder_handle.tres"), 
preload("res://resources/parts/data/sword/placeholder_blade.tres"),
preload("res://resources/parts/data/gun/placeholder_gunhandle.tres"),
preload("res://resources/parts/data/gun/placeholder_gunbody.tres")]

var non_handle_types = ["SwordBlade", "GunBody", "GunAcc"]
var has_handle = false
var has_body = false
var type = ""

var edited = false

var slots = []
var placed_on = {}

func _ready() -> void:
	slots = [slot_1, slot_2, slot_3]
	for slot in slots:
		if slot == slot_1: continue
		slot.visible = false
	for part in parts:
		var temp = template.duplicate()
		temp.get_node("Name").text = part.name
		temp.get_node("Price").text = "$" + str(part.cost)
		temp.get_node("Actions/Sell").pressed.connect(func():
			if part in GameManager.parts_used and GameManager.bought_parts[part] <= GameManager.parts_used[part]:
				announce("Can't Sell Parts in Use.")
				return
			GameManager.bought_parts[part] -= 1
			temp.get_node("Quantity").text = "x" + str(GameManager.bought_parts[part])
			if GameManager.bought_parts[part] <= 0:
				GameManager.bought_parts.erase(part)
				temp.get_node("Actions/Sell").hide()
				temp.get_node("Quantity").hide()
			GameManager.player_money += part.sell_cost
			)
		temp.get_node("Actions/Buy").pressed.connect(func():
			if GameManager.player_money >= part.cost:
				if not part in GameManager.bought_parts:
					GameManager.bought_parts[part] = 0
				GameManager.bought_parts[part] += 1
				GameManager.player_money -= part.cost
				temp.get_node("Actions/Sell").show()
				temp.get_node("Quantity").show()
				temp.get_node("Quantity").text = "x" + str(GameManager.bought_parts[part]))
		temp.get_node("Used").hide()
		if part in GameManager.bought_parts:
			temp.get_node("Actions/Sell").show()
			temp.get_node("Quantity").show()
			temp.get_node("Quantity").text = "x" + str(GameManager.bought_parts[part])
		else:
			temp.get_node("Actions/Sell").hide()
			temp.get_node("Quantity").hide()
		if part in GameManager.parts_used:
			temp.get_node("Used").show()
			temp.get_node("Used").text = "-" + str(GameManager.parts_used[part])
		temp.name = part.name_id
		temp.text = part.name
		temp.resource = part
		temp.pressed.connect(func():
			if not part in GameManager.bought_parts.duplicate():
				announce("No Available Parts Left.")
				return
			
			if not part.type.contains("Handle") and has_handle == false: 
				announce("Part Requires Handle.")
				return
			#if temp in placed_on.keys() and placed_on[temp] != slots[tab_bar.current_tab]:
			#	return
			
			if slots[tab_bar.current_tab].get_node_or_null(part.main_type) and type[0] == part.type[0]:
				print("GOTEM")
				if part.main_type == "Handle":
					if has_body: return
					has_handle = false
					type = ""
				else:
					has_body = false
				
				GameManager.parts_used[part] -= 1
				temp.get_node("Used").text = "-" + str(GameManager.parts_used[part])
				if GameManager.parts_used[part] <= 0:
					GameManager.parts_used.erase(part)
					temp.get_node("Used").hide()
				
				temp.use_count -= 1
				edited = true
				placed_on.erase(temp)
				var deleting_piece = slots[tab_bar.current_tab].get_node_or_null(part.main_type)
				if deleting_piece:
					deleting_piece.queue_free()
				return
			
			if temp.use_count >= GameManager.bought_parts[part]:
				announce("No Available Parts Left.")
				return
			
			if part.type.contains("Gun") and type == "Sword":
				announce("Incorrect Part Type.")
				return
			elif part.type.contains("Sword") and type == "Gun":
				announce("Incorrect Part Type.")
				return
			
			if part.main_type == "Handle":
				if has_handle:
					announce("Already Contains Handle.") 
					return
				has_handle = true
			else:
				if has_body:
					announce("Already Contains Body.")
					return
				has_body = true
			var piece = part.scene.instantiate()
			piece.name = part.main_type
			piece.editor_description = part.type
			slots[tab_bar.current_tab].add_child(piece)
			temp.use_count += 1
			edited = true
			if not part in GameManager.parts_used:
				GameManager.parts_used[part] = 0
			GameManager.parts_used[part] += 1
			temp.get_node("Used").show()
			temp.get_node("Used").text = "-" + str(GameManager.parts_used[part])
			placed_on[temp] = slots[tab_bar.current_tab]
			if part.main_type == "Handle" and part.type.contains("Gun"):
				type = "Gun"
			elif part.main_type == "Handle" and part.type.contains("Sword"):
				type = "Sword")
		parts_container.add_child(temp)

func announce(text:String, duration:float=1.5):
	timer.start(duration)
	announcement.show()
	announcement.text = text

func _on_timer_timeout() -> void:
	announcement.hide()

func _on_search_bar_text_changed(new_text: String) -> void:
	for part_ui in parts_container.get_children():
		if part_ui.text.to_lower().contains(new_text.to_lower()) and new_text != "":
			part_ui.show()
		elif new_text != "":
			part_ui.hide()
		else:
			part_ui.show()

func _on_tab_bar_tab_changed(tab: int) -> void:
	has_body = false
	has_handle = false
	type = ""
	
	if slots[tab].get_node_or_null("Handle"):
		has_handle = true
		if slots[tab].get_node("Handle").editor_description.contains("Gun"):
			type = "Gun"
		elif slots[tab].get_node("Handle").editor_description.contains("Sword"):
			type = "Sword"
	if slots[tab].get_node_or_null("Body"):
		has_body = true
	
	#print("Tab: ", tab)
	#print("HasBody: ", has_body)
	#print("HasHandle: ", has_handle)
	
	for slot in slots:
		if slot == slots[tab]:
			slot.show()
			continue
		slot.hide()

func _on_save_pressed() -> void:
	if has_handle and has_body and edited:
		var packed_scene = PackedScene.new()
		var selected_slot = slots[tab_bar.current_tab].duplicate()
		
		var temp = sword_template.instantiate() if type == "Sword" else gun_template.instantiate()
		for child in selected_slot.get_children():
			child.owner = null
			selected_slot.remove_child(child)
			temp.add_child(child)
			child.owner = temp
			var coll = child.get_node_or_null("CollisionShape3D")
			if coll:
				coll.owner = null
				child.remove_child(coll)
				temp.add_child(coll)
				coll.owner = temp
			
			if "damage" in child.resource.upgrades:
				temp.damage += child.resource.upgrades["damage"]
			if "firerate" in child.resource.upgrades:
				temp.firerate += child.resource.upgrades["firerate"]
		
		var saving_node = temp
		var result = packed_scene.pack(saving_node)
		if result == OK:
			ResourceSaver.save(packed_scene, "res://scenes/player_weapons/" + slots[tab_bar.current_tab].name + ".tscn")
			edited = false
		temp.queue_free()
