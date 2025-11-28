extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D: # Anotar esto
		get_tree().call_deferred("change_scene_to_file","res://escenas/escena_2.tscn")
		
		#get_tree().change_scene_to_file("res://escenas/escena_2.tscn") # Anotar esto
		# :)
