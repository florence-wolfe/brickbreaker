extends CharacterBody2D


@export var speed = 300.0
@export var speed_increase := 50.0
@export var max_speed := 3000.0

func _ready():
	add_to_group("ball")

	# Start the ball moving at an angle
	velocity = Vector2(0.5, 1).normalized() * speed

func _physics_process(delta: float) -> void:
	var collision = move_and_collide(velocity * delta)

	if collision:
		# Bounce
		velocity = velocity.bounce(collision.get_normal())
		# Increase speed
		speed = min(speed + speed_increase, max_speed)
		velocity = velocity.normalized() * speed

		var collider = collision.get_collider()
		if collider.has_method("hit"):
			collider.hit()
