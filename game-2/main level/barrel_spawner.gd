extends Node2D
@export var spawn_interval: float = 15.0

func _ready():
	spawn_loop()

func spawn_loop():
	while true:
		await get_tree().create_timer(spawn_interval).timeout
		spawn_barrel()

func spawn_barrel():
	var barrel_red = load("res://barrels/Red Barrels .tscn")
	var barrel_oil = load("res://barrels/oil_barrel.tscn")
	var scenes = [barrel_red, barrel_oil]
	var scene = scenes[randi() % scenes.size()]
	if scene == null:
		return

	var vehicle = get_tree().get_first_node_in_group("vehicle")
	var spawn_x = vehicle.global_position.x + randf_range(800, 1500)

	var sides = [530.0, 680.0]
	var lane_y = sides[randi() % sides.size()]

	var barrel = scene.instantiate()
	barrel.global_position = Vector2(spawn_x, lane_y)
	get_tree().root.add_child(barrel)
