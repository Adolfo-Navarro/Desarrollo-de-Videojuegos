extends RigidBody2D




func _on_activacion_body_entered(body: Node2D) -> void:
	if body == self:
		$"../Estructura/AnimationPlayer".play("SLIDE")
