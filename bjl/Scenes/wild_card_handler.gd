extends Node3D

enum wildType {SEVER,SAUCE,BEEF,OOPS,SNOWBALL,RIPOSTE}
var GameManager
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameManager = get_parent()
	pass # Replace with function body.


func _activate_wildcard(Type: wildType) -> void:
	match Type:
		wildType.SEVER:
			pass
		wildType.SAUCE:
			pass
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
