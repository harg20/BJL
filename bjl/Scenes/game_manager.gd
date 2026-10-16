extends Node3D

var player_deck = []
var opponent_deck = []
@export var atk_card: PackedScene
@export var def_card: PackedScene
@export var wild_card: PackedScene
@onready var deck_origin = $"../DeckRest"
@onready var overlay = %Overlay
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	EventBus.crab_finalized.connect(_crab_finalized)
	
	
	pass # Replace with function body.
func _crab_finalized() -> void:
	generate_player_deck()
	
	overlay.get_node("ATK").visible = false
	overlay.get_node("DEF").visible = false
	overlay.get_node("WILD").visible = false

func generate_player_deck() -> void:
	if overlay.get_node("ATK").text:
		var totalcards = int(overlay.get_node("ATK").text) + int(overlay.get_node("DEF").text) + int(overlay.get_node("WILD").text)
		print_debug(totalcards)
		
	for i in int(overlay.get_node("ATK").text):
		var card = atk_card.instantiate()
		add_child(card)
		card.name = str("ATK" + str(i))
		var cardimpact = randi_range(1,6)
		card.get_node("Sprite3D/Label3D").text = str(cardimpact)
		player_deck.append(card)
		
	for i in int(overlay.get_node("DEF").text):
		var card = def_card.instantiate()
		add_child(card)
		card.name = str("DEF" + str(i))
		var cardimpact = randi_range(1,6)
		card.get_node("Sprite3D/Label3D").text = str(cardimpact)
		player_deck.append(card)
		
	for i in int(overlay.get_node("WILD").text):
		var card = wild_card.instantiate()
		add_child(card)
		card.name = str("WILD" + str(i))
		var cardimpact = randi_range(1,6)
		card.get_node("Sprite3D/Label3D").text = str(cardimpact)
		player_deck.append(card)
		
	for i in player_deck.size():
		player_deck[i].global_position = deck_origin.global_position
		
	update_player_hp(10,10)
		
		
func update_player_hp(currentHP: float, maxHP: float) -> void:
	overlay.get_node("HP_UI/HP_TEXT").text = str(currentHP) + "/" + str(maxHP)
	overlay.get_node("HP_UI/HP_BAR").scale.x = currentHP/maxHP

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
