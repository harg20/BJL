extends MeshInstance3D

@export var fighter: Array
var opp_name: String

# Called when the node enters the scene tree for the first time.
	

	
	
func _ready() -> void:
	get_node("NameTag").text = opp_name
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
