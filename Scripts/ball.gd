extends RigidBody2D

var current_pos = global_position
var vertical_impulse = randi_range(-30, 30)

const ball_force = 120
const MAX_SPEED := 1000.0

var force_increase = 100

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	apply_impulse(Vector2(ball_force,vertical_impulse))
	

func _process(delta: float) -> void:
	current_pos = global_position
	

func _on_body_entered(body: Node) -> void:
	if not body.is_in_group("paddle"):
		return
	
	var new_speed = min(ball_force + force_increase, MAX_SPEED)
	if global_position.x > 0:
		linear_velocity.x = -new_speed
	else:
		linear_velocity.x = new_speed

	force_increase += 50
