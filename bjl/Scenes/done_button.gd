extends Button

func _on_button_down() -> void:
	EventBus.round_over.emit()
