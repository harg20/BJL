extends Node2D

@export var shell_card_slot : Node2D


func _ready() -> void:
	shell_card_slot.scale = player_hand.BASE_SCALE
	EventBus.crab_finalized.connect(_toggle_vis)
	#EventBus.round_over.connect(_reset_scene)

#func _reset_scene() -> void:
	#get_tree().reload_current_scene()

func _toggle_vis() -> void:
	visible = false
