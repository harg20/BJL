extends Node

const CRUSHER_CLAW_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/crusher_claw.tscn"
const HERMIT_SHELL_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/hermit_shell.tscn"
const SCUTTLER_LEG_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/scuttler_leg.tscn"

var PartsInventory = []

var Legs = [ScuttlerLeg]
var Claws = [CrusherClaw]
var Shells = [HermitShell]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var starter_claw_card_scene = preload(CRUSHER_CLAW_CARD_SCENE_PATH)
	var starter_shell_card_scene = preload(HERMIT_SHELL_CARD_SCENE_PATH)
	var starter_leg_card_scene = preload(SCUTTLER_LEG_CARD_SCENE_PATH)
	
	PartsInventory.append(starter_shell_card_scene)
	PartsInventory.append(starter_leg_card_scene)
	PartsInventory.append(starter_claw_card_scene)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
