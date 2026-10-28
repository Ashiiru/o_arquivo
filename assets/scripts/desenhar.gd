extends Sprite3D



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _riscar_no_sprite(local_pos: Vector3):
	
	#
	var texture = self.texture
	var tex_width = self.texture.get_width()  #de momento é 512
	var tex_height = self.texture.get_height() #de momento é 716
	var pixel_size = self.pixel_size #de momento é 0.001
	
	
	var real_width = tex_width * pixel_size #512 * 0.001 são 0.512 metros
	var real_height = tex_height * pixel_size
	
	var u = (local_pos.x / real_width) + 0.5
	var v = 0.5 - (local_pos.y / real_height) 
	
	
	var pixel_x = int(u*tex_width)
	var pixel_y = int(v*tex_height)
	
	var paint_here = Vector2i(pixel_x, pixel_y)
	
	print("este é o pixel x: ", pixel_x)
	print("este é o pixely: ", pixel_y)
	 
#vector2i https://docs.godotengine.org/en/stable/classes/class_vector2i.html
#https://www.youtube.com/watch?v=fzMRT4h6cSc&t=380s
#https://forum.godotengine.org/t/shader-basics-uv-and-coordinates/134879
