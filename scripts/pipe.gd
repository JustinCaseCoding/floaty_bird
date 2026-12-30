extends Area2D
 
const SPEED = 400.0

func _ready() -> void:
	print("[DEBUG PROCESS: scene 'pipe.tscn' is ready.]") # always add 2trillion debug messages so it looks professional

func _process(delta: float) -> void:
	position.x -= SPEED * delta
	if position.x < -2000:
		queue_free()
		print("[DEBUG PROCESS: position under limit: object was deleted.]")

func _on_body_entered(body: Node2D) -> void:
	print("[DEBUG PROCESS: a pipe body was entered.]")
	if body is CharacterBody2D:
		get_tree().paused = true # k*ll the innocent bird
		print("[DEBUG PROCESS: area2d 'pipe' was entered by 'CharacterBody2D': paused the game.]")
		get_tree().call_deferred("reload_current_scene") # restart
		print("[DEBUG PROCESS: area2d 'pipe' was entered by 'CharacterBody2D': reloaded the game.]")
		print("[DEBUG PROCESS: area2d 'pipe' was entered by 'CharacterBody2D': HAHAHAHAHA YOU DIED]")
		get_tree().paused = false # revive...
		print("[DEBUG PROCESS: area2d 'pipe' was entered by 'CharacterBody2D': unpaused the game.]")
		


func _on_score_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		print("[DEBUG PROCESS: area2d 'score' was entered by 'CharacterBody2D': updated score.]")
		get_parent().add_score()
		$score.queue_free()
		print("[DEBUG PROCESS: area2d 'score' was entered by 'CharacterBody2D': deleted the score zone.]")
