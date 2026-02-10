extends Area2D


#bad practice fo have it above, so we right click and make it a unique name node bottom
@onready var game_manager: Node = %GameManager

@onready var animation_player: AnimationPlayer = $AnimationPlayer

#Signals allow us to code what happes when interactions occur in the game

func _on_body_entered(body):
	game_manager.add_point()
	animation_player.play("pickup")
