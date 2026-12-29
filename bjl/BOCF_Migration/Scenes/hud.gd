extends Control

var total_atk = 0
var  total_def = 0
var total_hp = 0

var atk_ui
var def_ui
var hp_ui
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	atk_ui = get_parent().get_parent().get_node("ATK")
	def_ui = get_parent().get_parent().get_node("DEF")
	hp_ui = get_parent().get_parent().get_node("HP_UI/HP_TEXT")
	pass # Replace with function body.
	
func reset_stats():
	total_atk = 0
	total_def = 0
	total_hp = 0

func update_hud_ui(limbs):
	total_atk = 0
	total_def = 0
	total_hp = 0
	
	for i in range(limbs.size()):
		if (limbs[i].card_in_slot):
			total_atk += limbs[i].card_in_slot.atk_added
			total_def += limbs[i].card_in_slot.def_added
			total_hp += limbs[i].card_in_slot.hp_added
		
	atk_ui.text = "ATTACK Cards: " + str(total_atk)
	def_ui.text = "DEFENSE Cards: " + str(total_def)
	hp_ui.text = str(total_hp)
	get_tree().get_current_scene().get_node("GameManager").playerhealth = total_hp

# Called every frame. 'delta' is the elapsed time since the previous frame.
