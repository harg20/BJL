extends Node3D

var player_deck = []
var opponent_deck = []
var crab_limbs = []
var opp_limbs = []
var player_card_toflip = 0
var opp_card_to_flip = 0
var Npcs_At_Table = 3

# battle flip history
var flips_this_battle = 0
var card_flips : Array[FlipData]

@onready var cardflip = $Cardflipper

var playercash = 5.00
var bet_amount

var opp_fighter

var playerhealth = 10
#playerhealth is for initialization, actual player hp during battle is tracked with currentHP TODO: use the same pattern for opphealth
var currentHP
@export var opphealth = 0

@export var atk_card: PackedScene
@export var def_card: PackedScene
@export var wild_card: PackedScene
@export var wild_card_riposte: PackedScene

@onready var deck_origin = $"../DeckRest"
@onready var opp_deck_origin = $"../opp_deck_origin"
@onready var overlay = %Overlay
@onready var WildCardHandler = $WildCardHandler


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	EventBus.game_state_combat.connect(_crab_finalized)
	EventBus.flip_from_deck.connect(_flip_from_deck)
	EventBus.cards_flipped.connect(_cards_flipped)
	EventBus.round_over.connect(_reset_table)
	
	BettingManager.cashui = overlay.get_node("CashCounter")
	BettingManager.bet_entry = overlay.get_node("BetEntry")
	BettingManager.cashui.text = "$" + str(BettingManager.player_cash)
	
	
	GameStateManager.set_game_state(0)
	
	
	overlay.get_node("WinnerText").visible = false
	
	crab_limbs = overlay.get_node("Crab_Builder").get_node("CardManager").limbcards
	
func _crab_finalized() -> void:
	# reset flip state
	flips_this_battle = 0
	card_flips.clear() 
	generate_player_deck()
	
	opp_fighter.get_node("Opp_Fighter/Sprite3D/HP").text = str(opphealth)
	
	

	
func generate_opponent_crabs(opp: String) -> Array:
	#Called on table initialization for each opponent at the table, builds a randomized crab based on opponent inventories defined in PlayerInventory
	#Crab is generated as an array and stored as fighter on each opponent scene
	
	var opp_crab = []
	var npc_shells = PlayerInventory.Table_NPC_Inventories[opp].filter(func(part): return part.get_state().get_node_name(0).containsn("shell"))
	var npc_legs = PlayerInventory.Table_NPC_Inventories[opp].filter(func(part): return part.get_state().get_node_name(0).containsn("leg"))
	var npc_claws = PlayerInventory.Table_NPC_Inventories[opp].filter(func(part): return part.get_state().get_node_name(0).containsn("claw"))
	
	var shell = npc_shells[randi_range(0,npc_shells.size()-1)].instantiate()
	opp_crab.append(shell)
	var legs = shell.legs
	var claws = shell.claws
	#print_debug(opp_limbs)
	for i in legs:
		var leg = npc_legs[randi_range(0,npc_legs.size()-1)].instantiate()
		opp_crab.append(leg)
		
	for i in claws:
		var claw = npc_claws[randi_range(0,npc_claws.size()-1)].instantiate()
		opp_crab.append(claw)
		
	return(opp_crab)

func generate_player_deck() -> void:
	#Generates the players flipdeck based on their constructed crab
	#Called when the player selects the "Done" button during the build phase
	
	crab_limbs = overlay.get_node("Crab_Builder").get_node("CardManager").limbcards
	
	var possibleimpact = [1,1,2,2,3,3,4,4,5,5,6,6]
	if overlay.get_node("ATK").text:
		var totalcards = int(overlay.get_node("ATK").text) + int(overlay.get_node("DEF").text) + int(overlay.get_node("WILD").text)
		#print_debug(totalcards)
		
	for i in int(overlay.get_node("ATK").text):
		var card = atk_card.instantiate()
		add_child(card)
		card.name = str("ATK" + str(i))
		var impactval = randi_range(0,possibleimpact.size()-1)
		var cardimpact = possibleimpact[impactval]
		possibleimpact.remove_at(impactval)
		card.Effect = Card.Effect.ATTACK
		card.Impact = cardimpact
		card.get_node("CardFace/Label3D").text = str(cardimpact)
		player_deck.append(card)
		
	for i in int(overlay.get_node("DEF").text):
		var card = def_card.instantiate()
		add_child(card)
		card.name = str("DEF" + str(i))
		var impactval = randi_range(0,possibleimpact.size()-1)
		var cardimpact = possibleimpact[impactval]
		card.Effect = Card.Effect.DEFEND
		card.Impact = cardimpact
		possibleimpact.remove_at(impactval)
		card.get_node("CardFace/Label3D").text = str(cardimpact)
		player_deck.append(card)
		
	for i in crab_limbs.size():
		if crab_limbs[i].wild_added > 0:
			var card = get_node("WildCardHandler").get_wildcard(crab_limbs[i].wild_added_id).instantiate()
			add_child(card)
			card.name = str("WILD" + str(i))
			card.Effect = Card.Effect.WILD
			player_deck.append(card)
		
	for i in player_deck.size():
		assert(player_deck[i].Effect != Card.Effect.NONE)
		player_deck[i].global_position = deck_origin.global_position
		
	currentHP = playerhealth
	update_player_hp(0)
	player_deck.shuffle()
	
		
