extends CanvasLayer
@export var player : Camera3D = null
@export var start : Button = null
@export var credits : Button = null
@export var exit : Button = null
@export var title : Sprite2D = null
@export var settings : Button = null
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass





func _on_comecar_pressed() -> void:
	get_children()
	player.game_started = true
	AnimationManager.fade_out(self)
	_disable_menu()
	await AnimationManager.fade_out(self)
	_make_invisible()
	
	


func _on_comecar_mouse_entered() -> void:
	AnimationManager._anim_comecar_mouse_hover()
	print("Mouse entered")
	
func _disable_menu():
	#Disable buttons
	start.disabled = true
	exit.disabled = true
	credits.disabled = true
	settings.disabled = true
	
	#Make them invisible so the hover doesn't interact
	
	
	print("star disabled: ", start.disabled)
	print("exit disabled: ", exit.disabled)
	print("credits disabled: ", credits.disabled)
	print("star disabled: ", start.disabled)
	
func _make_invisible():
	start.visible = false
	exit.visible = false
	credits.visible = false
	settings.visible = false
	title.visible = false
	
