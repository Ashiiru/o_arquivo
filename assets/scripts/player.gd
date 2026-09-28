extends Camera3D
const RAY_LENGTH = 1000

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	pass
	
	
func _input(event):
	
	if event is InputEventMouseButton and event.pressed and event.button_index == 1:
		var camera3d = $"."
		var from = camera3d.project_ray_origin(event.position)
		var to = from + camera3d.project_ray_normal(event.position) * RAY_LENGTH 
		print(to)
		
	if event is CollisionObject3D and event.pressed and event.button_index == 1:
		pass
	
	#https://docs.godotengine.org/en/stable/tutorials/physics/ray-casting.html
	#https://docs.godotengine.org/en/stable/classes/class_collisionobject3d.html#collisionobject3d
