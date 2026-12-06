extends Camera3D
const RAY_LENGTH = 1000
var lapis = false
var animacao_a_decorrer = false

var lost_life = false

var game_started = false
#variaveis para o zoom
var current_fov : float  = 75.0
var target_fov : float = 40.0
var zooming_fov : bool = false

#dia 4
@export var day_4_art : CanvasLayer = null


#camera preview
@export var camera_preview : SubViewportContainer = null
var _is_camera_preview_visible : bool = false

#vidas
var missing_count = 5
var wrong_count = 5

@onready var button_send_journals : MeshInstance3D = $"../Vent_send/botao right/botao_animar"
#sistema diario ref
@onready var button_more_journals : MeshInstance3D = $"../Vent/botao  left/botao_animar"
@onready var daily_update_menu : CanvasLayer = $"../daily_update"
var excessive_correction_daily : int = 0
var negligent_correction_daily : int = 0
var well_correction_daily : int = 0
#jornal ref

var journal_scene : PackedScene = preload("res://assets/scenes/jornal.tscn")
var active_journal = null

#boletim ref
var boletim_scene : PackedScene = preload("res://assets/scenes/boletim.tscn")
var active_boletim = null


#var instrucoes
var instrucoes_scene : PackedScene = preload("res://assets/scenes/instrucoes.tscn")
var first_of_the_day : bool = true
var active_instrucoes = null

var is_journal_in_scene = false

#estas variaveis controlam se os jornais foram instanciados ou nao

var day = 1
var journal_manager = [1,2,3,4,5]
var journal_assigned : int 
var journal_instantiated : int
var journal_ready_to_send = false
#variavel necessaria apra calcular o risco do rato entre as cenas
var last_local_pos = null


#variavel shift pressed
var ponto_a = null
var shift_start_pos = null
var mouse_down = false
var ponto_intermedio = null
var shift_linha_usada : bool = false
var ultimo_ponto_ancora = null


#better drag
var dragging_body : RigidBody3D = null
var added_clolision : bool = true


#area_send_journals
@export var send_journals_area : Area3D = null


