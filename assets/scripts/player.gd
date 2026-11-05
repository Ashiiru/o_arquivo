extends Camera3D
const RAY_LENGTH = 1000
var lapis = false
var animacao_a_decorrer = false

var lost_life = false

#vidas
var missing_count = 5
var wrong_count = 5

#jornal ref

var journal_scene : PackedScene = preload("res://assets/scenes/jornal.tscn")
var active_journal = null

#boletim ref
var boletim_scene : PackedScene = preload("res://assets/scenes/boletim.tscn")
var active_boletim = null


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	print(wrong_count)
	print(missing_count)
	
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta):
	if lapis == true and animacao_a_decorrer == false:
		var mouse_pos = get_viewport().get_mouse_position()
		var origin = project_ray_origin(mouse_pos)
		var direction = project_ray_normal(mouse_pos)
		var end = origin + direction * RAY_LENGTH
		
		var space_state = get_world_3d().direct_space_state
		var query = PhysicsRayQueryParameters3D.create(origin, end)
		var result = space_state.intersect_ray(query)
		
		if result and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			var collider = result.collider
			var collision_point = result.position #Descobri que posso usar o position.x e position.y para acessar esses vaolres
			if result.collider.is_in_group("papel"):
				var local_pos = result.collider.to_local(result.position)
				
				#manda o sinal para o staticBody3D que por sua vez manda para o sprite do jornal
				collider._riscar(local_pos)
				
			
			
		

	
	
#CLICK DA LAPIS MUDA O BOOL STATE VARIABEL 
func _on_papel_click(_camera: Node, event: InputEvent, _event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		lapis = !lapis
		
		
	
	if lapis == true:
		animacao_a_decorrer = true
		var AnimCameraTop = create_tween()
		AnimCameraTop.tween_property(self, "position", Vector3(0, 0.268, -1.793), 1.0)
		AnimCameraTop.parallel().tween_property(self, "rotation_degrees", Vector3(-90,0 ,0), 1.0)
		#rotation_degrees porque o rotation normal nao usa degrees, usa radians.
		await AnimCameraTop.finished
		animacao_a_decorrer = false
		
		
		
	if lapis == false:
		var AnimCameraOriginal = create_tween()
		AnimCameraOriginal.tween_property(self, "position", Vector3(0, 0 ,-0.674) , 1.0)
		AnimCameraOriginal.parallel().tween_property(self, "rotation_degrees", Vector3(0,0,0), 1.0)
	
	



func _folha_de_papel_input_event(_camera: Node, event: InputEvent, _event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		print("Cliquei no papel!")

		




#sistema de idas
func lost_life_wrong():
	lost_life = true
	wrong_count -= 1
	print("perdeste uma vida agora estás com", wrong_count)
	
func lost_life_missing():
	lost_life = true
	missing_count -= 1
	print("faltou pintar mais azul, perdeste uma vida agora tens ", missing_count)
	
	
func _on_botao_more_journals_click(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		if lost_life == false:
			print("criei um jornal")
			active_journal = journal_scene.instantiate()
			# Damos a referência exata do player (self) ao jornal assim que ele nasce!
			active_journal.player = self
			get_parent().add_child(active_journal)
			active_journal.global_position = Vector3(0, -0.322, -1.772)
		if lost_life == true:
			print("criei um boletim")
			active_boletim = boletim_scene.instantiate()
			#referenciar o player dentro do boletim para poder enviar a variavel do missing e do wrong count
			active_boletim.player = self
			get_parent().add_child(active_boletim) 
			active_boletim.global_position = Vector3(0, -0.332, -1.688)
			#voltamos a dizer que o lost_life é falso para que o player possa criar mais jornais
			lost_life = false

#Para mandar o check Correction para ver se o jornal foi corrigido corretamente
func _on_botao_send_journals_click(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		print("Botao_clicado!")
		#manda o sinal para iniciar a funcao no journal que esta em cena 
		active_journal._check_correction()




#TRANSFERIR VARIAVEIS ENTRE SCRIPTS
	#https://www.youtube.com/watch?v=ZgaM-42xiZg
	#TWEEN	
	#https://docs.godotengine.org/en/stable/classes/class_tween.html
	#RAY CASTING
	#https://docs.godotengine.org/en/stable/tutorials/physics/ray-casting.html
	#https://docs.godotengine.org/en/stable/classes/class_collisionobject3d.html#collisionobject3d
