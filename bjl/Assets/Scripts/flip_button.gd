extends Button

func _ready() -> void:
	EventBus.cards_flipped.connect(_enable)
# Called when the node enters the scene tree for the first time.

func _enable(card: Node3D,oppcard: Node3D) -> void:
	disabled = false
	

func _on_button_down() -> void:
	EventBus.flip_from_deck.emit()
	disabled = true
