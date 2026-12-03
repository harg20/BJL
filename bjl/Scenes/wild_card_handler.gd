extends Node3D

enum wildType {SEVER,SAUCE,BEEF,OOPS,SNOWBALL,RIPOSTE}
var GameManager
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	EventBus.activate_wildcard.connect(_activate_wildcard)
	GameManager = get_parent()
	pass # Replace with function body.


func _activate_wildcard(Type: wildType) -> void:
	match Type:
		wildType.SEVER:
			
			pass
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
			pass
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
