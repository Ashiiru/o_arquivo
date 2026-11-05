extends StaticBody3D
var player = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _riscar(local_pos: Vector3):
	get_parent()._riscar_no_sprite(local_pos)

#Kinda preciso deste script porque o raycast está à espera de um StaticBody3D.
#Isto está a enviar o sinal para o script desenhar onde converte o local_pos em pixeis
