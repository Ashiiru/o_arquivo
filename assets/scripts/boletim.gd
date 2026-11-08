extends Sprite3D
@export var carimbo_1 : Texture2D
@export var carimbo_2 : Texture2D
@export var carimbo_3 : Texture2D
@export var carimbo_4 : Texture2D


var carimbo_1_img : Image 
var carimbo_2_img : Image 
var carimbo_3_img : Image 
var carimbo_4_img : Image 

var boletim_texture = self.texture.get_image()

var tex_width = self.texture.get_width() 
var tex_height = self.texture.get_height()

var starting_pos_missing : Vector2i = Vector2i(-150, 70)
var starting_pos_wrong : Vector2i= Vector2i(-150, 255)


#Isto da assign ao player e variaveis que eu quero que ele passe
var player = null
var missing_count : int
var wrong_count : int



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	#Vai buscar ao player as variaveis. Tem de ser no ready, se for antes não consegue.
	var missing_count = player.missing_count
	var wrong_count = player.wrong_count
	
	
	#carimbos 
	var carimbo_1_img = carimbo_1.get_image()
	var carimbo_2_img = carimbo_2.get_image()
	var carimbo_3_img = carimbo_3.get_image()
	var carimbo_4_img = carimbo_4.get_image()
	
	texture = ImageTexture.new()
	
	var img = Image.create_empty(tex_width, tex_height, false, Image.FORMAT_RGBA8)
	img.fill(Color.WHITE)
	texture.set_image(img)
	boletim_texture.decompress()
	boletim_texture.convert(Image.FORMAT_RGBA8)
	img.blit_rect(boletim_texture, Rect2i(Vector2.ZERO, boletim_texture.get_size()), Vector2i(0, 0))
	
	
	#Carimbos a serem print consoante o numero de vidas
	
	
	#CARIMBOS MISSING --- O PLAYER ENGANOU-SE A RASURAR 
	# a diferenca dos circulos é +/- 135 px e a starting position de um carimbo de cima é -150x 70
	if missing_count ==4:
		img.blend_rect(carimbo_4_img, Rect2i(Vector2.ZERO, carimbo_4_img.get_size()), Vector2i(starting_pos_missing))
		
	elif missing_count == 3:
		img.blend_rect(carimbo_4_img, Rect2i(Vector2.ZERO, carimbo_4_img.get_size()), Vector2i(starting_pos_missing))
		starting_pos_missing.x += 135 
		img.blend_rect(carimbo_3_img, Rect2i(Vector2.ZERO, carimbo_3_img.get_size()), Vector2i(starting_pos_missing))
		
	elif missing_count == 2:
		img.blend_rect(carimbo_4_img, Rect2i(Vector2.ZERO, carimbo_4_img.get_size()), Vector2i(starting_pos_missing))
		starting_pos_missing.x += 135 
		
		img.blend_rect(carimbo_3_img, Rect2i(Vector2.ZERO, carimbo_3_img.get_size()), Vector2i(starting_pos_missing))
		starting_pos_missing.x += 135 
		
		
		img.blend_rect(carimbo_2_img, Rect2i(Vector2.ZERO, carimbo_2_img.get_size()), Vector2i(starting_pos_missing))
		
	elif missing_count == 1:
		img.blend_rect(carimbo_4_img, Rect2i(Vector2.ZERO, carimbo_4_img.get_size()), Vector2i(starting_pos_missing))
		starting_pos_missing.x += 135 
		
		img.blend_rect(carimbo_3_img, Rect2i(Vector2.ZERO, carimbo_3_img.get_size()), Vector2i(starting_pos_missing))
		starting_pos_missing.x += 135 
		
		
		img.blend_rect(carimbo_2_img, Rect2i(Vector2.ZERO, carimbo_2_img.get_size()), Vector2i(starting_pos_missing))
		starting_pos_missing.x += 135
		
		img.blend_rect(carimbo_1_img, Rect2i(Vector2.ZERO, carimbo_1_img.get_size()), Vector2i(starting_pos_missing))
	
	elif missing_count <= 0:
		img.blend_rect(carimbo_4_img, Rect2i(Vector2.ZERO, carimbo_4_img.get_size()), Vector2i(starting_pos_missing))
		starting_pos_missing.x += 135 
		
		img.blend_rect(carimbo_3_img, Rect2i(Vector2.ZERO, carimbo_3_img.get_size()), Vector2i(starting_pos_missing))
		starting_pos_missing.x += 135 
		
		
		img.blend_rect(carimbo_2_img, Rect2i(Vector2.ZERO, carimbo_2_img.get_size()), Vector2i(starting_pos_missing))
		starting_pos_missing.x += 135
		
		img.blend_rect(carimbo_1_img, Rect2i(Vector2.ZERO, carimbo_1_img.get_size()), Vector2i(starting_pos_missing))
		starting_pos_missing.x += 135
		
		img.blend_rect(carimbo_2_img, Rect2i(Vector2.ZERO, carimbo_2_img.get_size()), Vector2i(starting_pos_missing))
		starting_pos_missing.x += 133
		print("O player chegou ao 0 no numero de vezes que podia falhar por isso perdeu o jogo.")
			
	
