extends CharacterBody2D

@export var max_speed: float = 250.0
@export var acceleration: float = 1000.0
@export var friction: float = 1200.0
@export var bullet_scene: PackedScene
@export var aim_line_length: float = 150.0
@export var fire_cooldown: float = 0.3
@onready var aim_line: Line2D = $Line2D
@export var max_bullets: int = 6
@export var max_health: int = 5
var current_bullets: int = 6
var can_shoot: bool = true
var health: int
func _ready() -> void:
	#Aim line appearance
	aim_line.width = 2.0
	aim_line.default_color = Color(1, 0.2, 0.2,)
	aim_line.add_point(Vector2.ZERO)
	aim_line.add_point(Vector2.RIGHT * aim_line_length)
	health = max_health
func _physics_process(delta: float) -> void:
	handle_movement(delta)
	handle_aim_and_shoot()
func handle_movement(delta: float) -> void:
	var input_vector := Input.get_vector("move_left", "move_right", "up", "down")
	
	if input_vector != Vector2.ZERO:
		velocity = velocity.move_toward(input_vector * max_speed, acceleration * delta)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, friction * delta)

	move_and_slide()
func handle_aim_and_shoot() -> void:
	var aim_direction := (get_global_mouse_position() - global_position).normalized()
	
	aim_line.set_point_position(1, aim_direction * aim_line_length)
	
	if Input.is_action_just_pressed("shoot"):
		shoot_bullet(aim_direction)

func shoot_bullet(direction: Vector2) -> void:
	if not bullet_scene or current_bullets <= 0 :
		return
	can_shoot = false
	var bullet = bullet_scene.instantiate()
	bullet.global_position = global_position
	bullet.direction = direction
	bullet.rotation = direction.angle()
	get_tree().current_scene.add_child(bullet)
	await get_tree().create_timer(fire_cooldown).timeout
	can_shoot = true
	bullet.bullet_type = GameState.current_bullet_type
func collect_bullet(amount: int = 1) -> void:
	current_bullets = clamp(current_bullets + amount, 0, max_bullets)
func take_damage(amount: int) -> void:
	health -= amount
	if health <= 0:
		die()
func die() -> void:
	get_tree().change_scene_to_file("res://main_menu.tscn")