#Animated Cursor
@export var anim_cursor : AnimatedSprite2D = null
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.
	print(wrong_count)
	print(missing_count)
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	
#func traçar linha reta! Coloquei isto numa funcao a parte para evitar problemas com a primeira como estava a verificar	
func _lock_straight_line(collider, ponto_inicial: Vector3, ponto_final: Vector3, max_passos: int = 80) -> void:
	var distancia = ponto_inicial.distance_to(ponto_final)
	var passos = clamp(int(distancia / 0.005), 1, max_passos)
	AudioManager.create_audio(SoundEffect.SOUND_EFFECT_TYPE.PEGAR_JORNAL_1)	
	for i in range(passos + 1):
		var t = float(i) / float(passos)
		ponto_intermedio = ponto_inicial.lerp(ponto_final, t)
		collider._riscar(ponto_intermedio)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):

	#print("Esta algum jornal em cena?", is_journal_in_scene)
	var mouse_pos_cursor = get_viewport().get_mouse_position()
	anim_cursor.position = mouse_pos_cursor
	var current_cursor_frame = anim_cursor.frame
	
	match current_cursor_frame:
		0: 
			anim_cursor.offset = Vector2(30,53)
		1:
			anim_cursor.offset = Vector2(61, -11)
		2:
			anim_cursor.offset = Vector2(30,53)
		3:
			anim_cursor.offset = Vector2(30,53)
		
	if lapis == true and animacao_a_decorrer == false:
		#Manda um raio para ver se choca com algo 
		
		
		var mouse_pos = get_viewport().get_mouse_position()
		var origin = project_ray_origin(mouse_pos)
		var direction = project_ray_normal(mouse_pos)
		var end = origin + direction * RAY_LENGTH
		
		var space_state = get_world_3d().direct_space_state
		var query = PhysicsRayQueryParameters3D.create(origin, end)
		var result = space_state.intersect_ray(query)
		
		
		
		
		#PAN CAMARA ROTACAO
		var viewport_size : Vector2 = get_viewport().get_visible_rect().size
		var center : Vector2 = viewport_size * 0.5
		var proportional_pos = (mouse_pos/center )-Vector2.ONE
		var pitch_scale : float = 15 if zooming_fov else 5.0
		var target_pitch : float = -87 -(proportional_pos.y) * pitch_scale
		#var target_yaw : float = (proportional_pos.x) * 2
		
		
		var target_yaw = 0
		var target_roll = 0
		var target_rotation = Vector3(target_pitch, target_yaw, 0.0)
		self.rotation_degrees = self.rotation_degrees.lerp(target_rotation, delta * 4)
		if result and result.collider.is_in_group("draggable"):
			anim_cursor.modulate.a = 0.2
		# se clicou o botao esquedo e o raio bater com o papel e a lapis for real ele vai riscar (eventualmente). Neste momento so grava o local_pos e manda o sinal
		
		if result and result.collider.is_in_group("Madeira"):
			anim_cursor.modulate.a = 1
		
		if result and result.collider.name == "Jornal_rigidbody":
			
			query.exclude = [result.collider.get_rid()]
			result = space_state.intersect_ray(query)
			print("Jornal_rigidbody foi removido da query")
		if result and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			
			var collider = result.collider
			var shift_ativo = Input.is_key_pressed(KEY_SHIFT)
			
			if not shift_ativo: 
				shift_linha_usada = false
			
			if result.collider.is_in_group("papel"):
				var local_pos = result.collider.to_local(result.position)
				print("hit:", result.collider.name, " local_pos:", local_pos)	
				
				if shift_ativo:
					if ultimo_ponto_ancora!= null and not shift_linha_usada:
						_lock_straight_line(collider, ultimo_ponto_ancora, local_pos)
						
						ultimo_ponto_ancora = local_pos
						last_local_pos = local_pos
						shift_linha_usada = true
						if collider.get_parent().has_method("_update_texture"):
							collider.get_parent()._update_texture()
						last_local_pos = null
						ponto_intermedio = null
					
				#se for o primeiro clique inicializamos a posicao anterior
				if last_local_pos == null:
					last_local_pos = local_pos
					ultimo_ponto_ancora = local_pos
					collider._riscar(local_pos)
					return
				else:
					var diff = local_pos - last_local_pos
					var dist_sq = diff.length_squared()
				
				
				#se o rato mexeu o suficiente
					if dist_sq > 0.000001 and result.collider.is_in_group("papel"):
						var distancia = sqrt(dist_sq) #
						var passos = clamp(int(distancia / 0.005), 1, 50)
						for i in range(passos + 1):
								var t = float(i) / float(passos)
								ponto_intermedio = last_local_pos.lerp(local_pos, t)
								collider._riscar(ponto_intermedio)
						last_local_pos = local_pos
						ultimo_ponto_ancora = local_pos
						
					else:
					#manda o sinal para o staticBody3D que por sua vez manda para o sprite do jornal
						ponto_a = local_pos
						collider._riscar(local_pos)
					
					if collider.get_parent().has_method("_update_texture"):
						collider.get_parent()._update_texture()
					
					
			else:
				_reset_drawing()
				
		else:
			
			_reset_drawing()
			
			
				
	#Isto checka se o lapis é falso e se nao a aniamcao a decorrer e faz o mesmo que em cima mas desta vez é falso. Vou fazer aqui a logica para dar drag.
	if lapis == false and animacao_a_decorrer == false and game_started == true:
		var mouse_pos = get_viewport().get_mouse_position()
		var origin = project_ray_origin(mouse_pos)
		var direction = project_ray_normal(mouse_pos)
		var end = origin + direction * RAY_LENGTH
		
		var space_state = get_world_3d().direct_space_state
		var query = PhysicsRayQueryParameters3D.create(origin, end)
		query.collision_mask = 1
		var result = space_state.intersect_ray(query)
		
		#PAN CAMARA ROTACAO
		var viewport_size : Vector2 = get_viewport().get_visible_rect().size
		var center : Vector2 = viewport_size * 0.5
		var proportional_pos = (mouse_pos/center )-Vector2.ONE
	
		var target_pitch : float = -(proportional_pos.y) * 15
		var target_yaw : float = -(proportional_pos.x) * 15
		var target_roll = 0
		var target_rotation = Vector3(target_pitch, target_yaw, 0.0)
		self.rotation_degrees = self.rotation_degrees.lerp(target_rotation, delta * 4)
		
		
		
		if result and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			
			var collider = result.collider
			var collision_point = result.position #Descobri que posso usar o position.x e position.y para acessar esses vaolres
			#print("Hit: ", result.collider.name, " | Tipo: ", result.collider.get_class(), " | Grupos: ", result.collider.get_groups())
			if result.collider.is_in_group("draggable") && result.collider is RigidBody3D && dragging_body == null:
				dragging_body = result.collider as RigidBody3D
				AudioManager.create_audio(SoundEffect.SOUND_EFFECT_TYPE.PEGAR_JORNAL_1)	
			
			
			if dragging_body != null and result:
				#print("Estao me a clicar", dragging_body)
				if _is_camera_preview_visible == false:
					camera_preview_on()
					
				
				var alvo: Vector3 = result.position
				var direcao: Vector3 = alvo - dragging_body.global_position
				dragging_body.linear_velocity.x = direcao.x * 10 
				dragging_body.linear_velocity.z = direcao.z * 10 
				
				var target_y := -0.100 #-0.252
				var height_error := target_y - dragging_body.transform.origin.y
				dragging_body.linear_velocity.y = height_error * 12.0
				
		
	
				dragging_body.gravity_scale = 0
				_set_ignore_boletins(dragging_body, true)
	
		
	
	
	if zooming_fov == true and animacao_a_decorrer == false:	
		#var was_pressed := true
		if target_fov <= self.fov:
			self.fov -= delta * 200
			#print("this is the zoom state: ", zooming_fov)
			
	if zooming_fov == false:
		if current_fov >= self.fov:
			self.fov += delta * 200
			#print("this is the zoom state: ", zooming_fov)
	
	
	
	
	#self.rotation_degrees.x += -(proportional_pos.y)
	#self.rotation_degrees.y += -(proportional_pos.x)
	
	

	#self.rotation_degrees.y = self.rotation_degrees.y.lerp(mouse_pos.y, delta * 4)
	
