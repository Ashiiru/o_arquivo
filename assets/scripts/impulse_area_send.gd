extends Area3D

@export var impulse_x: float = 5.0
@export var delay_sec: float = 0.05
@export var player: Camera3D = null

var journals_inside: Array[RigidBody3D] = []
var draggables_inside: Array[RigidBody3D] = []
var tracked_journals: Array[RigidBody3D] = []

var destroy_y = 0.1
var queueing_free_rb = false


func _on_body_entered(body: Node3D) -> void:
	if not (body is RigidBody3D):
		return
	var rb := body as RigidBody3D

	if rb.is_in_group("journal") and not journals_inside.has(rb):
		journals_inside.append(rb)
		print("jornal ta pronto")

	if rb.is_in_group("draggable") and not draggables_inside.has(rb):
		draggables_inside.append(rb)
		print("draggable is inside")

	if delay_sec > 0.0:
		await get_tree().create_timer(delay_sec).timeout

	# Re-check validity and whether the body is still inside after the await
	if not is_instance_valid(rb):
		_remove_body(rb)
		return
	if not overlaps_body(rb):
		return

	rb.sleeping = false
	rb.apply_central_impulse(Vector3(impulse_x * rb.mass, 0.0, 0.0))


func _on_body_exited(body: Node3D) -> void:
	if not (body is RigidBody3D):
		return
	print("o jornal saiu")
	_remove_body(body as RigidBody3D)


func _remove_body(rb: RigidBody3D) -> void:
	journals_inside.erase(rb)
	draggables_inside.erase(rb)
	tracked_journals.erase(rb)
	


func _physics_process(_delta: float) -> void:
	if tracked_journals.is_empty():
		pass

	# Iterate backwards so erasing elements doesn't skip items
	for i in range(tracked_journals.size() - 1, -1, -1):
		var rb := tracked_journals[i]
		if not is_instance_valid(rb):
			tracked_journals.remove_at(i)
			continue

		if rb.global_position.y >= 0.5:
			if player != null:
				player.journal_ready_to_send = true
				player._checking_correction()
			tracked_journals.remove_at(i)
		
	if queueing_free_rb == true:
		for i in range(draggables_inside.size() - 1, -1, -1):
			var rb := draggables_inside[i]
			if not is_instance_valid(rb):
				draggables_inside.remove_at(i)
				continue

			if not rb.is_in_group("journal") and not journals_inside.has(rb) and rb.global_position.y >= destroy_y:
				_remove_body(rb)
				rb.queue_free()

		if draggables_inside.is_empty():
			queueing_free_rb = false
		
		
		

func journal_sending() -> void:
	print("foi chamado journal_sending()")
	var sent_any := false

	for rb in journals_inside:
		if not is_instance_valid(rb):
			continue
		rb.sleeping = false
		rb.apply_central_impulse(Vector3(0.0, 2.0, 0.0))
		if not tracked_journals.has(rb):
			tracked_journals.append(rb)
		sent_any = true

	for rb in draggables_inside:
		var rb_global_pos = rb.get_global_position()
		if not is_instance_valid(rb):
			continue
		rb.sleeping = false
		rb.apply_central_impulse(Vector3(0.0, 2.0, 0.0))
		sent_any = true
		queueing_free_rb = true
	
		

	if sent_any:
		AudioManager.create_audio(SoundEffect.SOUND_EFFECT_TYPE.JORNAL_SUGADO)
