class_name player_hand extends Node2D


const CARD_SPACING := 150
const BASE_SCALE := Vector2(0.6, 0.6)
const DRAG_SCALE := BASE_SCALE*1.2

var hand = []
var center_screen_x
var hand_y_position

@export var drag_slot_origin : Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var view = get_viewport().size
	center_screen_x = view.x / 2
	drag_slot_origin = Vector2(center_screen_x, view.y * 8.0/12.0)
	hand_y_position = view.y * 11.0/12.0
	
	var cards = PlayerInventory.PartsInventory
	
	for i in cards.size():
		var new_card = cards[i].instantiate()
		$"../CardManager".add_child(new_card)
		new_card.name = "Card"
		new_card.scale = BASE_SCALE
		add_card_to_hand(new_card)
		new_card.owned = true
		new_card.get_node("ShopPrice").visible = false


func add_card_to_hand(card):
	if card not in hand:
		hand.insert(0,card)
		update_hand_positions()
	else:
		animate_card_to_position(card,card.hand_position)

func update_hand_positions():
	for i in range(hand.size()):
		var new_position = Vector2(calculate_card_position(i), hand_y_position)
		var card = hand[i]
		card.hand_position = new_position
		animate_card_to_position(card,new_position)
	
func calculate_card_position(index):
	var total_width = (hand.size() -1) * CARD_SPACING
	var x_offset = center_screen_x + index * CARD_SPACING - total_width / 2
	return x_offset
	
func animate_card_to_position(card,new_position):
	var tween = get_tree().create_tween()
	tween.tween_property(card, "position", new_position, 0.1)

func remove_card_from_hand(card):
	if card in hand:
		hand.erase(card)
		update_hand_positions()
