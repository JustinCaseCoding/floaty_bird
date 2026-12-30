extends Node2D

const PIPE_SCENE = preload("res://scenes/pipe.tscn") # i love green pipes

func _on_timer_timeout() -> void:
	print("[DEBUG PROCESS: timer in 'main.tscn': signal 'timeout'.]")
	var new_pipe = PIPE_SCENE.instantiate()
	new_pipe.position.x = 1200
	new_pipe.position.y = randf_range(-150.0, 150.0)
	add_child(new_pipe)
