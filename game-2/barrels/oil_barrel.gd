extends CharacterBody2D

func _ready():
	$CollisionShape2D.disabled = true
	$Area2D/CollisionShape2D.disabled = true
	await get_tree().create_timer(0.5).timeout
	$CollisionShape2D.disabled = false
	$Area2D/CollisionShape2D.disabled = false

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("vehicle"):
		body.explode()
		disappear()

func disappear():
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2.ZERO, 0.5)
	await tween.finished
	queue_free()
