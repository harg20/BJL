extends Node

const CRUSHER_CLAW_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/crusher_claw.tscn"
const HERMIT_SHELL_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/hermit_shell.tscn"
const SCUTTLER_LEG_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/scuttler_leg.tscn"
const PINCHER_CLAW_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/pincher_claw.tscn"
const JUGGERNAUT_SHELL_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/juggernaut_shell.tscn"
const STABBER_LEG_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/stabber_leg.tscn"

var PartsInventory = []
var ShopInventory = []
var Table_NPC_Inventories: Dictionary [String,Array] = {"Jeff":[],"Jeff2":[],"Fronk":[]}

var crusher_claw_scene = preload(CRUSHER_CLAW_CARD_SCENE_PATH)
var hermit_shell_scene = preload(HERMIT_SHELL_CARD_SCENE_PATH)
var scuttler_leg_scene = preload(SCUTTLER_LEG_CARD_SCENE_PATH)
var pincher_claw_scene = preload(PINCHER_CLAW_CARD_SCENE_PATH)
var juggernaut_shell_scene = preload(JUGGERNAUT_SHELL_CARD_SCENE_PATH)
var stabber_leg_scene = preload(STABBER_LEG_CARD_SCENE_PATH)

var Legs = [scuttler_leg_scene,stabber_leg_scene]
var Claws = [crusher_claw_scene,pincher_claw_scene]
var Shells = [hermit_shell_scene,juggernaut_shell_scene]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ShopInventory.append(stabber_leg_scene)
	ShopInventory.append(crusher_claw_scene)
	ShopInventory.append(scuttler_leg_scene)
	
	PartsInventory.append(hermit_shell_scene)
	PartsInventory.append(scuttler_leg_scene)
	PartsInventory.append(crusher_claw_scene)
	PartsInventory.append(pincher_claw_scene)
	PartsInventory.append(juggernaut_shell_scene)
	PartsInventory.append(stabber_leg_scene)
	
	Table_NPC_Inventories["Fronk"] = PartsInventory
	Table_NPC_Inventories["Jeff"] = [juggernaut_shell_scene,crusher_claw_scene,stabber_leg_scene,stabber_leg_scene,stabber_leg_scene]
	Table_NPC_Inventories["Jeff2"] = [hermit_shell_scene, crusher_claw_scene,crusher_claw_scene,scuttler_leg_scene]
	
func purchase_from_shop(card: Node2D) -> void:
	var scene_to_add
	match card.card_id:
		Card.CardType.CLAW:
			scene_to_add = Claws.filter(func(claw): return claw.get_state().get_node_property_value(0,1) == card.claw_type)[0]

		Card.CardType.LEG:
			scene_to_add = Legs.filter(func(leg): return leg.get_state().get_node_property_value(0,2) == card.leg_type)[0]
			
		Card.CardType.SHELL:
			scene_to_add = Shells.filter(func(shell): return shell.get_state().get_node_property_value(0,3) == card.shell_type)[0]
			
			
	card.owned = true
	PartsInventory.append(scene_to_add)
	BettingManager.update_cash(-card.shop_price)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
