extends Node
var player : Camera3D = null

func _ready() -> void:
	if player == null:
		player = get_tree().root.find_child("Camera3D", true, false) as Camera3D
func play_sequential_fade(source_node: Node) -> void:
	var elementos = _obtain_all_children(source_node)
	
	for item in elementos:
		item.modulate.a = 0.0
		
	for item in elementos:
		var tween = create_tween()
		tween.tween_property(item, "modulate:a", 1.0, 0.25)
		
func fade_out(source_node: Node) -> void:
	var elementos = _obtain_all_children(source_node)
	var tween = create_tween()
	#tween.set_parallel(true)
	#experimentar sem o set parallel
	for item in elementos:
		item.modulate.a = 1.0
		
	for item in elementos:
		
		tween.tween_property(item, "modulate:a", 0.0, 0.25)
		
		
		
	await tween.finished
		#await tween.finished oide ser intressante 
		
func _obtain_all_children(source_node: Node, list: Array = []) -> Array:
	for child in source_node.get_children():
		if child is Label or child is Button or child is ColorRect or child is TextureRect or child is Sprite2D:
			list.append(child)
		_obtain_all_children(child, list)
	return list


func _on_request_fade_in(source_node: Node) -> void:
	play_sequential_fade(source_node)

func _anim_sair_mouse_hover():
	var tween = create_tween()
	tween.tween_property(player, "position", Vector3(1.356, 0.535, -1.24), 0.25)
	tween.parallel().tween_property(player, "rotation_degrees", Vector3(-34.1, -14.1, 0.7), 0.25)

func _anim_definicoes_mouse_hover():
	var tween = create_tween()
	tween.tween_property(player, "position", Vector3(0.633, -0.272, -1.828), 0.25)
	tween.parallel().tween_property(player, "rotation_degrees", Vector3(-4.2, 10.1, 0.0), 0.25)
	
func _anim_creditos_mouse_hover():
	var tween = create_tween()
	tween.tween_property(player, "position", Vector3(-0.035, 0.731, -2.634), 0.25)
	tween.parallel().tween_property(player, "rotation_degrees", Vector3(31.8, 0.7, 0.4), 0.25)

func _anim_comecar_mouse_hover():
	#print("is camera 3d assigned?: ", player)
	#print("I'm being called: ", self, " | paused: ", get_tree().paused, " | in_tree: ", is_inside_tree())
	#print("I'm being called: ", self)
	var tween = create_tween()
	tween.tween_property(player, "position", Vector3(0.0, 0.371, -0.248), 0.25)
	tween.parallel().tween_property(player, "rotation_degrees", Vector3(-11.9, 0.0, 0.0), 0.25)
	#await tween.finished
	#print("After  -> pos: ", player.position, " rot_deg: ", player.rotation_degrees)
