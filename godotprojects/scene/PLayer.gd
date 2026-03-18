extends KinematicBody

# --- SETTINGS ---
export var walk_speed = 5.0
export var sprint_speed = 8.0
export var crouch_speed = 2.0
export var jump_strength = 12.0
export var gravity = 35.0
export var mouse_sensitivity = 0.2

# --- NODES ---
onready var camera_holder = $CameraHolder
onready var camera = $CameraHolder/Camera
onready var collision_shape = $CollisionShape
onready var tablet_model = $CameraHolder/Camera/TabletHolder/Tablet
onready var prompt_label = get_node_or_null("UI/InteractPrompt")

# --- VARIABLES ---
var velocity = Vector3.ZERO
var camera_rotation_x = 0
var is_crouching = false
var original_collision_height = 1.0

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	
	# Store original collision height
	if collision_shape.shape:
		original_collision_height = collision_shape.shape.height
	
	# Hide tablet initially
	if tablet_model:
		tablet_model.visible = false

func _input(event):
	# Mouse look
	if event is InputEventMouseMotion and Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		rotate_y(deg2rad(-event.relative.x * mouse_sensitivity))
		camera_rotation_x += deg2rad(-event.relative.y * mouse_sensitivity)
		camera_rotation_x = clamp(camera_rotation_x, deg2rad(-90), deg2rad(90))
		camera_holder.rotation.x = camera_rotation_x

func _physics_process(delta):
	handle_input_actions()
	handle_movement(delta)

func handle_input_actions():
	# Tablet toggle (Tab key)
	if Input.is_action_just_pressed("ui_focus_next"):
		if tablet_model:
			tablet_model.visible = !tablet_model.visible
	
	# Escape to unlock mouse
	if Input.is_action_just_pressed("ui_cancel"):
		if Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		else:
			Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	
	# Crouch toggle
	if Input.is_action_just_pressed("crouch"):
		is_crouching = !is_crouching
		update_crouch()

func update_crouch():
	if is_crouching:
		# Crouch - flatten collision and lower camera
		camera.translation.y = -0.5
		if collision_shape.shape:
			collision_shape.shape.height = original_collision_height * 0.3
	else:
		# Stand up
		camera.translation.y = 0.6
		if collision_shape.shape:
			collision_shape.shape.height = original_collision_height

func handle_movement(delta):
	var move_dir = Vector3.ZERO
	
	if Input.is_action_pressed("move_forward"): 
		move_dir -= transform.basis.z
	if Input.is_action_pressed("move_back"): 
		move_dir += transform.basis.z
	if Input.is_action_pressed("move_left"): 
		move_dir -= transform.basis.x
	if Input.is_action_pressed("move_right"): 
		move_dir += transform.basis.x
	
	# Normalize if moving
	if move_dir.length() > 0:
		move_dir = move_dir.normalized()
	
	# Determine speed
	var current_speed = walk_speed
	if is_crouching:
		current_speed = crouch_speed
	elif Input.is_action_pressed("sprint") and not is_crouching:
		current_speed = sprint_speed
	
	# Apply movement
	velocity.x = move_dir.x * current_speed
	velocity.z = move_dir.z * current_speed
	velocity.y -= gravity * delta
	
	# Jump
	if Input.is_action_just_pressed("jump") and is_on_floor() and not is_crouching:
		velocity.y = jump_strength
	
	velocity = move_and_slide(velocity, Vector3.UP)
