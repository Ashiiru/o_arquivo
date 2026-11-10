extends Node3D
#variavel que controla o numero de dias
var day = 1

#journal instance manager - Variaveis que controlam qual o jornal que está a dar display
var journal_manager = [1,2,3,4,5]
var journal_assigned : int 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func _process(float) ->void:
	#print(journal_manager.pick_random())
	pass

#https://docs.godsotengine.org/en/stable/classes/class_array.html#class-array-method-shuffle
