extends Area2D
 
const SPEED = 400.0

func _ready() -> void:
	print("[DEBUG PROCESS: scene 'pipe.tscn' is ready.]") # always add 2trillion debug messages so it looks professional

func _process(delta: float) -> void:
	position.x -= SPEED * delta 

func _on_body_entered(body: Node2D) -> void:
	print("[DEBUG PROCESS: area2d 'pipe' was entered: '_on_body_entered'.]")
	if body is CharacterBody2D:
		get_tree().paused = true # k*ll the innocent bird
		print("[DEBUG PROCESS: area2d 'pipe' was entered by 'CharacterBody2D': 'get_tree().paused = true'.]")
		get_tree().call_deferred("reload_current_scene") # restart
		print("[DEBUG PROCESS: area2d 'pipe' was entered by 'CharacterBody2D': 'get_tree().call_deferred('reload_current_scene')'.]")
		get_tree().paused = false # revive...
		print("[DEBUG PROCESS: area2d 'pipe' was entered by 'CharacterBody2D': 'get_tree().paused = false'.]")
		
