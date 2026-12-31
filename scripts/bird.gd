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
