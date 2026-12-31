class_name wildcard extends Node3D

enum wildType {SEVER,SAUCE,BEEF,OOPS,SNOWBALL,RIPOSTE,DOUBLE_DOWN}

@export var Wildcardtype: wildType
@export var Played: bool
@export var Impact: int
@export var DescriptionText: String
@export var Effect: Card.Effect = Card.Effect.WILD
# Called when the node enters the scene tree for the first time.
