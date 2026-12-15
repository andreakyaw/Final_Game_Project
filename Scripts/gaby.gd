extends CharacterBody2D


const SPEED = 100.0
const JUMP_VELOCITY = -400.0

var canMove: bool = true

@onready var animated_sprite = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	# Add the gravity.
	
	if not canMove:
		velocity.x = 0
		return
		
	if not is_on_floor():
		velocity += get_gravity() * delta


	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("Left", "Right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	
	handle_movement_animation(direction)
	
func handle_movement_animation(direction):
	if !velocity:
		animated_sprite.play("idle")
	if velocity:
		animated_sprite.play("walk")
		toggle_flip_sprite(direction)
	
func toggle_flip_sprite(direction):
	if direction == 1:
		animated_sprite.flip_h = false
	if direction == -1:
		animated_sprite.flip_h = true
