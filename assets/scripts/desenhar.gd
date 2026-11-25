extends Sprite3D
var color_blue : Color = Color("#345a96")
var initial_img : Image
var _texture_just_painted : bool = false
@export var brush_size : int = 3

#referenciar o player
#JORNAIS DO DIA 1!!!!
#Texture 1
@export var journal_texture : Texture2D
@export var journal_texture_correction : Texture2D

#Texture 2
@export var journal_texture_2 : Texture2D
@export var journal_texture_2_correction : Texture2D

#Texture 3
@export var journal_texture_3 : Texture2D
@export var journal_texture_3_correction : Texture2D

#Texture 4
@export var journal_texture_4 : Texture2D
@export var journal_texture_4_correction : Texture2D

#Texture 5
@export var journal_texture_5 : Texture2D
@export var journal_texture_5_correction : Texture2D


#JORNAIS DO DIA 2

@export var journal_texture_6 : Texture2D
@export var journal_texture_6_correction : Texture2D

@export var journal_texture_7 : Texture2D
@export var journal_texture_7_correction : Texture2D

@export var journal_texture_8 : Texture2D
@export var journal_texture_8_correction : Texture2D

@export var journal_texture_9 : Texture2D
@export var journal_texture_9_correction : Texture2D

@export var journal_texture_10 : Texture2D
@export var journal_texture_10_correction : Texture2D

#JORNAIS DIA 3
@export var journal_texture_11 : Texture2D
@export var journal_texture_11_correction : Texture2D

@export var journal_texture_12 : Texture2D
@export var journal_texture_12_correction : Texture2D

@export var journal_texture_13 : Texture2D
@export var journal_texture_13_correction : Texture2D

@export var journal_texture_14 : Texture2D
@export var journal_texture_14_correction : Texture2D

@export var journal_texture_15 : Texture2D
@export var journal_texture_15_correction : Texture2D


var selected_journal_texture
var selected_correction_texture

#referencia para o player
var player = null
var canvas_loosing_screen : CanvasLayer = null


var tex_width = self.texture.get_width()  #de momento é 512
var tex_height = self.texture.get_height() #de momento é 716
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	assign_nodes_path()
	
func assign_nodes_path():
	canvas_loosing_screen = $"../../LoosingScreen"

func init_journal():
		
	print("jouranl assigned : ", player.journal_assigned )

	match player.day:
		1:
			match player.journal_assigned :
				1:
					selected_journal_texture = journal_texture
					selected_correction_texture = journal_texture_correction
				2:
					selected_journal_texture = journal_texture_2
					selected_correction_texture = journal_texture_2_correction
				3:
					selected_journal_texture = journal_texture_3
					selected_correction_texture = journal_texture_3_correction
				4:
					selected_journal_texture = journal_texture_4
					selected_correction_texture = journal_texture_4_correction
				5:
					selected_journal_texture = journal_texture_5
					selected_correction_texture = journal_texture_5_correction
		2:	
			match player.journal_assigned :
				1:
					selected_journal_texture = journal_texture_6
					selected_correction_texture = journal_texture_6_correction
				2:
					selected_journal_texture = journal_texture_7
					selected_correction_texture = journal_texture_7_correction
				3:
					selected_journal_texture = journal_texture_8
					selected_correction_texture = journal_texture_8_correction
				4:
					selected_journal_texture = journal_texture_9
					selected_correction_texture = journal_texture_9_correction
				5:
					selected_journal_texture = journal_texture_10
					selected_correction_texture = journal_texture_10_correction
		3:
			match player.journal_assigned: 
				1:
					selected_journal_texture = journal_texture_11
					selected_correction_texture = journal_texture_11_correction
				2:
					selected_journal_texture = journal_texture_12
					selected_correction_texture = journal_texture_12_correction
				3:
					selected_journal_texture = journal_texture_13
					selected_correction_texture = journal_texture_13_correction
				4:
					selected_journal_texture = journal_texture_14
					selected_correction_texture = journal_texture_14_correction
				5:
					selected_journal_texture = journal_texture_15
					selected_correction_texture = journal_texture_15_correction
					
			
			
			
			
	#Isto inicializa a relação image e image texture
	player.is_journal_in_scene = true
	texture = ImageTexture.new()
	initial_img = Image.create_empty(tex_width, tex_height, false, Image.FORMAT_RGBA8 )
	texture.set_image(initial_img)
	var jornal_img = selected_journal_texture.get_image()
	jornal_img.decompress()
	jornal_img.convert(Image.FORMAT_RGBA8)
	initial_img.blit_rect(jornal_img, Rect2i(Vector2.ZERO, jornal_img.get_size()), Vector2i(0, 0))
	
	
	texture.update(initial_img)
	
	
