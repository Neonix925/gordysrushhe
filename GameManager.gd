# GameManager.gd - AUTOLOAD
extends Node

# Game state
var muffin_wrappers = 0
var current_floor = 1
var tablet_battery = 100.0

# Collected items
var has_slingshot = false
var has_master_key = false
var paw_prints_found = 0

# Signals for UI updates
signal muffin_updated(count)
signal battery_updated(percent)

func _ready():
	print("Game Manager Ready!")

func add_muffin_wrapper(amount = 1):
	muffin_wrappers += amount
	print("Muffin wrappers: ", muffin_wrappers)
	emit_signal("muffin_updated", muffin_wrappers)

func use_battery(amount):
	tablet_battery = max(0, tablet_battery - amount)
	emit_signal("battery_updated", tablet_battery)
	
	if tablet_battery <= 0:
		trigger_tablet_death()

func trigger_tablet_death():
	print("TABLET DIED! Find a recharge station!")
	# Make tablet unusable, play scary sound
	# Stalker gets alerted

func find_paw_print():
	paw_prints_found += 1
	print("Paw prints: ", paw_prints_found, "/7")
	
	if paw_prints_found >= 7:
		unlock_master_key()

func unlock_master_key():
	has_master_key = true
	print("MASTER KEY UNLOCKED! No more battery drain!")
