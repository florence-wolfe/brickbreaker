extends Area2D

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.name == "Ball" or body.is_in_group("ball"):
		game_over()

func game_over():
	print("Game Over!")
	# Option 1: Reload the scene
	get_tree().reload_current_scene()
