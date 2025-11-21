class_name Invader
extends PlatformerCharacter2D


func _physics_process(delta: float) -> void:
	_apply_gravity(delta)
	move_and_slide()
