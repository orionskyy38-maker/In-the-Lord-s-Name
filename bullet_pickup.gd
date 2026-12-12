extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(_on_body_entered)




func _on_body_entered(body: Node2D) -> void:
	if body.has_method("collect_bullet") and body.current_bullets < body.max_bullets:
		body.collect_bullet(1)
		queue_free()
