# Inventory.gd - Autoload
extends Node

signal inventory_updated

var slots = []
var max_slots = 5  # 5 slots like you wanted
var selected_slot = 0

func _ready():
	# Initialize empty slots
	for _i in range(max_slots):
		slots.append({
			"item": null,
			"count": 0,
			"icon": null,
			"stack_size": 64
		})

func add_item(item_name, count = 1, icon = null, stack_size = 64):
	# First try to stack with existing items
	for slot in slots:
		if slot.item == item_name and slot.count < slot.stack_size:
			var space = slot.stack_size - slot.count
			var add = min(space, count)
			slot.count += add
			count -= add
			emit_signal("inventory_updated")
			if count <= 0:
				return true
	
	# Then find empty slot
	for i in range(slots.size()):
		if slots[i].item == null:
			slots[i].item = item_name
			slots[i].count = count
			slots[i].icon = icon
			slots[i].stack_size = stack_size
			emit_signal("inventory_updated")
			return true
	
	# Inventory full
	return false

func remove_item(slot_index, count = 1):
	if slot_index < slots.size() and slots[slot_index].item != null:
		slots[slot_index].count -= count
		if slots[slot_index].count <= 0:
			slots[slot_index].item = null
			slots[slot_index].icon = null
		emit_signal("inventory_updated")
		return true
	return false

func get_selected_item():
	return slots[selected_slot]

func select_slot(index):
	if index >= 0 and index < max_slots:
		selected_slot = index
		emit_signal("inventory_updated")

func drop_selected():
	var item = slots[selected_slot]
	if item.item != null:
		# Spawn item in world
		spawn_item_in_world(item.item, item.count)
		remove_item(selected_slot, item.count)

func spawn_item_in_world(item_name, count):
	# Get player position
	var player = get_tree().get_nodes_in_group("player")[0]
	var pos = player.global_transform.origin + player.transform.basis.z * -2
	
	# Load and spawn box scene
	var box_scene = load("res://scenes/PickupBox.tscn")
	var box = box_scene.instance()
	box.global_transform.origin = pos
	box.set_meta("item_name", item_name)
	box.set_meta("count", count)
	get_tree().current_scene.add_child(box)
