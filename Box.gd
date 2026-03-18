extends StaticBody

# PREMADE BOX - JUST SITS THERE LOOKING PRETTY
class_name PremadeBox

func _ready():
	# Make sure collision is enabled
	collision_layer = 1
	collision_mask = 1
	
	print("✅ Premade box placed and ready")

# Optional: Make it spin or something if you want
# func _process(delta):
#     rotate_y(delta * 0.5)  # Spins slowly
