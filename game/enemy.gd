extends CharacterBody2D

signal enemy_death

@export var enemy_data: EnemyData
@export var hitbox: Area2D

const KNOCKBACK: String = "Knockback"
const RECOVER: String = "Recover"
const DEATH: String = "Death"

var hsm: LimboHSM
var chase_state: LimboState
var knockback_state: LimboState
var death_state: LimboState

var knockback_timer: Timer

var dmg: Damageable
var target: Node2D

# var last_hit: HitData

func _ready() -> void:
	set_name(enemy_data.name)
	
	target = get_tree().get_first_node_in_group("player")
	
	_initialise_hsm()
	_initialise_dmg()
	
	hitbox.area_entered.connect(_on_hitbox_area_entered)
	
	knockback_timer = Timer.new()
	knockback_timer.timeout.connect(_on_knockback_timer_timout)

func _initialise_hsm() -> void:
	hsm = LimboHSM.new()
	add_child(hsm)
	
	chase_state = LimboState.new()
	chase_state.call_on_update(_chase_update)
	hsm.add_child(chase_state)
	
	knockback_state = LimboState.new()
	knockback_state.call_on_update(_knockback_update)
	hsm.add_child(knockback_state)
	
	death_state = LimboState.new()
	hsm.add_child(death_state)
	
	hsm.set_initial_state(chase_state)
	
	hsm.add_transition(chase_state, knockback_state, KNOCKBACK)
	hsm.add_transition(knockback_state, chase_state, RECOVER)
	hsm.add_transition(hsm.ANYSTATE, death_state, DEATH)
	
	hsm.initialize(self)
	hsm.set_active(true)

func _initialise_dmg() -> void:
	dmg = Damageable.new()
	add_child(dmg)
	
	dmg.initialise(enemy_data.max_health)

func _chase_update(delta: float) -> void:
	var move_dir := (target.global_position - global_position).normalized()
	velocity = move_dir * enemy_data.move_speed
	move_and_slide()

func _knockback_update(delta: float) -> void:
	pass

func _on_hitbox_area_entered(area: Area2D) -> void:
	var hit_direction = (area.global_position - global_position).normalized()
	velocity = -hit_direction * enemy_data.knockback
	
	var player := area.get_parent()
	player.dmg.damage(1.0)

func _on_knockback_timer_timout() -> void:
	hsm.dispatch(KNOCKBACK)
