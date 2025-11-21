class_name PlayerInput
extends Node

@export var playerCharacter : Player
@export var shooter : Shooter
@export var actions : PlayerInputActions

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	playerCharacter.direction = Input.get_vector(actions.left, actions.right, actions.up, actions.down)
	
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed(actions.jump):
		playerCharacter.try_jump()

	if event.is_action_pressed(actions.shoot):
		shooter.try_shoot()
