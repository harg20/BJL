class_name wildcard extends Node3D

enum wildType {SEVER,SAUCE,BEEF,OOPS,SNOWBALL,RIPOSTE,DOUBLE_DOWN}

@export var Wildcardtype: wildType
@export var Played: bool
@export var Impact: int
@export var DescriptionText: String
@export var Effect: Card.Effect = Card.Effect.WILD



# text helper functions
func set_impact_label(text: String) -> void:
	get_node("CardFace/Label3D").text = text # TODO(chris): cache
