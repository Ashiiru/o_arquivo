extends Camera3D
const RAY_LENGTH = 1000
var caneta = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	pass
	
#CLICK DA CANETA MUDA O BOOL STATE VARIABEL 
func _on_caneta_click(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		caneta = !caneta
		print(caneta)

	
	#https://docs.godotengine.org/en/stable/tutorials/physics/ray-casting.html
	#https://docs.godotengine.org/en/stable/classes/class_collisionobject3d.html#collisionobject3d