func _unhandled_input(event: InputEvent):
	if event is InputEventMouseButton and dragging_body != null:
		if event.button_index == MOUSE_BUTTON_LEFT and not event.pressed:
			#print("o botao foi largado")
			if _is_camera_preview_visible == true:
				camera_preview_off()
			
			
			dragging_body.gravity_scale = 0.2
			_set_ignore_boletins(dragging_body, false)
			dragging_body = null
	
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
			#print("cliquei")
			zooming_fov = true
		if	event.button_index == MOUSE_BUTTON_RIGHT and not event.pressed:
			zooming_fov = false
			#print("larguei")
			#print("This is the target fov: ", target_fov)
			#print("This is the current fov: ", self.fov)
			
		
		


				#isto era dava overwrite na global position, para um melhor efeito estou a usar o rigidbody e agora tenho de trabalhar com forcas fisicas
				#var parent_drag = collider.get_parent() 
				#parent_drag.global_position = Vector3(collision_point.x, parent_drag.global_position.y, collision_point.z)
			
func _reset_drawing(motivo: String = ""):
	last_local_pos = null
	shift_start_pos = null
	shift_linha_usada = false
	mouse_down = false
	ponto_a = null
	ponto_intermedio = null
	
	print("reset desenho -->", motivo)
				
func _set_ignore_boletins(body: RigidBody3D, ignore: bool) -> void:
	
			if ignore:
				if added_clolision == true:
					for b in get_tree().get_nodes_in_group("draggable"):
						if b != body and b is RigidBody3D:
							body.add_collision_exception_with(b)
							b.sleeping = false
							#print("Adicionou excecao entre: ", body.name, " e ", b.name)
					added_clolision = false
			else:
				for b in get_tree().get_nodes_in_group("draggable"):
					if b != body and b is RigidBody3D:
						body.remove_collision_exception_with(b)			
						#print("Removeu excecao entre: ", body.name, " e ", b.name)
				added_clolision = true

	
