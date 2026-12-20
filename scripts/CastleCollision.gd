extends Area2D

func _on_body_entered(body):
	print("Something touched the castle: ", body.name)

	if body.is_in_group("player"):
		print("Player detected! You win!")
		get_tree().call_deferred("change_scene_to_file", "res://scenes/win_screen.tscn")
