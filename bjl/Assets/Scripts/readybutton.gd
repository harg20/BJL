extends Button


# Called when the node enters the scene tree for the first time.



func _on_button_down() -> void:
	EventBus.crab_finalized.emit()


func _on_done_button_button_down() -> void:
	pass # Replace with function body.


func _on_done_button_button_up() -> void:
	pass # Replace with function body.
