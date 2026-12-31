class_name Card extends Node

enum Effect {NONE, ATTACK, DEFEND, WILD}
enum CardType {CLAW,LEG,SHELL}
enum ClawType {NONE,CRUSHER,PINCHER,FIDDLER,PISTOL,GARDNER,PICKER,GRABBER}
enum LegType {NONE,SCUTTLER,SHAMBLER,PRYER,EXCAVATOR,SWIMMER,STOMPER,STABBER}
enum ShellType {NONE,BLUE,HERMIT,SODA,JUGGERNAUT,SPIDER,VETERAN,MUTANT}

@export var card_id: CardType
@export var claw_type: ClawType
@export var leg_type: LegType
@export var shell_type: ShellType
@export var display_text: String
@export var texture: Texture2D
@export var shop_price: float
@export var owned: bool
@export var card_name: String

signal hovered
signal hovered_off

var hand_position

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_parent().connect_card_signals(self)
	var image = find_child("CardImage",true,false)
	image.texture = texture
	var displaytextui = find_child("RichTextLabel",true,false)
	displaytextui.text =  display_text
	if !owned:
		get_node("ShopPrice").text = str(shop_price)
	


# Called every frame. 'delta' is the elapsed time since the previous frame
	
	


func _on_mouse_entered() -> void:
	emit_signal("hovered",self)
	
	pass # Replace with function body.
	
	


func _on_mouse_exited() -> void:
	emit_signal("hovered_off",self)
	pass # Replace with function body.
