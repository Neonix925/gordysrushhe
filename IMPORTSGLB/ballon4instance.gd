# Attach this script to your balloon
extends Spatial

func _ready():
	# Create a new material
	var my_material = SpatialMaterial.new()
	
	# Set its color to red
	my_material.albedo_color = Color(1, 0, 0)  # RGB: Red
	
