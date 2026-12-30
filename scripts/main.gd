extends Node2D

const PIPE_SCENE = preload("res://scenes/pipe.tscn")


func _on_timer_timeout() -> void:
	print("[DEBUG PROCESS: timer in 'main.tscn': signal '_on_timer_timeout()'.]")
	var new_pipe = PIPE_SCENE.instantiate()
	new_pipe.position.x = 1200
	new_pipe.position.y = randf_range(min_y, max_y)
	if position.x < -200:
		queue_free()
