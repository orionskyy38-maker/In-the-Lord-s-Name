extends Node
signal boss_unlocked
var enemy_kills: int = 0
var kills_needed_for_boss: int = 13
var flags: Dictionary = {}
enum bullet_type {NORMAL, PIERCING, HOLY}
var current_bullet_type: bullet_type = bullet_type.NORMAL
var unlocked_bullets: Array[bullet_type] = [bullet_type.NORMAL] 
func register_enemy_kill() -> void:
	enemy_kills += 1
	
	if enemy_kills > kills_needed_for_boss and not get_flag("boss_spawned"):
		set_flag("boss_spawned", true)
		boss_unlocked.emit()
func set_flag(key: String, value: bool = true) -> void:
	flags[key] = value
	
func get_flag(key: String) -> bool:
	return flags.get(key, false)

func unlock_bullet_type(new_type = bullet_type) -> void:
	if not unlocked_bullets.has(new_type):
		unlocked_bullets.append(new_type)
	current_bullet_type = new_type
