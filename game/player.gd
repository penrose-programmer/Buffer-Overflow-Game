extends CharacterBody2D

@export var max_health: float = 20.0

@export var visuals: Node2D

@export var move_speed: float = 1000.0
var move_input: Vector2

var dmg: Damageable

func _ready() -> void:
	initialise_damageable()

func initialise_damageable() -> void:
	dmg = Damageable.new()
	add_child(dmg)
	
	dmg.initialise(max_health, 5.0)

func _process(delta: float) -> void:
	var horizontal_input: float = Input.get_axis("move_left", "move_right")
	if horizontal_input != 0.0:
		if horizontal_input > 0.0:
			visuals.scale.x = 1.0
		elif horizontal_input < 0.0:
			visuals.scale.x = -1.0

func _physics_process(_delta: float) -> void:
	move_input = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = move_input * move_speed
	move_and_slide()
