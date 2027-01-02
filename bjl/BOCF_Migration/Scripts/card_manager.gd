extends Node2D

var card_being_dragged
var screen_size
var is_hovering_on_card
var center_screen_x

@export var hud_reference : hud
@export var player_hand_reference : player_hand

var limbs = []
var limbcards = []
const claw_slot_reference = "res://BOCF_Migration/Scenes/Claw_Card_Slot.tscn"
const leg_slot_reference = "res://BOCF_Migration/Scenes/Leg_Card_Slot.tscn"

const COLLISION_MASK_CARD = 1
const COLLISION_MASK_CARD_SLOT = 2

func _ready() -> void:
	screen_size = get_viewport_rect().size
	print_debug(screen_size)
	var view = get_viewport().size
	center_screen_x = view.x / 2

	EventBus.crab_finalized.connect(clear_limb_slots)

func _process(delta: float) -> void:
	if card_being_dragged:
		var mouse_pos = get_global_mouse_position()
		card_being_dragged.position = Vector2(clamp(mouse_pos.x,0,screen_size.x), 
		clamp(mouse_pos.y,0,screen_size.y))


func _input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			var card = raycast_check_for_card()
			if card && GameStateManager.CurrentState != game_state_manager.GameState.Shop:
				start_drag(card)
			if card && GameStateManager.CurrentState == game_state_manager.GameState.Shop && card.shop_price <= BettingManager.player_cash && !card.owned:
				PlayerInventory.purchase_from_shop(card)
				card.get_parent().remove_child(card)
				add_child(card)
				player_hand_reference.add_card_to_hand(card)
		else:
			if card_being_dragged:
				finish_drag()
			
			
			
			
func start_drag(card):
	card_being_dragged = card	
	card.scale = player_hand.BASE_SCALE
	var card_slot_found = raycast_check_for_card_slot()
	if card_slot_found and card_slot_found.card_in_slot:
		
		card_slot_found.card_in_slot = null
		if card_being_dragged in limbcards:
			limbcards.erase(card_being_dragged)
		print("removed from slot")
		
		if card_slot_found.slot_type == Card.CardType.SHELL:
			hud_reference.reset_stats()
			clear_limb_slots()

func finish_drag():
	card_being_dragged.scale = player_hand.BASE_SCALE
	var card_slot_found = raycast_check_for_card_slot()
	if card_slot_found and not card_slot_found.card_in_slot and card_slot_found.slot_type == card_being_dragged.card_id:
			player_hand_reference.remove_card_from_hand(card_being_dragged)
		#Card dropped in slot
			card_being_dragged.position = card_slot_found.position
			card_slot_found.card_in_slot = card_being_dragged
			limbcards.insert(0,card_being_dragged)
			#print(card_slot_found.card_in_slot)
			
			if card_being_dragged.card_id == Card.CardType.SHELL:
				create_card_slots(card_being_dragged,card_slot_found)
				limbs.insert(0,card_slot_found)
				
				
	else:
		player_hand_reference.add_card_to_hand(card_being_dragged)

	card_being_dragged = null
	hud_reference.update_hud_ui(limbs)
	
func connect_card_signals(card):
	card.connect("hovered", on_hovered_over_card)
	card.connect("hovered_off", on_hovered_off_card)
	
func on_hovered_over_card(card):
	if !is_hovering_on_card:
		is_hovering_on_card = true
		highlight_card(card, true)
	print_debug("hovered")
	
func on_hovered_off_card(card):
	if !card_being_dragged:
		highlight_card(card, false)
		
		#print("not hovered")
		var new_card_hovered = raycast_check_for_card()
		if new_card_hovered:
			highlight_card(new_card_hovered, true)
		else:
			is_hovering_on_card = false
	
func highlight_card(card, hovered):
	if hovered:
		card.scale = player_hand.DRAG_SCALE
		card.z_index = 2
	else:
		card.scale = player_hand.BASE_SCALE
		card.z_index = 1
	
func raycast_check_for_card_slot():
	var space_state = get_world_2d().direct_space_state
	var parameters = PhysicsPointQueryParameters2D.new()
	parameters.position = get_global_mouse_position()
	parameters.collide_with_areas = true
	parameters.collision_mask = COLLISION_MASK_CARD_SLOT
	var result = space_state.intersect_point(parameters)
	if result.size() > 0:
		
		return result[0].collider.get_parent()
	return null
	
	
func raycast_check_for_card():
	var space_state = get_world_2d().direct_space_state
	var parameters = PhysicsPointQueryParameters2D.new()
	parameters.position = get_global_mouse_position()
	parameters.collide_with_areas = true
	parameters.collision_mask = COLLISION_MASK_CARD
	var result = space_state.intersect_point(parameters)
	if result.size() > 0:
		return get_card_with_highest_z_index(result)
	return null

func get_card_with_highest_z_index(cards):
	var highest_z_card = cards[0].collider
	var highest_z_index = highest_z_card.z_index
	
	for i in range(1, cards.size()):
		var current_card = cards[i].collider
		if current_card.z_index > highest_z_index:
			highest_z_card = current_card
			highest_z_index = current_card.z_index
	return highest_z_card
	
func create_card_slots(card, cardslot):
	var claw_scene = preload(claw_slot_reference)
	var leg_scene = preload(leg_slot_reference)
	
	for i in card.claws:
		var clawslot = claw_scene.instantiate()
		get_tree().get_current_scene().add_child(clawslot)
		limbs.insert(0,clawslot)
		
	for i in card.legs:
		var legslot = leg_scene.instantiate()
		get_tree().get_current_scene().add_child(legslot)
		limbs.insert(0,legslot)
		
	for i in range(limbs.size()):
		var total_width = (limbs.size() -1) * player_hand.CARD_SPACING
		var x_offset = center_screen_x + i * player_hand.CARD_SPACING - total_width / 2
		var new_position = Vector2(x_offset, player_hand_reference.drag_slot_origin.y)
		var slot = limbs[i]
		slot.position = new_position
		slot.scale = player_hand.BASE_SCALE
		
		
func clear_limb_slots():
	for i in range(limbs.size()):
		if limbs[i].card_in_slot:
			player_hand_reference.add_card_to_hand(limbs[i].card_in_slot)
			
		if limbs[i].slot_type != Card.CardType.SHELL:
			limbs[i].queue_free()
		
	limbs.clear()
	#limbcards.clear()
