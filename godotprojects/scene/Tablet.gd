# Tablet.gd - Attach to your Tablet model
extends Spatial

enum TabletMode { NORMAL, DOPPELGANGER, CRACKER }
var current_mode = TabletMode.NORMAL
var battery = 100.0
var is_on = true

func _ready():
	# Connect to player's tablet toggle
	pass

func use_doppelganger_mode():
	# Clone employee IDs
	pass

func start_password_cracker(minigame):
	# Launch node-connecting mini-game
	pass

func drain_battery(delta):
	if is_on:
		battery -= delta * 2  # Drain over time
		if battery <= 0:
			die()

func recharge():
	battery = 100
