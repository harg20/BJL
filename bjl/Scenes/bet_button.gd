extends Button


# Called when the node enters the scene tree for the first time.



func _on_button_down() -> void:
	EventBus.bet_entered.emit()
	pass # Replace with function body.
