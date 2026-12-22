extends Node3D
@export var wildcardscenes: Array[PackedScene] = []
enum wildType {SEVER,SAUCE,BEEF,OOPS,SNOWBALL,RIPOSTE, DOUBLE_DOWN}
#HOW TO add a wildcard:
#1. Add it to the WildType enum
#2. Create an inherited scene of the wild_card.tscn with the name wild_card_(wildType).tscn
#3. In the scene, define its description text and set its wildType
#4. In this script, in the _activate_wildcard function, define what should happen when that card is played
#5. Add the scene to the wildcardscenes packed scene array, at the position in the array corresponding to its index in the enum (SEVER scene is at index 0, etc)
#6. Add the wildcard to a limb. This can be done by creating or modifying a claw, leg or shell to have its wild_added value = 1 and its wild_added_id set to the new wildcards wildType
var GameManager
func _ready() -> void:
	EventBus.activate_wildcard.connect(_activate_wildcard)
	GameManager = get_parent()
	pass # Replace with function body.

func get_wildcard(Type:wildcard.wildType):
	return(wildcardscenes[Type])
			
func _activate_wildcard(card: Node3D, OppCard: Node3D,IsNPC: bool) -> void:
	var Type
	if !IsNPC:
		Type = card.Wildcardtype
	if IsNPC:
		Type = OppCard.Wildcardtype
	var target_limbs
	var target_deck
		
	match Type:
		wildType.SEVER:
			if !IsNPC:
				target_limbs = GameManager.opp_limbs
				target_deck = GameManager.opponent_deck
			if IsNPC:
				target_limbs = GameManager.crab_limbs
				target_deck = GameManager.player_deck

			var limbtocut
			var limbs_minus_shell = target_limbs.filter(func(card): return card.card_id != 2)
			print_debug(target_limbs)
			
			limbtocut = limbs_minus_shell.pick_random()
			print_debug(limbs_minus_shell)
			print_debug(limbtocut)
			
			var cards_to_discard = limbtocut.atk_added
			var discarded = 0
			for i in range(target_deck.size()-1,-1,-1):
				if target_deck[i].name.contains("ATK")&& !target_deck[i].Played && discarded < cards_to_discard:
					print_debug("discarding: " + str(target_deck[i]))
					target_deck[i].queue_free()
					target_deck.remove_at(i)
					discarded += 1
					
			cards_to_discard = limbtocut.def_added
			discarded = 0
			for i in range(target_deck.size()-1,-1,-1):
				if target_deck[i].name.contains("DEF")&& !target_deck[i].Played && discarded < cards_to_discard:
					print_debug("discarding: " + str(target_deck[i]))
					target_deck[i].queue_free()
					target_deck.remove_at(i)
					discarded += 1
						
			cards_to_discard = limbtocut.wild_added
			discarded = 0
			if  limbtocut.wild_added > 0:
				for i in range(target_deck.size()-1,-1,-1):
					if target_deck[i].name.contains("WILD") && target_deck[i].Wildcardtype == limbtocut.wild_added_id && !target_deck[i].Played && discarded < cards_to_discard:
						print_debug("discarding: " + str(target_deck[i]))
						target_deck[i].queue_free()					
						target_deck.remove_at(i)
						discarded += 1		
					
		wildType.SAUCE:
			if IsNPC:
				target_limbs = GameManager.opp_limbs
				target_deck = GameManager.opponent_deck
			if !IsNPC:
				target_limbs = GameManager.crab_limbs
				target_deck = GameManager.player_deck
			
			for i in target_deck.size():
				if !target_deck[i].Played:
					if target_deck[i].name.contains("ATK") || target_deck[i].name.contains("DEF"):
						var impact = target_deck[i].get_node("CardFace/Label3D").text
						impact = int(impact) + 1
						print_debug(impact)
						target_deck[i].get_node("CardFace/Label3D").text = str(impact)
			
		wildType.BEEF:
			pass
		wildType.OOPS:
			pass
		wildType.SNOWBALL:
			pass
		wildType.RIPOSTE:
			var other_card
			
			if !IsNPC:
				
				card.Impact = GameManager.playerhealth - GameManager.currentHP
				card.get_node("CardFace/Label3D").text = "RIP:" + str(card.Impact)
				other_card = OppCard
			if IsNPC:
				OppCard.Impact = GameManager.playerhealth - GameManager.currentHP
				OppCard.get_node("CardFace/Label3D").text = "RIP:" + str(OppCard.Impact)
				other_card = Card
			
			if OppCard.name.contains("DEF"):
				var resolve = card.Impact - int(OppCard.get_node("CardFace/Label3D").text)
				if resolve > 0: 
					GameManager.opphealth -= resolve
					GameManager.opp_fighter.get_node("Opp_Fighter/Sprite3D/HP").text = str(GameManager.opphealth)
					
			if OppCard.name.contains("ATK"):
				GameManager.opphealth -= int(card.Impact)
				GameManager.opp_fighter.get_node("Opp_Fighter/Sprite3D/HP").text = str(GameManager.opphealth)
			
		# replay the last card flip
		wildType.DOUBLE_DOWN:
			# there must have been at least 1 card flip prior to this...
			if GameManager.flips_this_battle > 0:
				var last_flip_index = GameManager.flips_this_battle - 1
				var last_flip = GameManager.card_flips[last_flip_index]
				GameManager.resolve_card_flip(last_flip.player_card, last_flip.opp_card)

				# animation feedback
				GameManager.cardflip.punch_scale(last_flip.player_card)
				GameManager.cardflip.punch_scale(last_flip.opp_card)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
