class_name PlatformerCharacter2D
extends CharacterBody2D

signal direction_changed(direction : Vector2)
@export_range(0, 100,.2, "or_greater") var move_speed : float = 120
@export var can_floor_jump: bool = false
@export_range(0, 100, .2, "or_greater") var jump_force : float = 350

var direction : Vector2 :
	set(value):
		if direction == value:
			return
		direction = value
		direction_changed.emit(direction)


func _apply_gravity(delta: float):
	var gravity = get_gravity()
	velocity.x += gravity.x * delta
	velocity.y += gravity.y * delta

## Checks if jump is possible returns true or false depending on success
func try_jump()->bool:
	prints("IS ON FLOOR")
	if can_floor_jump && is_on_floor():
		_jump()
		return true
	return false

## Execute a jump by changing Y velocity
func _jump():
	velocity.y -= jump_force
