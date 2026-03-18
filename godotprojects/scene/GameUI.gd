# GameUI.gd
extends Control

onready var muffin_count = $MuffinPanel/MuffinCount
onready var muffin_icon = $MuffinPanel/MuffinIcon
onready var pickup_prompt = $PickupPrompt

func _ready():
	# Connect to GameManager
	if has_node("/root/GameManager"):
		var result = GameManager.connect("muffin_updated", self, "update_muffin_count")
		if result != OK:
			print("Failed to connect to GameManager")
	
	# Initial update
	update_muffin_count(GameManager.muffin_wrappers)
	
	# Hide prompt at start
	pickup_prompt.visible = false

func update_muffin_count(count):
	muffin_count.text = str(count)
	
	# Simple animation - bounce
	$MuffinPanel.rect_scale = Vector2(1.2, 1.2)
	yield(get_tree().create_timer(0.1), "timeout")
	$MuffinPanel.rect_scale = Vector2(1.0, 1.0)

# Called from Player script
func show_pickup_prompt(show):
	pickup_prompt.visible = show
