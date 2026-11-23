extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	EventBus.crab_finalized.connect(_toggle_vis)
	#EventBus.round_over.connect(_reset_scene)
	pass # Replace with function body.

#func _reset_scene() -> void:
	#get_tree().reload_current_scene()

func _toggle_vis() -> void:
	visible = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
