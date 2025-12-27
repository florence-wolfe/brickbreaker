extends StaticBody2D

@export var health := 1
@export var points := 10

func hit():
	health -= 1
	if health <= 0:
		queue_free()
