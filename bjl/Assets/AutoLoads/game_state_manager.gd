class_name game_state_manager extends Node

enum GameState {Table,Build,Combat,Spectate,FreeRoam,Shop}
@export var CurrentState: GameState

var overlay

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	EventBus.crab_finalized.connect(_enter_combat)
	EventBus.round_over.connect(_return_to_table)

func _enter_combat() -> void:
	set_game_state(GameState.Combat)
	print_debug("time_to_scrap")

func _return_to_table() -> void:
	set_game_state(GameState.Table)
	print_debug("back to the table")

func set_game_state(state: GameState) -> void:
	match state:
		GameState.Table:
			CurrentState = 0
			EventBus.game_state_table.emit()
			pass
		GameState.Build:
			CurrentState = 1
			EventBus.game_state_build.emit()
			pass
		GameState.Combat:
			CurrentState = 2
			EventBus.game_state_combat.emit()
			pass
		GameState.Spectate:
			CurrentState = 3
			EventBus.game_state_spectate.emit()
			pass
		GameState.FreeRoam:
			CurrentState = 4
			EventBus.game_state_freeroam.emit()
			pass
		GameState.Shop:
			CurrentState = 5
			EventBus.game_state_shop.emit()
			pass
