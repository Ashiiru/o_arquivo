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

#JORNAIS DIA 4

# CHECKICKING CORRECTION
var is_checking : bool = false
var check_index : int = 0
var orig_data : PackedByteArray
var corr_data : PackedByteArray
var wrong_paint : int = 0
var missing_paint : int = 0
var total_blue_pixels : int = 0
var blue_r : int
var blue_g : int
var blue_b : int
var blue_a : int
var end_index = null
var pixels_per_step: int = 30000

var selected_journal_texture
var selected_correction_texture

#referencia para o player
var player = null
var canvas_loosing_screen : CanvasLayer = null


var tex_width = self.texture.get_width()  #de momento é 512
var tex_height = self.texture.get_height() #de momento é 716

var corrected_img : Image 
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
					
	if selected_correction_texture != null:
			corrected_img = selected_correction_texture.get_image()
			corrected_img.decompress()
			if corrected_img.get_format() != Image.FORMAT_RGBA8:
				corrected_img.convert(Image.FORMAT_RGBA8)		
			
			
			
			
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
		

func _check_correction(): #TODO #BUG #PERFORMANCE
	if is_checking:
		return
	if player.missing_count <= 0 or player.wrong_count <= 0: 
		canvas_loosing_screen.player_lost()
		return
	if initial_img == null or corrected_img == null:
		return	
	
	if initial_img.get_format() != Image.FORMAT_RGBA8:
		initial_img.convert(Image.FORMAT_RGBA8)
	
	orig_data = initial_img.get_data()
	corr_data = corrected_img.get_data()

	blue_r = int(round(color_blue.r * 255.0))
	blue_g = int(round(color_blue.g * 255.0))
	blue_b = int(round(color_blue.b * 255.0))
	blue_a = int(round(color_blue.a * 255.0))

	wrong_paint = 0
	missing_paint = 0
	total_blue_pixels = 0
	check_index = 0
	is_checking = true
		

func _process(_delta : float) -> void:
	if not is_checking:
		return
	var pixel_count := int(tex_width*tex_height)
	var end_index :=mini(check_index + pixels_per_step, pixel_count)
	
	for i in range(check_index, end_index):
			var idx := i * 4
			
			var orig_is_blue := (
				
				orig_data[idx] == blue_r
				and orig_data[idx + 1] == blue_g
				and orig_data[idx + 2] == blue_b
				and orig_data[idx + 3] == blue_a
			)
			
			var corr_is_blue := (
				corr_data[idx] == blue_r
				and corr_data[idx + 1] == blue_g
				and corr_data[idx + 2] == blue_b
				and corr_data[idx + 3] == blue_a
				
			)
			if corr_is_blue:
				total_blue_pixels += 1
			if orig_is_blue and not corr_is_blue:
				wrong_paint += 1
			if not orig_is_blue and corr_is_blue:
				missing_paint += 1
	check_index = end_index
		
	if check_index >= pixel_count:
		is_checking = false
		_finish_correction_check()		


func _finish_correction_check():
	var accepted_wrong_paint = total_blue_pixels * 2
	var accepted_missing_paint = total_blue_pixels / 4
	var lost_life := false
	
	if wrong_paint > accepted_wrong_paint:
		print("pintaste demais!")
			
		player.excessive_correction_daily += 1
		player.lost_life_wrong()
		player.is_journal_in_scene = false
			
			
		lost_life = true
			
	if missing_paint > accepted_missing_paint:
		print("faltou_pintar!")
		
		player.negligent_correction_daily += 1
		player.lost_life_missing()
		player.is_journal_in_scene = false
		lost_life = true
			
	if lost_life == false:
		player.journal_well_done()
		player.is_journal_in_scene = false
		player.well_correction_daily += 1
	
	self_queue_free()
	
	print("este é o numero de pixeis que o player pode pintar fora da zona pretendida: ", accepted_wrong_paint)
	print("este é o numero de pixeis que o player pode falhar: ", accepted_missing_paint)
	print("-------------------------------------")
	print("Pintou errado: ", wrong_paint)
		
	print("Faltou pintar: ", missing_paint)
		
func self_queue_free():		
	if self != null and get_parent() != null and is_checking == false:
		orig_data = PackedByteArray()
		corr_data = PackedByteArray()
		get_parent().queue_free()
	
	

			
			
#desenhar	
#https://www.reddit.com/r/godot/comments/km9dg3/could_somebody_explain_to_me_what_mipmaps_are_as/
#https://docs.godotengine.org/en/stable/tutorials/rendering/drawable_textures.html#basic-rectangle-blitting


#vector2i https://docs.godotengine.org/en/stable/classes/class_vector2i.html
#https://www.youtube.com/watch?v=fzMRT4h6cSc&t=380s
#https://forum.godotengine.org/t/shader-basics-uv-and-coordinates/134879
#
