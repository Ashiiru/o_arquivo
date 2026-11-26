extends Sprite3D
var player = null
@export var texture_instrucoes_dia_1 : Texture2D
@export var texture_instrucoes_dia_2 : Texture2D
@export var texture_instrucoes_dia_3 : Texture2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if player == null:
		print("player null")
	var tex: Texture2D = null
	match player.day:
		1:
			tex = texture_instrucoes_dia_1
		2: 
			tex = texture_instrucoes_dia_2
		3: 
			tex = texture_instrucoes_dia_3
	if tex != null:
		self.texture = tex
	
	player.first_of_the_day = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
