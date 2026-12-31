class_name basecard extends Node3D

@export var Played: bool
@export var Impact: int
@export var Effect: Card.Effect





# text helper functions
func set_impact_label(text: String) -> void:
	get_node("CardFace/Label3D").text = text # TODO(chris): cache
