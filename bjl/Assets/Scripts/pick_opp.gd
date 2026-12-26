extends Button

@onready var gamemanager = get_tree().current_scene.get_node("GameManager")
@export var person: Node3D
# Called when the node enters the scene tree for the first time.

	
	
	
	


func _on_button_down() -> void:
	gamemanager.generate_opponent_deck(text)
	GameStateManager.set_game_state(1)
	EventBus.opponent_chosen.emit(text)
