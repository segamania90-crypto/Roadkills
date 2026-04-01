extends TileMap

var spawned = false
var spawner

func _on_visible_on_screen_enabler_2d_screen_entered() -> void:
	if not spawned and spawner != null:
		spawned = true
		spawner.spawn_next_tile(position.x)

func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	if spawned:
		await get_tree().create_timer(2.0).timeout
		queue_free()
