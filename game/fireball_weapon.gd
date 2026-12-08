class_name FireballWeapon
extends Node2D

signal fired

@export var fireball_scene: PackedScene

@export var base_damage: float
@export var cooldown_time: float

var cooldown_timer: Timer

func _ready() -> void:
	cooldown_timer = Timer.new()
	add_child(cooldown_timer)
	
	cooldown_timer.timeout.connect(_on_timer_cooldown)
	_restart_timer()

func _restart_timer() -> void:
	cooldown_timer.start(cooldown_time)

func _on_timer_cooldown() -> void:
	_restart_timer()
	fire()

func fire() -> void:
	var instance = fireball_scene.instantiate()
	var target = _get_nearest_enemy()
	instance.target = target
	instance.direction = global_position.direction_to(target.global_position)
	add_child(instance)

func _get_nearest_enemy() -> Node2D:
	var best_enemy: Node2D
	var best_distance: float = INF
	
	for enemy: Node2D in get_tree().get_nodes_in_group("enemies"):
		var d: float = global_position.distance_squared_to(enemy.global_position)
		if d < best_distance:
			best_distance = d
			best_enemy = enemy
	
	return best_enemy
