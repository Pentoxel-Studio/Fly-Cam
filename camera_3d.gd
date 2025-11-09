class_name FlyCam
extends Camera3D

@export var accelaration : float = 25.0
@export var movement_speed : float = 5.0
@export var mouse_sensitivity : float = 300.0

var velocity : Vector3 = Vector3.ZERO
var look_direction : Vector2 = Vector2.ZERO

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _process(delta: float):
	
	look_direction.y = clamp(look_direction.y, PI/-2, PI/2)
	set_rotation(Vector3(look_direction.y, look_direction.x, 0))
	
	var current_direction = set_direction()
	
	if current_direction.length_squared() > 0:
		velocity += current_direction * accelaration * delta
	if velocity.length() > movement_speed:
		velocity = velocity.normalized() * movement_speed
		
	translate(velocity * delta)

func _input(event: InputEvent):
	if event is InputEventMouseMotion:
		look_direction -= event.relative / mouse_sensitivity

func set_direction():
	var direction : Vector3 = Vector3()
	if Input.is_action_pressed("front"):
		direction += Vector3.FORWARD
	if Input.is_action_pressed("back"):
		direction += Vector3.BACK
	if Input.is_action_pressed("left"):
		direction += Vector3.LEFT
	if Input.is_action_pressed("right"):
		direction += Vector3.RIGHT
	if Input.is_action_pressed("up"):
		direction += Vector3.UP
	if Input.is_action_pressed("down"):
		direction += Vector3.DOWN
		
	if direction == Vector3.ZERO:
		velocity = Vector3.ZERO
		
	return direction.normalized()
	