func generate_opponent_deck(oppname:String) -> void:
	#opp_limbs = generate_opponent_crabs()
	var oppman = get_node("TableHandler").find_child(oppname,true,false)
	
	opp_limbs = oppman.fighter
	opp_fighter = oppman
	var crab = opp_limbs
		
	var opp_atk = 0
	var opp_def = 0
	var opp_wild = []
	print_debug(oppman)
	for i in crab.size():
		opp_atk += crab[i].atk_added
		opp_def += crab[i].def_added
		opphealth += crab[i].hp_added
		if crab[i].wild_added:
			opp_wild.append(crab[i].wild_added_id)
	
	for i in opp_atk:
		var card = atk_card.instantiate()
		add_child(card)
		card.name = str("O_ATK" + str(i))
		var cardimpact = randi_range(1,6)
		card.Effect = Card.Effect.ATTACK
		card.Impact = cardimpact
		card.get_node("CardFace/Label3D").text = str(cardimpact)
		opponent_deck.append(card)
		
	for i in opp_def:
		var card = def_card.instantiate()
		add_child(card)
		card.name = str("O_DEF" + str(i))
		var cardimpact = randi_range(1,6)
		card.Effect = Card.Effect.DEFEND
		card.Impact = cardimpact
		card.get_node("CardFace/Label3D").text = str(cardimpact)
		opponent_deck.append(card)
		
	for i in opp_wild.size()-1:
		var card = WildCardHandler.get_wildcard(opp_wild[i]).instantiate()
		add_child(card)
		card.name = str("O_WILD" + str(i))
		var cardimpact = randi_range(1,6)
		card.Effect = Card.Effect.WILD
		card.Impact = cardimpact
		#card.get_node("CardFace/Label3D").text = str(cardimpact)
		opponent_deck.append(card)
		
	for i in opponent_deck.size():
		assert(opponent_deck[i].Effect != Card.Effect.NONE)
		opponent_deck[i].global_position = opp_deck_origin.global_position
		
	opponent_deck.shuffle()
	overlay.get_node("Opponent_Deck_Info").text = "Opponent attack: " + str(opp_atk)  + " Opponent defense: " + str(opp_def)  + " Opponent WILD: " + str(opp_wild.size())
	
func update_player_hp(HP_change: float) -> void:
	currentHP += HP_change
	overlay.get_node("HP_UI/HP_TEXT").text = str(currentHP) + "/" + str(playerhealth)
	overlay.get_node("HP_UI/HP_BAR").scale.x = currentHP/playerhealth

func _flip_from_deck() -> void:
	#Called to initate a card flip
	#sends card information to the CardFlip script
	
	if player_card_toflip < player_deck.size():
		cardflip.begin_flip(player_deck[player_card_toflip])
		player_card_toflip += 1
		
	if opp_card_to_flip < opponent_deck.size():
		cardflip.begin_flip_opp(opponent_deck[opp_card_to_flip])
		opp_card_to_flip += 1
	
