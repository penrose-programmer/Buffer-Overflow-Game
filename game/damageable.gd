class_name Damageable
extends Node

signal damaged
signal death

var max_health: float
var health: float

func initialise(p_max_health: float, p_health: float = p_max_health):
	max_health = p_max_health
	health = p_health

func damage(x: float) -> void:
	health -= x
	damaged.emit()
	
	if health <= 0.0:
		health = 0.0
		_kill()

func _kill() -> void:
	death.emit()
