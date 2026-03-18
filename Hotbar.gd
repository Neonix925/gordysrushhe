# Hotbar.gd
extends Control

onready var slots = [
	$Slot1,
	$Slot2,
	$Slot3,
	$Slot4,
	$Slot5
]

var slot_scene = preload("res://scenes/InventorySlot.tscn")

func _ready():
	# Connect to inventory updates
	Inventory.connect("inventory_updated", self, "update_hotbar")
	update_hotbar()
	
	# Number keys 1-5
	for i in range(5):
		var key = str(i + 1)
		InputMap.add_action("slot_" + key)
		var event = InputEventKey.new()
		event.scancode = KEY_1 + i
		InputMap.action_add_event("slot_" + key, event)

func _input(event):
	for i in range(5):
		if Input.is_action_just_pressed("slot_" + str(i + 1)):
			Inventory.select_slot(i)
			update_hotbar()

func update_hotbar():
	var inventory = Inventory.slots
	
	for i in range(slots.size()):
		var slot = slots[i]
		var data = inventory[i]
		
		if data.item != null:
			slot.get_node("Icon").texture = data.icon
			slot.get_node("Count").text = str(data.count)
			slot.get_node("Count").visible = true
		else:
			slot.get_node("Icon").texture = null
			slot.get_node("Count").visible = false
		
		# Highlight selected slot
		if i == Inventory.selected_slot:
			slot.get_node("Selected").visible = true
		else:
			slot.get_node("Selected").visible = false
