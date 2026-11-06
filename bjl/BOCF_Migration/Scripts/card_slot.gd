extends Node2D

enum CardType {CLAW,LEG,SHELL}

var card_in_slot: Node2D
@export var slot_type: CardType
# Called when the node enters the scene tree for the first time.
