extends CharacterBody2D

const JUMP_VELOCITY = -400.0
# important: you have to set the focus on the windows by clicking it

func _ready() -> void:
	print("[DEBUG PROCESS: scene 'bird.tscn' is ready.]")
func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	if Input.is_action_just_pressed("ui_accept"):
		print("[DEBUG PROCESS: 'ui_accept' was pressed.]") # why didnt it work before i added this debug message to test it -_-
		velocity.y = JUMP_VELOCITY

	move_and_slide()

func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch and event.is_pressed():
		print("[DEBUG PROCESS: function '_input()': screen was touched.]")
		Input.action_press("ui_accept")
		Input.action_release("ui_accept")
		print("[DEBUG PROCESS: function '_input()': 'ui_accept' via InputEventScreenTouch.]")
	elif event is InputEventMouseButton and event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
		velocity.y = JUMP_VELOCITY
		print("[DEBUG PROCESS: function '_input()': 'velocity.y' was set via InputEventMouseButton.]")
