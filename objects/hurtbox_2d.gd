class_name HurtBox2D
extends Area2D

@export var stats : ObjectStats

func get_hittable() -> bool:
	return stats.current_health > 0
