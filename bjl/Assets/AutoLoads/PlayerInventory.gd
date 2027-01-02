extends Node

const CRUSHER_CLAW_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/crusher_claw.tscn"
const PINCHER_CLAW_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/pincher_claw.tscn"
const GRABBER_CLAW_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/grabber_claw.tscn"
const GARDNER_CLAW_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/gardner_claw.tscn"
const FIDDLER_CLAW_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/fiddler_claw.tscn"
const PICKER_CLAW_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/picker_claw.tscn"
const PISTOL_CLAW_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/pistol_claw.tscn"

const SCUTTLER_LEG_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/scuttler_leg.tscn"
const STABBER_LEG_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/stabber_leg.tscn"
const PRYER_LEG_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/pryer_leg.tscn"
const SHAMBLER_LEG_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/shambler_leg.tscn"
const STOMPER_LEG_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/stomper_leg.tscn"
const SWIMMER_LEG_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/swimmer_leg.tscn"
const EXCAVATOR_LEG_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/excavator_leg.tscn"

const HERMIT_SHELL_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/hermit_shell.tscn"
const JUGGERNAUT_SHELL_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/juggernaut_shell.tscn"
const MUTANT_SHELL_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/mutant_shell.tscn"
const BLUE_SHELL_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/blue_shell.tscn"
const SPIDER_SHELL_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/spider_shell.tscn"
const VETERAN_SHELL_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/veteran_shell.tscn"
const SODA_SHELL_CARD_SCENE_PATH = "res://BOCF_Migration/Cards/soda_shell.tscn"


var PartsInventory = []
var ShopInventory = []
var Table_NPC_Inventories: Dictionary [String,Array] = {"Jeff":[],"Larry":[],"Fronk":[]}

var crusher_claw_scene = preload(CRUSHER_CLAW_CARD_SCENE_PATH)
var pincher_claw_scene = preload(PINCHER_CLAW_CARD_SCENE_PATH)
var fiddler_claw_scene = preload(FIDDLER_CLAW_CARD_SCENE_PATH)
var pistol_claw_scene = preload(PISTOL_CLAW_CARD_SCENE_PATH)
var gardner_claw_scene = preload(GARDNER_CLAW_CARD_SCENE_PATH)
var picker_claw_scene = preload(PICKER_CLAW_CARD_SCENE_PATH)
var grabber_claw_scene = preload(GRABBER_CLAW_CARD_SCENE_PATH)

var stabber_leg_scene = preload(STABBER_LEG_CARD_SCENE_PATH)
var scuttler_leg_scene = preload(SCUTTLER_LEG_CARD_SCENE_PATH)
var pryer_leg_scene = preload(PRYER_LEG_CARD_SCENE_PATH)
var shambler_leg_scene = preload(SHAMBLER_LEG_CARD_SCENE_PATH)
var stomper_leg_scene = preload(STOMPER_LEG_CARD_SCENE_PATH)
var excavator_leg_scene = preload(EXCAVATOR_LEG_CARD_SCENE_PATH)
var swimmer_leg_scene = preload(SWIMMER_LEG_CARD_SCENE_PATH)

var juggernaut_shell_scene = preload(JUGGERNAUT_SHELL_CARD_SCENE_PATH)
var hermit_shell_scene = preload(HERMIT_SHELL_CARD_SCENE_PATH)
var mutant_shell_scene = preload(MUTANT_SHELL_CARD_SCENE_PATH)
var blue_shell_scene = preload(BLUE_SHELL_CARD_SCENE_PATH)
var spider_shell_scene = preload(SPIDER_SHELL_CARD_SCENE_PATH)
var veteran_shell_scene = preload(VETERAN_SHELL_CARD_SCENE_PATH)
var soda_shell_scene = preload(SODA_SHELL_CARD_SCENE_PATH)



var Legs = [scuttler_leg_scene,stabber_leg_scene,pryer_leg_scene, shambler_leg_scene, stomper_leg_scene,excavator_leg_scene,swimmer_leg_scene]
var Claws = [crusher_claw_scene,pincher_claw_scene,fiddler_claw_scene,pistol_claw_scene,gardner_claw_scene,picker_claw_scene,grabber_claw_scene]
var Shells = [hermit_shell_scene,juggernaut_shell_scene,mutant_shell_scene,blue_shell_scene,spider_shell_scene,veteran_shell_scene,soda_shell_scene]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	ShopInventory.append(stabber_leg_scene)
	ShopInventory.append(scuttler_leg_scene)
	ShopInventory.append(pryer_leg_scene)
	ShopInventory.append(shambler_leg_scene)
	ShopInventory.append(stomper_leg_scene)
	ShopInventory.append(excavator_leg_scene)
	ShopInventory.append(swimmer_leg_scene)
	
	
	ShopInventory.append(mutant_shell_scene)
	ShopInventory.append(blue_shell_scene)
	ShopInventory.append(spider_shell_scene)
	ShopInventory.append(veteran_shell_scene)
	ShopInventory.append(soda_shell_scene)
	
	ShopInventory.append(fiddler_claw_scene)
	ShopInventory.append(pistol_claw_scene)
	ShopInventory.append(gardner_claw_scene)
	ShopInventory.append(picker_claw_scene)
	ShopInventory.append(grabber_claw_scene)
	ShopInventory.append(crusher_claw_scene)
	
	
	PartsInventory.append(hermit_shell_scene)
	PartsInventory.append(scuttler_leg_scene)
	PartsInventory.append(crusher_claw_scene)
	PartsInventory.append(pincher_claw_scene)
	PartsInventory.append(juggernaut_shell_scene)
	PartsInventory.append(stabber_leg_scene)
	
	Table_NPC_Inventories["Fronk"] = PartsInventory
	Table_NPC_Inventories["Jeff"] = [juggernaut_shell_scene,crusher_claw_scene,stabber_leg_scene,stabber_leg_scene,stabber_leg_scene]
	Table_NPC_Inventories["Larry"] = [hermit_shell_scene, crusher_claw_scene,crusher_claw_scene,scuttler_leg_scene]
	
func purchase_from_shop(card: Node2D) -> void:
	var scene_to_add
	if card.shop_price <= BettingManager.player_cash:
		match card.card_id:
			Card.CardType.CLAW:
				scene_to_add = Claws.filter(func(claw): return claw.get_state().get_node_property_value(0,1) == card.claw_type)[0]
				

			Card.CardType.LEG:
				print_debug(Legs[1].get_state().get_node_property_value(0,2))
				scene_to_add = Legs.filter(func(leg): return leg.get_state().get_node_property_value(0,2) == card.leg_type)[0]
			
				
			Card.CardType.SHELL:
				scene_to_add = Shells.filter(func(shell): return shell.get_state().get_node_property_value(0,2) == card.shell_type)[0]
			
		card.owned = true
		PartsInventory.append(scene_to_add)
		ShopInventory.erase(scene_to_add)
		BettingManager.update_cash(-card.shop_price)
		card.get_node("ShopPrice").visible = false
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
