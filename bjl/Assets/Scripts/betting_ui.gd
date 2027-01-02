class_name betting_ui extends Control

# player / opp selection
@export var target_group : ButtonGroup
@export var player_toggle : Button
@export var opp_toggle : Button

# betting amount
@export var bet_entry: TextEdit
@export var sub_5_button : Button
@export var add_5_button : Button
@export var max_button : Button

# bet locked in
@export var confirm_button : Button
@export var locked_in_root : Node
@export var locked_in_label : Label

var is_player : bool

func _ready() -> void:
	target_group.pressed.connect(set_player_opp)

	add_5_button.pressed.connect(add_5)
	sub_5_button.pressed.connect(sub_5)
	max_button.pressed.connect(max_bet)


	confirm_button.pressed.connect(confirm_bet)
	locked_in_root.visible = false

func set_player_opp(clicked: Button) -> void:
	is_player = (clicked == player_toggle)

func add_5() -> void:
	var bet = BettingManager.bet_amount + 5
	bet = clamp(bet, 0, BettingManager.player_cash)
	BettingManager.bet_amount = bet

	bet_entry.text = str(BettingManager.bet_amount)

func sub_5() -> void:
	var bet = BettingManager.bet_amount -5 
	bet = clamp(bet, 0, BettingManager.player_cash)
	BettingManager.bet_amount = bet

	bet_entry.text = str(BettingManager.bet_amount)

func max_bet() -> void:
	BettingManager.bet_amount = BettingManager.player_cash
	bet_entry.text = str(BettingManager.bet_amount)



func confirm_bet() -> void:
	locked_in_root.visible = true

	var target : String
	if target_group.get_pressed_button() == player_toggle:
		target = "ME"
	else:
		target = "OPP"

	locked_in_label.text = "$" + str(BettingManager.bet_amount) + "\non " + target
	EventBus.bet_entered.emit()