func resolve_card_flip(flip: FlipData) -> void:
	var playercard = flip.player_card
	var oppcard = flip.opp_card
	
	if playercard && oppcard:
		#var playercard = player_deck[player_card_toflip-1]
		#var oppcard = opponent_deck[opp_card_to_flip-1]
	
		if playercard.Effect == Card.Effect.ATTACK && oppcard.Effect == Card.Effect.DEFEND:
			var resolve = playercard.Impact - oppcard.Impact
			if resolve > 0: 
				opphealth -= resolve
				opp_fighter.get_node("Opp_Fighter/Sprite3D/HP").text = str(opphealth)
			cardflip.punch_attack(playercard,false)
				
			
		if playercard.Effect == Card.Effect.DEFEND && oppcard.Effect == Card.Effect.DEFEND:
			var resolve = playercard.Impact - oppcard.Impact
			if resolve < 0: 
				opphealth += abs(resolve)
				opp_fighter.get_node("Opp_Fighter/Sprite3D/HP").text = str(opphealth)
			if resolve > 0:
				update_player_hp(resolve)
			
		if playercard.Effect == Card.Effect.DEFEND && oppcard.Effect == Card.Effect.ATTACK:
			var resolve = playercard.Impact - oppcard.Impact
			if resolve < 0:
				update_player_hp(resolve)
			cardflip.punch_attack(oppcard,true)
			
			
		if playercard.Effect == Card.Effect.ATTACK && oppcard.Effect == Card.Effect.ATTACK:
			update_player_hp(-oppcard.Impact)
			opphealth -= playercard.Impact
			opp_fighter.get_node("Opp_Fighter/Sprite3D/HP").text = str(opphealth)
			cardflip.punch_attack(playercard,false)
			cardflip.punch_attack(oppcard,true)
			
		if playercard.Effect == Card.Effect.WILD:
			EventBus.activate_wildcard.emit(flip,false)
			if playercard.Wildcardtype != 3 && oppcard.Effect == Card.Effect.ATTACK:
				update_player_hp(-oppcard.Impact)
			playercard.Played = true
			
		if oppcard.Effect == Card.Effect.WILD:
			EventBus.activate_wildcard.emit(flip,true)
			if oppcard.Wildcardtype != 3 && playercard.Effect == Card.Effect.ATTACK:
				opphealth -= playercard.Impact
				opp_fighter.get_node("Opp_Fighter/Sprite3D/HP").text = str(opphealth)
			oppcard.Played = true
		
	if playercard && playercard.Effect == Card.Effect.ATTACK && oppcard == null:
		opphealth -= playercard.Impact
		opp_fighter.get_node("Opp_Fighter/Sprite3D/HP").text = str(opphealth)
		cardflip.punch_attack(playercard,false)
		
	if oppcard && oppcard.Effect == Card.Effect.ATTACK && playercard == null:
		update_player_hp(-oppcard.Impact)
		cardflip.punch_attack(oppcard,true)	
	
func _cards_flipped(playercard: Node3D, oppcard: Node3D) -> void:
	var flip := FlipData.new()
	flip.flip_index = flips_this_battle
	flip.player_card = playercard
	flip.opp_card = oppcard
	resolve_card_flip(flip)
		
	# update flip state
	card_flips.append(flip)
	flips_this_battle += 1
	
	if flips_this_battle == 5 || flips_this_battle >= player_deck.size() && flips_this_battle >= opponent_deck.size():
		declare_winner()
		
func declare_winner() -> void:
	
	
	if currentHP > opphealth:
		print_debug("Player_Wins!")
		overlay.get_node("WinnerText").text = "Player Wins!"
		overlay.get_node("WinnerText").visible = true
		EventBus.player_wins.emit()
		
	if opphealth > currentHP:
		print_debug("Opponent_Wins!")
		overlay.get_node("WinnerText").text = "CPU Wins!"
		overlay.get_node("WinnerText").visible = true
		EventBus.player_loses.emit()
		
	if opphealth == currentHP:
		print_debug("Tie")
		overlay.get_node("WinnerText").text = "Tie :()"
		overlay.get_node("WinnerText").visible = true
		EventBus.draw.emit()
		
	overlay.get_node("DoneButton").visible = true
	
func _reset_table() -> void:
	player_deck.clear()
	opponent_deck.clear()
	
	
	get_tree().reload_current_scene()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# input processing
	if Input.is_action_just_pressed("confirm_crab"):
		EventBus.crab_finalized.emit()

	if !cardflip.is_flipping && Input.is_action_just_pressed("flip_card"):
		EventBus.flip_from_deck.emit()
