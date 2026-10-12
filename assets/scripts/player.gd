extends Camera3D
const RAY_LENGTH = 1000
var caneta = false
var animacao_a_decorrer = false



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta):
	if caneta == true and animacao_a_decorrer == false:
		pass
		#TENHO DE ESCREVER AQUI A LOGICA PARA RISCAR 
	
#CLICK DA CANETA MUDA O BOOL STATE VARIABEL 
func _on_caneta_click(_camera: Node, event: InputEvent, _event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		caneta = !caneta
		print("caneta ligada:", caneta)
		
	
	if caneta == true:
		animacao_a_decorrer = true
		var AnimCameraTop = create_tween()
		AnimCameraTop.tween_property($".", "position", Vector3(0, 0.268, -1.793), 1.0)
		AnimCameraTop.parallel().tween_property($".", "rotation_degrees", Vector3(-90,0 ,0), 1.0)
		
		await AnimCameraTop.finished
		animacao_a_decorrer = false
		
		
		
	if caneta == false:
		var AnimCameraOriginal = create_tween()
		AnimCameraOriginal.tween_property($".", "position", Vector3(0, 0 ,-0.674) , 1.0)
		AnimCameraOriginal.parallel().tween_property($".", "rotation_degrees", Vector3(0,0,0), 1.0)
	
	
	#rotation_degrees porque o rotation normal nao usa degrees
	#https://docs.godotengine.org/en/stable/classes/class_tween.html
	#https://docs.godotengine.org/en/stable/tutorials/physics/ray-casting.html
	#https://docs.godotengine.org/en/stable/classes/class_collisionobject3d.html#collisionobject3d
