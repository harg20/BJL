extends Node3D

@export var opponent: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#for players in PlayerInventory.Table_NPC_Inventories:
		#var crab =	get_parent().generate_opponent_crabs(players)
		
		
	_make_opponents()

func _make_opponents() -> void:
	var seats = get_children()
	for seat in seats:
		if !seat.occupied:
			var new_opp = opponent.instantiate()
			var opp_atk = 0
			var opp_def = 0
			var opp_wild = 0
			var opp_health = 0
			seat.add_child(new_opp)
			seat.occupied = true
			new_opp.name = PlayerInventory.Table_NPC_Inventories.keys()[seats.find(seat)]
			new_opp.fighter = get_parent().generate_opponent_crabs(new_opp.name)
			
			new_opp.get_node("NameTag").text = new_opp.name
			print_debug(new_opp.name,new_opp.fighter)
			for parts in new_opp.fighter:
				opp_atk += parts.atk_added
				opp_def += parts.def_added
				opp_health += parts.hp_added
				if parts.wild_added:
					opp_wild += parts.wild_added
			new_opp.get_node("CrabParts").text = " ATK:" + str(opp_atk) + " DEF:" + str(opp_def) + " WILD:"+ str(opp_wild) + " HP:"+ str(opp_health)
			#new_opp.get_node("CrabParts").text = str(new_opp.fighter)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
