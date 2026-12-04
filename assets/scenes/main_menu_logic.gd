extends CanvasLayer
@export var player : Camera3D = null
@export var start : Button = null
@export var credits : Button = null
@export var exit : Button = null
@export var title : Sprite2D = null
@export var settings : Button = null
@export var credits_control : Control = null
@export var credits_leave : Button = null
@export var settings_control : Control = null
@export var settings_leave : Button = null
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass





func _on_comecar_pressed() -> void:
	player.game_started = true
	AnimationManager.fade_out(self)
	_disable_menu()
	await AnimationManager.fade_out(self)
	_make_invisible()
	
	

## ANIMACOES HOVER
func _on_comecar_mouse_entered() -> void:
	if player.game_started == false:
		AnimationManager._anim_comecar_mouse_hover()

func _on_sair_mouse_entered() -> void:
	if player.game_started == false:
		AnimationManager._anim_sair_mouse_hover()


func _on_cred_mouse_entered() -> void:
	if player.game_started == false:
		AnimationManager._anim_creditos_mouse_hover()

func _on_def_mouse_entered() -> void:
	if player.game_started == false:
		AnimationManager._anim_definicoes_mouse_hover()

#make invisible
	
func _make_invisible():
	start.visible = false
	exit.visible = false
	credits.visible = false
	settings.visible = false
	title.visible = false
	


func _on_sair_pressed() -> void:
	get_tree().quit()


#Creditos
func _on_cred_pressed() -> void:
	credits_control.visible = true
	_disable_menu()
	credits_leave.disabled = false
	
func _on_sair_credits_pressed() -> void:
	credits_leave.disabled = true
	credits_control.visible = false
	_enable_menu()
	
	
func _on_def_pressed() -> void:
	settings_control.visible = true
	_disable_menu()
	settings_leave.disabled = false

func _on_settings_sair_pressed() -> void:
	settings_leave.disabled = true
	settings_control.visible = false
	_enable_menu()
	

	

func _disable_menu():
	#Disable buttons
	start.disabled = true
	exit.disabled = true
	credits.disabled = true
	settings.disabled = true



func _enable_menu():
	#Disable buttons
	start.disabled = false
	exit.disabled = false
	credits.disabled = false
	settings.disabled = false
