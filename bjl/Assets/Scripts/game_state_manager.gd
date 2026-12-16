extends Node

enum GameState {Table,Build,Combat,Spectate,FreeRoam}
var CurrentState: GameState
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	CurrentState = 0
	EventBus.crab_finalized.connect(_enter_combat)
	EventBus.round_over.connect(_return_to_table)

func _enter_combat() -> void:
	CurrentState = 2
	print_debug("time_to_scrap")

func _return_to_table() -> void:
	CurrentState = 0
	print_debug("back to the table")
