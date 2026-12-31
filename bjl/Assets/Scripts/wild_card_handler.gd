extends Node3D
@export var wildcardscenes: Array[PackedScene] = []
#HOW TO add a wildcard:
#1. Add it to the WildType enum (see wild_card.gd)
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
			
func _activate_wildcard(flip: FlipData, IsNPC: bool) -> void:

	assert(flip.flip_index != FlipData.UNSET_INDEX, "Unset flip index, this breaks wildcards")

	var card = flip.player_card
	var OppCard = flip.opp_card

	var Type
	if !IsNPC:
		Type = card.Wildcardtype
	if IsNPC:
		Type = OppCard.Wildcardtype
	var target_limbs
	var target_deck
		
	match Type:
		wildcard.wildType.SEVER:
			if !IsNPC:
				target_limbs = GameManager.opp_limbs
				target_deck = GameManager.opponent_deck
			if IsNPC:
				target_limbs = GameManager.crab_limbs
				target_deck = GameManager.player_deck

			var limbtocut
			var limbs_minus_shell = target_limbs.filter(func(card): return card.card_id != 2)
			
			if limbs_minus_shell.size() > 0:
				limbtocut = limbs_minus_shell.pick_random()
				print_debug(limbs_minus_shell)
				print_debug(limbtocut)
				
				var cards_to_discard = limbtocut.atk_added
				var discarded = 0
				for i in range(target_deck.size()-1,-1,-1):
					if target_deck[i].Effect == Card.Effect.ATTACK && !target_deck[i].Played && discarded < cards_to_discard:
						print_debug("discarding: " + str(target_deck[i]))
						target_deck[i].queue_free()
						target_deck.remove_at(i)
						discarded += 1
						
				cards_to_discard = limbtocut.def_added
				discarded = 0
				for i in range(target_deck.size()-1,-1,-1):
					if target_deck[i].Effect == Card.Effect.DEFEND && !target_deck[i].Played && discarded < cards_to_discard:
						print_debug("discarding: " + str(target_deck[i]))
						target_deck[i].queue_free()
						target_deck.remove_at(i)
						discarded += 1
							
				cards_to_discard = limbtocut.wild_added
				discarded = 0
				if  limbtocut.wild_added > 0:
					for i in range(target_deck.size()-1,-1,-1):
						if target_deck[i].Effect == Card.Effect.WILD && target_deck[i].Wildcardtype == limbtocut.wild_added_id && !target_deck[i].Played && discarded < cards_to_discard:
							print_debug("discarding: " + str(target_deck[i]))
							target_deck[i].queue_free()					
							target_deck.remove_at(i)
							discarded += 1		
					
		# +1 impact on all atk/def cards after this
		wildcard.wildType.SAUCE:
			if IsNPC:
				target_limbs = GameManager.opp_limbs
				target_deck = GameManager.opponent_deck
			if !IsNPC:
				target_limbs = GameManager.crab_limbs
				target_deck = GameManager.player_deck
			
			for i in target_deck.size():
				if !target_deck[i].Played:
					if target_deck[i].Effect == Card.Effect.ATTACK || target_deck[i].Effect == Card.Effect.DEFEND:
						var impact = target_deck[i].Impact
						impact = impact + 1
						target_deck[i].Impact = impact
						# print_debug(impact)
						target_deck[i].set_impact_label(str(impact)) # update UI
			
		wildcard.wildType.BEEF:
			var new_hp = 20
			if IsNPC:
				for cards in GameManager.opponent_deck:
						new_hp -= 7
				if new_hp > 0:
					GameManager.opp_fighter.get_node("Opp_Fighter/Sprite3D/HP").text = str(GameManager.opp_health + new_hp)
			if !IsNPC:
				for cards in GameManager.player_deck:
					new_hp -= 7
				if new_hp > 0:
					GameManager.update_player_hp(new_hp)
			pass
		wildcard.wildType.OOPS:
			pass

		# each consecutive defend gains +2 impact
		wildcard.wildType.SNOWBALL:
			pass

		wildcard.wildType.RIPOSTE:
			var other_card
			
			if !IsNPC:
				
				card.Impact = GameManager.playerhealth - GameManager.currentHP
				card.set_impact_label("RIP:" + str(card.Impact))
				other_card = OppCard
			if IsNPC:
				OppCard.Impact = GameManager.playerhealth - GameManager.currentHP
				card.set_impact_label("RIP:" + str(OppCard.Impact))
				other_card = Card
			
			if OppCard.Effect == Card.Effect.DEFEND:
				var resolve = card.Impact - OppCard.Impact
				if resolve > 0: 
					GameManager.opphealth -= resolve
					GameManager.opp_fighter.get_node("Opp_Fighter/Sprite3D/HP").text = str(GameManager.opphealth)
					
			if OppCard.Effect == Card.Effect.ATTACK:
				GameManager.opphealth -= int(card.Impact)
				GameManager.opp_fighter.get_node("Opp_Fighter/Sprite3D/HP").text = str(GameManager.opphealth)
			
		# replay the last card flip
		wildcard.wildType.DOUBLE_DOWN:
			var index := flip.flip_index
			# there must have been at least 1 card flip prior to this...
			if index > 0:
				var prev_flip_index = index - 1
				var prev_flip = GameManager.card_flips[prev_flip_index]
				GameManager.resolve_card_flip(prev_flip)

				# animation feedback
				GameManager.cardflip.punch_scale(prev_flip.player_card)
				GameManager.cardflip.punch_scale(prev_flip.opp_card)
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
