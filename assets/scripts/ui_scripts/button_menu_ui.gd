extends Button

@onready var line: Line2D = $Line2D
var _tween: Tween



func _ready() -> void:
	line.clear_points()
	var y := size.y * 0.5
	line.add_point(Vector2(0.0, y))
	line.add_point(Vector2(0.0, y))

func _on_mouse_entered() -> void:
	
	if self.disabled == false:
	
		if _tween:
			_tween.kill()
	
		pivot_offset = size * 0.5
	
	
		var scale_target: float = clampf(size.x * 0.2, 1.0, 1.15)
		var y := size.y * 0.5
		line.set_point_position(0, Vector2(0.0, y))
		_tween = create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
		_tween.parallel().tween_property(self, "scale", Vector2(scale_target, scale_target),  0.1).set_ease(Tween.EASE_OUT)
		_tween.tween_method(func(x: float) -> void:
	
			line.set_point_position(1, Vector2(x, y))
		, line.get_point_position(1).x, size.x, 0.16)
		AudioManager.create_audio(SoundEffect.SOUND_EFFECT_TYPE.UI_BUTTON_HOVER)

func _on_mouse_exited() -> void:
	
	if _tween:
		_tween.kill()
		
	pivot_offset = size * 0.5
	
	var scale_target: float = clampf(size.x * 0.2, 1.0, 1.15)
	var y := size.y * 0.5
	
	
	_tween = create_tween().set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN)
	_tween.parallel().tween_property(self, "scale", Vector2(1.0, 1.0), 0.15).set_ease(Tween.EASE_OUT)  
	
	_tween.tween_method(func(x: float) -> void:
		line.set_point_position(1, Vector2(x, y))
	, line.get_point_position(1).x, 0.0, 0.14)
