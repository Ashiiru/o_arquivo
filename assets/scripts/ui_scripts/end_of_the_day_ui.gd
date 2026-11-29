extends CanvasLayer

@onready var player: Camera3D = $"../Camera3D"
@onready var day_label : Label = $Control/VBoxContainer/Label_dia
@onready var label_corrected_journals : Label = $Control/VBoxContainer/JC_CC
@onready var label_excessive_correction : Label = $Control/VBoxContainer/JC_E
@onready var label_negligent_correction : Label = $Control/VBoxContainer/JC_N
@onready var label_daily_comment : Label = $Control/VBoxContainer/daily_comment
@onready var button_continue : Button = $Control/VBoxContainer/Continue

var elements = null

# Called when the node enters the scene tree for the first time.


func daily_update() -> void:
	
	day_label.text = "Dia %d completo" % player.day
	label_corrected_journals.text = "Jornais corrigidos corretamente: %d" % player.well_correction_daily
	label_excessive_correction.text = "Jornais com correção excessiva: %d" % player.excessive_correction_daily
	label_negligent_correction.text = "Jornais com correção em falta: %d" % player.negligent_correction_daily
	label_daily_comment.text = "O partido está satisfeito." #%S é o valor para atribuir uma string
	self.visible = true	
	await AnimationManager.play_sequential_fade(self)
	
	button_continue.disabled = false
	

#se tiver mais de um valor para inserir torna-se um array! Dia %d — Jornais: %d" % [day, total]
#%d é de decimal, sao numeros inteiros arredondados
func _on_continue_pressed() -> void:
	print(self, "fui clicado")
	button_continue.disabled = true

	
	player.journal_manager = [1,2,3,4,5]
	kill_instance()
	
	
	await AnimationManager.fade_out(self)
	player.first_of_the_day = true
	player.excessive_correction_daily = 0
	player.negligent_correction_daily = 0
	player.well_correction_daily = 0
	player.day += 1
	self.visible = false
	
	
func kill_instance():
	#para o codigo ficar mais especifico posso criar um grupo chamado kill e colocar lá os nodes que são para mmorrer entre rondas.
	for node in get_tree().get_nodes_in_group("draggable") : 
		node.queue_free()
