extends Area2D

@onready var timer: Timer = $Timer


func _on_body_entered(body: Node2D) -> void:
	print("You Died!")
	
	#change speed of the game.Half speed
	Engine.time_scale = 0.5

	
	
	#death -> body falls off map, zero colisions, bye...
	body.get_node("CollisionShape2D").queue_free()
	timer.start()
	
	


func _on_timer_timeout():
	
	Engine.time_scale = 1
	#player falls off, timer starts 0.6s, than on timeout
	get_tree().reload_current_scene()
