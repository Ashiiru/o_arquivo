extends Area3D

@export var impulse_x: float = 5.0
@export var delay_sec: float = 0.05

@export var player : Camera3D = null
var journal_instance_inside = null

var checking_y : bool= false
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
		journal_instance_inside = rb
		print("jornal ta pronto")
	
	
func _physics_process(delta: float) -> void:
	if checking_y == true and is_instance_valid(journal_instance_inside):
		if journal_instance_inside.global_position.y >= 0.5:
			player.journal_ready_to_send = true
			player._checking_correction()
			checking_y = false
			
	
	
#impulse_area_send
func journal_sending():
	print("foi chamado journal_sending()") 
	if journal_instance_inside != null:
		journal_instance_inside.sleeping = false
		journal_instance_inside.apply_central_impulse(Vector3(0.0, 2, 0.0))
		checking_y = true
		AudioManager.create_audio(SoundEffect.SOUND_EFFECT_TYPE.JORNAL_SUGADO)
	else:
		return