#CARIMBOS WRONG --- O PLAYER ENGANOU-SE A RASURAR 
	
	if wrong_count ==4:
		img.blend_rect(carimbo_4_img, Rect2i(Vector2.ZERO, carimbo_4_img.get_size()), Vector2i(starting_pos_wrong))
		
	elif wrong_count == 3:
		img.blend_rect(carimbo_4_img, Rect2i(Vector2.ZERO, carimbo_4_img.get_size()), Vector2i(starting_pos_wrong))
		starting_pos_wrong.x += 135 
		img.blend_rect(carimbo_3_img, Rect2i(Vector2.ZERO, carimbo_3_img.get_size()), Vector2i(starting_pos_wrong))
		
	elif wrong_count == 2:
		img.blend_rect(carimbo_4_img, Rect2i(Vector2.ZERO, carimbo_4_img.get_size()), Vector2i(starting_pos_wrong))
		starting_pos_wrong.x += 135 
		
		img.blend_rect(carimbo_3_img, Rect2i(Vector2.ZERO, carimbo_3_img.get_size()), Vector2i(starting_pos_wrong))
		starting_pos_wrong.x += 135 
		
		
		img.blend_rect(carimbo_2_img, Rect2i(Vector2.ZERO, carimbo_2_img.get_size()), Vector2i(starting_pos_wrong))
		
	elif wrong_count == 1:
		img.blend_rect(carimbo_4_img, Rect2i(Vector2.ZERO, carimbo_4_img.get_size()), Vector2i(starting_pos_wrong))
		starting_pos_wrong.x += 135 
		
		img.blend_rect(carimbo_3_img, Rect2i(Vector2.ZERO, carimbo_3_img.get_size()), Vector2i(starting_pos_wrong))
		starting_pos_wrong.x += 135 
		
		
		img.blend_rect(carimbo_2_img, Rect2i(Vector2.ZERO, carimbo_2_img.get_size()), Vector2i(starting_pos_wrong))
		starting_pos_wrong.x += 135
		
		img.blend_rect(carimbo_1_img, Rect2i(Vector2.ZERO, carimbo_1_img.get_size()), Vector2i(starting_pos_wrong))
	
	elif wrong_count <= 0:
		img.blend_rect(carimbo_4_img, Rect2i(Vector2.ZERO, carimbo_4_img.get_size()), Vector2i(starting_pos_wrong))
		starting_pos_wrong.x += 135 
		
		img.blend_rect(carimbo_3_img, Rect2i(Vector2.ZERO, carimbo_3_img.get_size()), Vector2i(starting_pos_wrong))
		starting_pos_wrong.x += 135 
		
		
		img.blend_rect(carimbo_2_img, Rect2i(Vector2.ZERO, carimbo_2_img.get_size()), Vector2i(starting_pos_wrong))
		starting_pos_wrong.x += 135
		
		img.blend_rect(carimbo_1_img, Rect2i(Vector2.ZERO, carimbo_1_img.get_size()), Vector2i(starting_pos_wrong))
		starting_pos_wrong.x += 135
		
		img.blend_rect(carimbo_2_img, Rect2i(Vector2.ZERO, carimbo_2_img.get_size()), Vector2i(starting_pos_wrong))
		starting_pos_wrong.x += 133
	
	
	
	
	
#starting position de um carimbo de baix é -150, 255 - (Corrigiu de mais)
	
	
	
	
	
	texture.update(img)
	

	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
