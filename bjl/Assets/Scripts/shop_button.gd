extends Button

var shop_panel
const CARD_WIDTH = 180
const HAND_Y_POSITION = 150

var shop_cards = []
var player_hand = []
var card_instances = []
var center_screen_x
var shop_size = 8
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	shop_panel = get_node("Panel")
	shop_cards = PlayerInventory.ShopInventory
	shop_cards.shuffle()

	center_screen_x = get_viewport().size.x / 2
	



func add_card_to_shop(card):
	if card not in card_instances:
		card_instances.insert(0,card)
		update_shop_positions()
	else:
		animate_card_to_position(card,card.hand_position)
		
func update_shop_positions():
	for i in range(card_instances.size()):
		var new_position = calculate_card_position(i)
		var card = card_instances[i]
		card.hand_position = new_position
		animate_card_to_position(card,new_position)
	
func calculate_card_position(index):
	var total_width = (card_instances.size() -1) * CARD_WIDTH
	var x_offset
	var card_y
	
	if index > 3:
		card_y = HAND_Y_POSITION*2 + CARD_WIDTH
		x_offset = -((shop_panel.position.x/2) - (index-4) * CARD_WIDTH)
	else:
		card_y = HAND_Y_POSITION
		x_offset = -((shop_panel.position.x/2) - index * CARD_WIDTH)
	return Vector2(x_offset,card_y)
	
func animate_card_to_position(card,new_position):
	var tween = get_tree().create_tween()
	tween.tween_property(card, "position", new_position, 0.1)

func remove_card_from_shop(card):
	if card in card_instances:
		card_instances.erase(card)
		#update_shop_positions()



func _on_button_down() -> void:
	if !shop_panel.visible:
		
		GameStateManager.set_game_state(5)
		
		for i in shop_size:
		
			var new_card = shop_cards[i].instantiate()
			shop_panel.add_child(new_card)
			new_card.name = "Card"
			add_card_to_shop(new_card)
		shop_panel.visible = true
		return
		
	if shop_panel.visible:
		
		for i in range(card_instances.size() - 1, -1, -1):
			
			if card_instances[i].owned != true:
				card_instances[i].queue_free()
				
			remove_card_from_shop(card_instances[i])
		
		shop_panel.visible = false
		GameStateManager.set_game_state(0)
		return
	
