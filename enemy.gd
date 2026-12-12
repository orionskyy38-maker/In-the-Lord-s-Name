extends CharacterBody2D


@export var speed: float = 400.0
@export var max_health: int = 2
@export var bullet_pickup_scene: PackedScene
@onready var detection_zone: Area2D = $DetectionZone
@export var damage: int = 1
var health: int
var target: Node2D = null
var bullets_stuck: int = 0
var can_move = true
func _ready() -> void:
	health = max_health
	detection_zone.body_entered.connect(_on_detection_zone_body_entered)
	detection_zone.body_exited.connect(_on_detection_zone_body_exited)
	
func _physics_process(_delta: float) -> void:
	if target:
		var direction := (target.global_position - global_position).normalized()
		velocity = direction * speed
		can_move = true
	else:
		velocity = Vector2.ZERO
		can_move = false
	move_and_slide()

func _on_detection_zone_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		target = body

func _on_detection_zone_body_exited(body: Node2D) -> void:
	if body == target:
		target = null
		
func take_damage(amount: int) -> void:
	health -= amount
	bullets_stuck += 1
	if health <= 0:
		die()

func die() -> void:
	if bullet_pickup_scene:
		for i in range(bullets_stuck):
			var pickup = bullet_pickup_scene.instantiate()
			var random_offset = Vector2(randf_range(-16, 16 ), randf_range(-16, 16))
			pickup.global_position = global_position + random_offset
			get_tree().current_scene.call_deferred("add_child", pickup)
	GameState.register_enemy_kill()
	queue_free()
func crucification():
	can_move = false
	await get_tree().create_timer(2.0).timeout
	can_move = true
