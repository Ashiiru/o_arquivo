extends Area3D

@export var impulse_x: float = 5.0
@export var delay_sec: float = 0.05

@export var player : Camera3D = null

func _on_body_entered(body: Node3D) -> void:
	if not (body is RigidBody3D):
		return
	var rb := body as RigidBody3D
	if delay_sec > 0.0:
		await get_tree().create_timer(delay_sec).timeout
	if not is_instance_valid(rb):
		return
	rb.sleeping = false
	rb.apply_central_impulse(Vector3(impulse_x * rb.mass, 0.0, 0.0))
	if rb.is_in_group("journal"):
		print("jornal ta pronto")
		player.journal_ready_to_send = true
	
	
#impulse_area_send
