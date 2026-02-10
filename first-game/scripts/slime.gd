extends Node2D



const SPEED = 60
var direction = 1

#Select, drag, hold down cntrl than release
@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var ray_cast_left: RayCast2D = $RayCastLeft

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

# Called every frame. 'delta' is the elapsed time since the previous frame.

func _process(delta):
	
	#Enemy ping ponging back and forth from collisions
	if ray_cast_right.is_colliding():
		direction = -1
		animated_sprite.flip_h = true
		#You can change properties in inspector
		#through the code. Offset flip H, when hit right wall, you look left
	if ray_cast_left.is_colliding():
		direction = 1
		animated_sprite.flip_h = false
	
	position.x += direction * SPEED * delta
	#A really standard way of doing mvoement in games.
	#60 pixels per second
