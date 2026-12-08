extends CharacterBody2D

var speed: float = 1500.0
var turn_rate: float = 8.0
var lifetime: float = 2.0
var damage: float = 1.0

var target: Node2D
var direction: Vector2 = Vector2.RIGHT

func _ready() -> void:
	rotation = direction.angle()
	get_tree().create_timer(lifetime).timeout.connect(queue_free)

func _physics_process(delta: float) -> void:
	if not is_instance_valid(target):
		target = _get_nearest_enemy()
	
	if target:
		var target_dir := global_position.direction_to(target.global_position)
		var target_angle := direction.angle_to(target_dir)
		var max_step := turn_rate * delta
		direction = direction.rotated(clampf(target_angle, -max_step, max_step))
	rotation = direction.angle()
	velocity = direction * speed
	move_and_slide()

func _get_nearest_enemy() -> Node2D:
	var best_enemy: Node2D
	var best_distance: float = INF
	
	for enemy: Node2D in get_tree().get_nodes_in_group("enemies"):
		var d: float = global_position.distance_squared_to(enemy.global_position)
		if d < best_distance:
			best_distance = d
			best_enemy = enemy
	
	return best_enemy
