extends Node2D

const HAND_COUNT = 5
const CLAW_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/crusher_claw.tscn"
const SHELL_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/hermit_shell.tscn"
const LEG_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/scuttler_leg.tscn"
const CARD_WIDTH = 200
const HAND_Y_POSITION = 890

var player_hand = []
var center_screen_x

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	center_screen_x = get_viewport().size.x / 2
	
	var claw_card_scene = preload(CLAW_CARD_SCENE_PATH)
	var shell_card_scene = preload(SHELL_CARD_SCENE_PATH)
	var leg_card_scene = preload(LEG_CARD_SCENE_PATH)
	var cards = [claw_card_scene,shell_card_scene,leg_card_scene]
	for i in range(HAND_COUNT):
		var card_added = randi_range(0,2)
		var new_card = cards[card_added].instantiate()
		$"../CardManager".add_child(new_card)
		new_card.name = "Card"
		add_card_to_hand(new_card)


func add_card_to_hand(card):
	if card not in player_hand:
		player_hand.insert(0,card)
		update_hand_positions()
	else:
		animate_card_to_position(card,card.hand_position)
func update_hand_positions():
	for i in range(player_hand.size()):
		var new_position = Vector2(calculate_card_position(i), HAND_Y_POSITION)
		var card = player_hand[i]
		card.hand_position = new_position
		animate_card_to_position(card,new_position)
	
func calculate_card_position(index):
	var total_width = (player_hand.size() -1) * CARD_WIDTH
	var x_offset = center_screen_x + index * CARD_WIDTH - total_width / 2
	return x_offset
	
func animate_card_to_position(card,new_position):
	var tween = get_tree().create_tween()
	tween.tween_property(card, "position", new_position, 0.1)

func remove_card_from_hand(card):
	if card in player_hand:
		player_hand.erase(card)
		update_hand_positions()
