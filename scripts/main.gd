extends Node2D

const PIPE_SCENE = preload("res://scenes/pipe.tscn") # i love green pipes
const SAVE_PATH = "user://highscore.save"
var score: int = 0
var high_score: int = 0 # if u have over 200 u are the master of floating

func _ready() -> void:
	print("[DEBUG PROCESS: scene 'main.tscn' is ready.]")
	get_tree().paused = true
	load_highscore()
	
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
	if score > high_score:
		high_score = score
		$score_layer/highscore.text = str(high_score)
		save_highscore()
	
func save_highscore() -> void:
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	file.store_var(high_score)
	file.close()
	print("[DEBUG PROCESS: function 'save_highscore()': highscore was saved.]")

func load_highscore() -> void:
	if FileAccess.file_exists(SAVE_PATH):
		var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
		high_score = file.get_var()
		file.close()
		$score_layer/highscore.text = str(high_score)
	else:
		print("[DEBUG PROCESS: function 'load_highscore()': highscore file does not exist, skipped.]")
		print("[DEBUG PROCESS: function 'load_highscore()': highscore was loaded.]") # whoever reads this is dumb
