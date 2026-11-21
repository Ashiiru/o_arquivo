extends RigidBody3D
var player = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for child in get_children():
		if "player" in child:
			child.player = player
		if child.has_method("init_journal"):
			child.init_journal()
		

func _check_correction() -> void:
	var sprite := get_child(0) # ou o caminho direto para o teu Sprite3D, ex.: $Sprite3D
	if sprite != null and sprite.has_method("_check_correction"):
		sprite._check_correction()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
