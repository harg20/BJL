class_name JuggernautShell extends Card

const hp_added = 8
const legs = 3
const claws = 1
const atk_added = 0
const def_added = 1
const wild_added = 1
const wild_added_id = wildcard.wildType.RIPOSTE

func _ready() -> void:
	var name = find_child("Name",true,false)
	name.text = card_name
	if wild_added > 0:
		find_child("wild_preview_hover").visible = true
		
	var image = find_child("CardImage",true,false)
	image.texture = texture
	var displaytextui = find_child("RichTextLabel",true,false)
	displaytextui.text = " ATK:" + str(atk_added) +" DEF:" + str(def_added) + " HP:" + str(hp_added) + " claws:" + str(claws) + " legs:" + str(legs) + " WILD: " + str(wild_added)
	if !owned:
		get_node("ShopPrice").text = "$" + str(shop_price) 
# Called when the node enters the scene tree for the first time.
