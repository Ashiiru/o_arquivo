extends Node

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
		if child is Label or child is Button or child is ColorRect or child is TextureRect:
			list.append(child)
		_obtain_all_children(child, list)
	return list


func _on_request_fade_in(source_node: Node) -> void:
	play_sequential_fade(source_node)
