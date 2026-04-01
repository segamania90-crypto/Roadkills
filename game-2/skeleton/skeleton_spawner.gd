extends Node2D

@export var spawn_interval: float = 1.5

func _ready():
	spawn_loop()

func spawn_loop():
	while true:
		await get_tree().create_timer(spawn_interval).timeout
		spawn_skeleton()

func spawn_skeleton():
	var skeleton_scene = load("res://skeleton/skeleton.tscn")
	if skeleton_scene == null:
		return

	var vehicle = get_tree().get_first_node_in_group("vehicle")
	var spawn_x = vehicle.global_position.x + randf_range(800, 1500)

	var sides = [530.0, 600.0, 650.0, 680.0]
	var lane_y = sides[randi() % sides.size()]

	var skeleton = skeleton_scene.instantiate()
	skeleton.global_position = Vector2(spawn_x, lane_y)
	get_tree().root.add_child(skeleton)
