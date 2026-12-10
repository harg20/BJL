extends Node3D
@export var wildcardscenes: Array[PackedScene] = []
enum wildType {SEVER,SAUCE,BEEF,OOPS,SNOWBALL,RIPOSTE}
var GameManager
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	EventBus.activate_wildcard.connect(_activate_wildcard)
	GameManager = get_parent()
	pass # Replace with function body.

func get_wildcard(Type:wildcard.wildType):
	return(wildcardscenes[Type])
			
func _activate_wildcard(Card: wildcard, OppCard: Node3D) -> void:
	var Type = Card.Wildcardtype
	match Type:
		wildType.SEVER:
			for i in  GameManager.opp_limbs.size():
				if GameManager.opp_limbs[i].card_id != 2:
					print_debug(GameManager.opp_limbs[i])
		wildType.SAUCE:
			for i in GameManager.player_deck.size():
				if !GameManager.player_deck[i].Played:
					if GameManager.player_deck[i].name.contains("ATK") || GameManager.player_deck[i].name.contains("DEF"):
						var impact = GameManager.player_deck[i].get_node("CardFace/Label3D").text
						impact = int(impact) + 1
						print_debug(impact)
						GameManager.player_deck[i].get_node("CardFace/Label3D").text = str(impact)
			
		wildType.BEEF:
			pass
		wildType.OOPS:
			pass
		wildType.SNOWBALL:
			pass
		wildType.RIPOSTE:
			print_debug(wildType)
			Card.Impact = GameManager.playerhealth - GameManager.currentHP
			Card.get_node("CardFace/Label3D").text = "RIP:" + str(Card.Impact)
			
			if OppCard.name.contains("DEF"):
				var resolve = Card.Impact - int(OppCard.get_node("CardFace/Label3D").text)
				if resolve > 0: 
					GameManager.opphealth -= resolve
					GameManager.opp_fighter.get_node("Sprite3D/HP").text = str(GameManager.opphealth)
					
			if OppCard.name.contains("ATK"):
				GameManager.opphealth -= int(Card.Impact)
				GameManager.opp_fighter.get_node("Sprite3D/HP").text = str(GameManager.opphealth)
			
			
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
