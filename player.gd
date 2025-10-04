extends Area2D

signal hit

var speed = 400 # How fast the player will move (pixels/sec).
var screen_size # Size of the game window.
var velocity = Vector2.ZERO
var can_move = false

func _ready():
	screen_size = get_viewport_rect().size
	hide()

func _process(delta):
	if can_move == true :
		
		if velocity != Vector2.ZERO:
			velocity = velocity.normalized() * speed
			position += velocity * delta
			position = position.clamp(Vector2.ZERO, screen_size)
			$AnimatedSprite2D.play()
		if velocity.x != 0:		
			$AnimatedSprite2D.animation = "walk"
			$AnimatedSprite2D.flip_v = false
			if velocity.x < 0:
				$AnimatedSprite2D.flip_h = true
			else:
				$AnimatedSprite2D.flip_h = false			
		elif velocity.y != 0:
			$AnimatedSprite2D.animation = "up"
			if velocity.y > 0:
				$AnimatedSprite2D.flip_v = true
			else:
				$AnimatedSprite2D.flip_v = false
					  
	else:
		$AnimatedSprite2D.stop()
				
		
	
func _on_up_button_button_up():
	can_move = false

func _on_up_button_button_down():
	print("UP")
	velocity = Vector2.UP
	can_move = true
	
func _on_down_button_button_down():
	print("DOWN")
	velocity = Vector2.DOWN
	can_move = true

func _on_down_button_button_up():
	can_move = false
	
func _on_left_button_button_down():
	print("LEFT")
	velocity = Vector2.LEFT
	can_move = true

func _on_left_button_button_up():
	can_move = false

func _on_right_button_button_down():
	print("RIGHT")
	velocity = Vector2.RIGHT
	can_move = true

func _on_right_button_button_up():
	can_move = false


func _on_body_entered(body):
	hide()
	hit.emit()
	$CollisionShape2D.set_deferred("disabled",true)

func start(pos):
	position = pos
	show()
	$CollisionShape2D.disabled = false
	can_move = false
	velocity = Vector2.ZERO
	
	
