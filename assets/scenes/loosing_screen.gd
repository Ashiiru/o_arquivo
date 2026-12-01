extends CanvasLayer

@onready var player: Camera3D = $"../Camera3D"
@onready var button_retry : Button = $Control/VBoxContainer/Retry
@onready var label_lost_message : Label = $Control/VBoxContainer/lost_message
@onready var daily_update : CanvasLayer = $"../daily_update"

signal request_fade_in(source_node : Node)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
	
func player_lost():

	label_lost_message.text = "Cessão de Funções."
	
	
	
	
	button_retry.disabled = true
	self.visible = true
	
	await AnimationManager.play_sequential_fade(self)
	
	button_retry.disabled = false




func _on_retry_button_up() -> void:
	
	#mata todas as instance,  vai buscar o codigo do daily update que faz isso.
	#É necessario ver se existem coisas que quando se reinicia são apagadas e podem nao ser com o daily update, por exemplo o puzzle. Queremos que ele esteja lá no dia seguinte ou nao?
	daily_update.kill_instance()
	
	#volta a reiniciar as variaveis do player
	#é preciso testar ver se está tudo a funcionar bem ou falta algo.	
	player.journal_manager = [1,2,3,4,5]
	player.day = 1
	player.missing_count = 5
	player.wrong_count = 5
	player.lost_life = false
	player.excessive_correction_daily = 0
	player.negligent_correction_daily = 0
	player.well_correction_daily = 0
	player.is_journal_in_scene = false
	player.journal_assigned = 0
	player.journal_instantiated = 0
	
	#Canvas 
	button_retry.disabled = true
	await AnimationManager.fade_out(self)
	
	self.visible = false
	
