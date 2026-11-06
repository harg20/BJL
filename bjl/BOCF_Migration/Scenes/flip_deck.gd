extends Node2D

var player_deck = ["res://FlipCards/ATKFlipCard.tscn","res://FlipCards/DEFFlipCard.tscn"]

const atk_flip_path = "res://FlipCards/ATKFlipCard.tscn"
const def_flip_path = "res://FlipCards/DEFFlipCard.tscn"


var Card_flip_Y = 300
const CARD_WIDTH = 200
var center_screen_x

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	center_screen_x = get_viewport().size.x / 2
	draw_card()
	pass # Replace with function body.

func draw_card():
	var card_drawn = player_deck[0]
	player_deck.erase(card_drawn)
	
	if player_deck.size() == 0:
		$Area2D/CollisionShape2D.disabled = true
		
	for i in range(player_deck.size()):
		var card_scene = load(player_deck[i])
		var new_card = card_scene.instantiate()
		add_child(new_card)
		animate_card_to_position(new_card,player_deck[i])
	

func update_hand_positions():
	for i in range(player_deck.size()):
		var new_position = Vector2(calculate_card_position(i), Card_flip_Y)
		var card = player_deck[i]
		card.hand_position = new_position
		animate_card_to_position(card,new_position)
	
func calculate_card_position(index):
	var total_width = (player_deck.size() -1) * CARD_WIDTH
	var x_offset = center_screen_x + index * CARD_WIDTH - total_width / 2
	return x_offset
	
func animate_card_to_position(card,new_position):
	var tween = get_tree().create_tween()
	tween.tween_property(card, "position", new_position, 0.1)

# Called every frame. 'delta' is the elapsed time since the previous frame.
