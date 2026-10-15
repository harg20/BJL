extends Node3D

var player_deck = []
@export var atk_card: PackedScene
@export var def_card: PackedScene
@export var wild_card: PackedScene

@onready var overlay = %Overlay
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	EventBus.crab_finalized.connect(_crab_finalized)
	
	
	pass # Replace with function body.
func _crab_finalized() -> void:
	if overlay.get_node("ATK").text:
		var totalcards = int(overlay.get_node("ATK").text) + int(overlay.get_node("DEF").text) + int(overlay.get_node("WILD").text)
		print_debug(totalcards)
	for i in int(overlay.get_node("ATK").text):
		var card = atk_card.instantiate()
		add_child(card)
		player_deck.append(card)
	for i in int(overlay.get_node("DEF").text):
		var card = def_card.instantiate()
		add_child(card)
		player_deck.append(card)
	for i in int(overlay.get_node("WILD").text):
		var card = wild_card.instantiate()
		add_child(card)
		player_deck.append(card)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
