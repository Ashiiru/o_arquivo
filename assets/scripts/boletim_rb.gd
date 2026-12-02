extends RigidBody3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node) -> void:
	print("Bati em: ", body.name, " | Classe: ", body.get_class(), " | Grupos: ", body.get_groups())
	if body.is_in_group("Madeira"):
		AudioManager.create_audio(SoundEffect.SOUND_EFFECT_TYPE.LARGAR_JORNAL_1)
		print("toquei na madeira")
