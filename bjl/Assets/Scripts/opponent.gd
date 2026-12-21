extends MeshInstance3D

@export var fighter: Array
var opp_name: String

# Called when the node enters the scene tree for the first time.
	

	
	
func _ready() -> void:
	get_node("NameTag").text = opp_name
	get_node("Opp_Fighter/Sprite3D").look_at(get_viewport().get_camera_3d().position,Vector3.UP,true)
# Called every frame. 'delta' is the elapsed time since the previous frame.
