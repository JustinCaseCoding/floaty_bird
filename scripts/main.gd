extends Node2D

const PIPE_SCENE = preload("res://scenes/pipe.tscn") # i love green pipes
var score: int = 0

func _on_timer_timeout() -> void:
	print("[DEBUG PROCESS: timer in 'main.tscn': signal 'timeout'.]")
	var new_pipe = PIPE_SCENE.instantiate()
	new_pipe.position.x = 200 # change this for time of pipes to enter screen
	new_pipe.position.y = randf_range(-150.0, 150.0)
	add_child(new_pipe)
	
func add_score() -> void:
	score += 1
	$score_layer/score.text = str(score)
