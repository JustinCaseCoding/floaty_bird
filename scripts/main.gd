extends Node2D

const PIPE_SCENE = preload("res://scenes/pipe.tscn") # i love green pipes
var score: int = 0

func _ready() -> void:
	print("[DEBUG PROCESS: scene 'main.tscn' is ready.]")
	get_tree().paused = true
	
func _on_start_pressed() -> void:
	print("[DEBUG PROCESS: button 'start' was pressed: unpaused.]")
	print("[DEBUG PROCESS: button 'start' was pressed: hid UI layer.]")
	get_tree().paused = false
	$ui_layer.hide()
	
func _on_quit_pressed() -> void:
	print("[DEBUG PROCESS: button 'quit' was pressed: quit.]")
	get_tree().quit()

func _on_timer_timeout() -> void:
	print("[DEBUG PROCESS: timer in 'main.tscn': signal 'timeout'.]")
	var new_pipe = PIPE_SCENE.instantiate()
	new_pipe.position.x = 200 # change this for time of pipes to enter screen
	new_pipe.position.y = randf_range(-150.0, 150.0)
	add_child(new_pipe)
	
func add_score() -> void:
	score += 1
	$score_layer/score.text = str(score)
