extends CharacterBody2D


const SPEED = 300.0



func _physics_process(delta: float) -> void:
	var direction = Input.get_axis("up","down")
	position.y += direction * SPEED * delta
	position.y = clamp(position.y, -230.0, 230.0)  # adjust to your screen
