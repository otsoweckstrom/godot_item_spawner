extends Node3D

@export var spawnables : Array[PackedScene]
@export var spawn_points : Array[NodePath]

func _ready():
	print("Spawner ready with %d objects" % spawnables.size())

func _input(event):
	if Input.is_action_just_pressed("spawn"):
		spawn_random()

func spawn_random():
	if spawnables.is_empty():
		print("No spawnable objects configured")
		return
	
	if spawn_points.is_empty():
		print("No spawn points configured")
		return
	
	var obj = spawnables[randi() % spawnables.size()].instantiate()
	var point = get_node(spawn_points[randi() % spawn_points.size()])
	obj.global_transform.origin = point.global_transform.origin
	
	# Add slight randomization to position and rotation
	obj.global_transform.origin += Vector3(randf_range(-0.5, 0.5), 0, randf_range(-0.5, 0.5))
	obj.rotation.y = randf_range(0, TAU)
	
	get_parent().add_child(obj)
	print("Spawned object at: ", obj.global_transform.origin)