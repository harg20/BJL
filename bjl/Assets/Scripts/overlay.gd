extends Control

@export var player_hp : hp_ui
@export var opp_hp : hp_ui
@export var betting_ui : betting_ui

var shell_slot
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	EventBus.game_state_table.connect(_table_ui)
	EventBus.game_state_build.connect(_build_ui)
	EventBus.game_state_combat.connect(_combat_ui)
	EventBus.game_state_spectate.connect(_spectate_ui)
	EventBus.game_state_freeroam.connect(_freeroam_ui)
	EventBus.game_state_shop.connect(_shop_ui)
	
	shell_slot = get_node("Crab_Builder/ShellCardSlot")
	
	
func _table_ui() -> void:
	
	var buttons = get_node("PickOpp").get_children()
	for button in buttons:
		button.text = PlayerInventory.Table_NPC_Inventories.keys()[buttons.find(button)]
		
	get_node("PickOpp").visible = true
	get_node("ATK").visible = false
	get_node("DEF").visible = false
	get_node("WILD").visible = false
	get_node("FlipButton").visible = false
	get_node("Opponent_Deck_Info").visible = false
	shell_slot.process_mode = shell_slot.PROCESS_MODE_DISABLED
	shell_slot.visible = false
	
	player_hp.visible = false
	
func _build_ui() -> void:
	get_node("ATK").visible = true
	get_node("DEF").visible = true
	get_node("WILD").visible = true
	get_node("Opponent_Deck_Info").visible = true
	shell_slot.visible = true
	shell_slot.process_mode = shell_slot.PROCESS_MODE_INHERIT
	player_hp.visible = true
	get_node("PickOpp").visible = false
	get_node("ShopButton").visible = false
	
func _combat_ui() -> void:
	get_node("ATK").visible = false
	get_node("DEF").visible = false
	get_node("WILD").visible = false
	get_node("FlipButton").visible = true
	get_node("Opponent_Deck_Info").visible = false
	get_node("ShopButton").visible = false
	get_node("Button").visible = false
	
func _spectate_ui() -> void:
	pass
func _freeroam_ui() -> void:
	pass
func _shop_ui() -> void:
	get_node("ATK").visible = false
	get_node("DEF").visible = false
	get_node("WILD").visible = false
	get_node("FlipButton").visible = false
	get_node("Opponent_Deck_Info").visible = false
	get_node("Crab_Builder/ShellCardSlot").visible = false
	player_hp.visible = false
	get_node("PickOpp").visible = false
	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
