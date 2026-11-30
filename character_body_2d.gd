extends CharacterBody2D

@export var speed: float = 100.0
@export var gravity: float = 980.0
@export var jump_force: float = -350.0

func _physics_process(_delta):
	if not is_on_floor():
		velocity.y += gravity * _delta
	
	if (Input.is_action_just_pressed("ui_accept") or Input.is_action_just_pressed("ui_up")) and is_on_floor():
		velocity.y = jump_force
	var direction = Input.get_vector(
		"ui_left",
		"ui_right",
		"ui_up",
		"ui_down"
	)

	velocity.x = direction.x * speed
	move_and_slide()