#CLICK DA LAPIS MUDA O BOOL STATE VARIABEL nao sei porque dei o nome de on_papel_click_devia ser on_journal_c
func _on_papel_click(_camera: Node, event: InputEvent, _event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed and game_started == true:
		lapis = !lapis
		
		
	
		if lapis == true:
			#top view
			animacao_a_decorrer = true
			var AnimCameraTop = create_tween()
			AnimCameraTop.tween_property(self, "position", Vector3(0, 0.268, -2.093), 0.1)
			AnimCameraTop.parallel().tween_property(self, "rotation_degrees", Vector3(-87,0 ,0), 0.1)
			#rotation_degrees porque o rotation normal nao usa degrees, usa radians.
			await AnimCameraTop.finished
			animacao_a_decorrer = false
			anim_cursor.frame = 1
		
		
		if lapis == false:
			#posicao inicial 
			var AnimCameraOriginal = create_tween()
			AnimCameraOriginal.tween_property(self, "position", Vector3(0, 0.371 ,-0.248) , 0.1)
			AnimCameraOriginal.parallel().tween_property(self, "rotation_degrees", Vector3(-11.9,0,0), 0.1)
			anim_cursor.frame = 0
	
	

#sistema de idas
func lost_life_wrong():
	lost_life = true
	wrong_count -= 1
	print("perdeste uma vida agora estás com", wrong_count)
	print(lost_life)
	
	
func lost_life_missing():
	
	lost_life = true
	
	missing_count -= 1
	print("faltou pintar mais azul, perdeste uma vida agora tens ", missing_count)
	
func journal_well_done():
	lost_life = false
	print("Corrigieste o jornal corretamente!")
	
	
func _on_botao_more_journals_click(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		AudioManager.create_audio(SoundEffect.SOUND_EFFECT_TYPE.BOTAO_CLICK_1)	
		
		#ANIMACA BOTAO
		var tween = create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
		tween.tween_property(button_more_journals, "position", Vector3(0.498, -0.492, -0.190), 0.15)
		await tween.finished
		var tween_reset = create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
		tween_reset.tween_property(button_more_journals,"position", Vector3 (0.498, -0.492, -0.219), 0.15)
		if game_started == true and day < 4:
			if first_of_the_day == true:
				active_instrucoes = instrucoes_scene.instantiate()
				active_instrucoes.get_child(1).player = self
				get_parent().add_child(active_instrucoes)
				active_instrucoes.global_position = Vector3(-1.758, 0.244, -2.199)
				print("criei umas instrucoes")
			
			elif lost_life == false and is_journal_in_scene == false and first_of_the_day == false:
				#ta a ir buscar ao array o valor e a tirar do array esse valor no inicio para depois mandar para o jornal e ele dar assign a textura de forma random para cada dia.
				if not journal_manager.is_empty():
					journal_manager.shuffle()
					journal_assigned = journal_manager.pop_front()
					print("criei um jornal")
					active_journal = journal_scene.instantiate()
					active_journal.player = self
					get_parent().add_child(active_journal)
					active_journal.global_position = Vector3(-1.758, 0.244, -2.199)
					is_journal_in_scene = true
					journal_instantiated += 1
					print(first_of_the_day)
				else:
					daily_update_menu.daily_update()
			
				
					print("Acabaram-se os jornais para hoje")
		
				
				# Damos a referência exata do player (self) ao jornal assim que ele nasce!
			
				#get parent vai buscar a root e adicionar o active_journal instanciado como child!
				
				#pode funcionar para passar os dias mas nao ta a fazer nada ainda realmente
				print("journal_instantiated number: ", journal_instantiated)
			elif lost_life == true:
				print("criei um boletim")
				active_boletim = boletim_scene.instantiate()
				#referenciar o player dentro do boletim para poder enviar a variavel do missing e do wrong count
				active_boletim.get_child(1).player = self
				get_parent().add_child(active_boletim) 
				active_boletim.global_position = Vector3(-1.758, 0.244, -2.199)
				#voltamos a dizer que o lost_life é falso para que o player possa criar mais jornais
				lost_life = false
		elif game_started and day == 4:
			day_4_art.visible = true
		else:
			print("o jogo nao comecou")
		
	
#Para mandar o check Correction para ver se o jornal foi corrigido corretamente
func _on_botao_send_journals_click(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		var tween = create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
		tween.tween_property(button_send_journals, "position", Vector3(0.535, -0.386, -0.008), 0.15)
		await tween.finished
		var tween_reset = create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
		tween_reset.tween_property(button_send_journals,"position", Vector3 (0.565, -0.386, -0.008), 0.15)
		
		send_journals_area.journal_sending()
		AudioManager.create_audio(SoundEffect.SOUND_EFFECT_TYPE.BOTAO_CLICK_1)
		
		
		

			
		
	
func _checking_correction():
	if active_journal != null and journal_ready_to_send == true:
			active_journal._check_correction()



func camera_preview_on():
	camera_preview.visible = true
	_is_camera_preview_visible = true
	anim_cursor.frame = 3
	
func camera_preview_off():
	camera_preview.visible = false
	_is_camera_preview_visible = false
	anim_cursor.frame = 2
	get_tree().create_timer(1)
	await get_tree().create_timer(0.3).timeout
	if _is_camera_preview_visible == false:
		anim_cursor.frame = 0
	else:
		anim_cursor.frame = 3

#COMMENTS
#https://www.reddit.com/r/godot/comments/1pmapxh/does_godot_do_something_with_comments_marked_as/
#TODO BUG ALERT CRITICAL 
#TRANSFERIR VARIAVEIS ENTRE SCRIPTS
#https://www.youtube.com/watch?v=ZgaM-42xiZg
#TWEEN	
#https://docs.godotengine.org/en/stable/classes/class_tween.html
#RAY CASTING
#https://docs.godotengine.org/en/stable/tutorials/physics/ray-casting.html
#https://docs.godotengine.org/en/stable/classes/class_collisionobject3d.html#collisionobject3d
#LERP
#https://docs.godotengine.org/en/stable/tutorials/math/interpolation.html
