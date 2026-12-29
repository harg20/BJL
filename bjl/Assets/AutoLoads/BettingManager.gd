extends Node

var player_start_cash = 10.00
var player_cash
var bet_amount
var bet_total = 0.00


var bet_entry: TextEdit
@export var cash_mult = 2.00
var cashui: RichTextLabel
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	
	
	EventBus.bet_entered.connect(_bet_entered)
	EventBus.player_wins.connect(_settle_bet_win)
	EventBus.player_loses.connect(_settle_bet_loss)
	EventBus.draw.connect(_settle_bet_draw)
	
	player_cash = player_start_cash
	
	
func update_cash(cash_change: float) -> void:
	player_cash += cash_change
	cashui.text = "$" + str(player_cash)
	
	
func _bet_entered() -> void:
	bet_amount = float(bet_entry.text)
	bet_entry.text = ""
	if bet_amount > player_cash:
		bet_amount = player_cash
	player_cash -= bet_amount
	cashui.text = "$" + str(player_cash)
	bet_total += bet_amount
		
func _settle_bet_win() -> void:
	if bet_amount:
		player_cash += bet_total*cash_mult
		cashui.text = "$" + str(player_cash)
	bet_amount = 0
	bet_total = 0
	
func _settle_bet_loss() -> void:
	#player_cash -= bet_amount
	if bet_amount:
		cashui.text = "$" + str(player_cash)
	bet_amount = 0
	bet_total = 0
	
func _settle_bet_draw() -> void:
	if bet_amount:
		player_cash += bet_total
	cashui.text = "$" + str(player_cash)
	bet_amount = 0
	bet_total = 0
# Called every frame. 'delta' is the elapsed time since the previous frame.