func _process(_delta: float) -> void:
	pass

func _riscar_no_sprite(local_pos: Vector3):

		
	#
	
	
	var pixel_size = self.pixel_size #de momento é 0.001
	
	
	var real_width = tex_width * pixel_size #512 * 0.001 são 0.512 metros
	var real_height = tex_height * pixel_size
	
	
	var u = (local_pos.x / real_width) + 0.5
	var v = 0.5 - (-local_pos.y / real_height) 
	
	
	var pixel_x = int(u*tex_width)
	var pixel_y = int(v*tex_height)
	
	var paint_here = Vector2i(pixel_x, pixel_y)
	
	
	
	initial_img.fill_rect(Rect2i(paint_here, Vector2i(1, 1)).grow(brush_size), color_blue)
	_texture_just_painted = true
	
func _update_texture():
	if _texture_just_painted:
		texture.update(initial_img)
		_texture_just_painted = false
		var t_inicio = Time.get_ticks_usec()
		var duracao_us = Time.get_ticks_usec() - t_inicio
		if duracao_us > 1000: # só imprime quando passa de 1 ms
			print("Draw tick: ", duracao_us, " us")

func _check_correction():
	if player.missing_count <= 0 or player.wrong_count <= 0: #TODO #BUG
		canvas_loosing_screen.player_lost()
	else:
		
	
		var corrected_img : Image = selected_correction_texture.get_image()
		var wrong_paint = 0
		var missing_paint = 0
		var total_blue_pixels = 0
		for x in range(tex_width):
			for y in range(tex_height):
				var original = initial_img.get_pixel(x, y)
				var corrected = corrected_img.get_pixel(x,y)
			
			
				if corrected == color_blue:
					total_blue_pixels += 1
				if original == color_blue  and corrected != color_blue:
					wrong_paint += 1
				
				if original != color_blue and corrected == color_blue:
					missing_paint += 1
	
	#diz ao player que perdeu uma vida
		var accepted_wrong_paint = total_blue_pixels * 2
		var accepted_missing_paint = total_blue_pixels / 4
		
		#TODO #BUG
		var lost_life := false
		if wrong_paint > accepted_wrong_paint:
			print("pintaste demais!")
			
			player.excessive_correction_daily += 1
			player.lost_life_wrong()
			player.is_journal_in_scene = false
			get_parent().queue_free()
			
			lost_life = true
			
		if missing_paint > accepted_missing_paint:
			print("faltou_pintar!")
		
			player.negligent_correction_daily += 1
			player.lost_life_missing()
			player.is_journal_in_scene = false
			get_parent().queue_free()
			
			lost_life = true
			
		if lost_life == false:
			player.journal_well_done()
			player.is_journal_in_scene = false
			get_parent().queue_free()
			player.well_correction_daily += 1
	

		print("este é o numero de pixeis que o player pode pintar fora da zona pretendida: ", accepted_wrong_paint)
		print("este é o numero de pixeis que o player pode falhar: ", accepted_missing_paint)
		print("-------------------------------------")
		print("Pintou errado: ", wrong_paint)
		
		print("Faltou pintar: ", missing_paint)
		
	
	
			
			
#desenhar	
#https://www.reddit.com/r/godot/comments/km9dg3/could_somebody_explain_to_me_what_mipmaps_are_as/
#https://docs.godotengine.org/en/stable/tutorials/rendering/drawable_textures.html#basic-rectangle-blitting


#vector2i https://docs.godotengine.org/en/stable/classes/class_vector2i.html
#https://www.youtube.com/watch?v=fzMRT4h6cSc&t=380s
#https://forum.godotengine.org/t/shader-basics-uv-and-coordinates/134879
#
