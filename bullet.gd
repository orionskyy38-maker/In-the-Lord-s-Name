extends Area2D

@export var speed: float = 650.0
@export var damage: int = 1
var direction: Vector2 = Vector2.RIGHT
var bullet_type: GameState.bullet_type = GameState.bullet_type.NORMAL
var pierce_count: int = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(_on_body_entered)
	apply_upgrade_stats()
	await get_tree().create_timer(2.0).timeout
	queue_free()

func apply_upgrade_stats() -> void:
	match bullet_type:
		GameState.bullet_type.NORMAL:
			damage = 1
			speed = 650.0
		GameState.bullet_type.PIERCING:
			damage = 3
			speed = 500.0
			pierce_count = 2
			modulate = Color(0.6, 0.6, 0.8)
		GameState.bullet_type.HOLY:
			damage = 2
			speed = 850.0 
			modulate = Color(0.4, 0.6, 1.4)

func _physics_process(delta: float) -> void:
	position += direction * speed * delta 


func _on_body_entered(body: Node2D) -> void:
	if body.has_method("take_damage"):
		body.take_damage(damage)
		
		if bullet_type == GameState.bullet_type.HOLY and body.has_method("crucification"):
			body.crucification(2.5)
			
