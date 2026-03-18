# MuffinWrapper.gd
extends RigidBody

var collected = false

func _ready():
	# Remove the body_entered signal - we don't need it anymore!
	# Just floating animation
	set_physics_process(true)

func _physics_process(delta):
	if not collected:
		# Simple floating animation
		translation.y += sin(OS.get_ticks_msec() * 0.005) * 0.001
		rotation.y += delta * 0.5

# This is called when player looks at it (from Player.gd)
func on_look_at():
	# Just exists so player knows it's interactable
	# Could highlight the object here
	pass

# This is called when player presses E
func collect():
	if collected:
		return
	
	collected = true
	print("Muffin wrapper collected!")
	
	# Tell GameManager
	if has_node("/root/GameManager"):
		GameManager.add_muffin_wrapper(1)
	
	# Visual feedback
	hide()
	
	# Remove after a delay
	queue_free()
