class_name hp_ui extends Node

@export var label : RichTextLabel
@export var bar : ColorRect

const HP_BLEND_RATE := 10.0

var current : float
var max : float
var vis_hp : float

func set_hp(current: float, max: float) -> void:
	self.current = current
	self.max = max

	label.text = str(current) + "/" + str(max)

func _process(delta: float) -> void:
	# blend visual HP toward actual hp
	vis_hp = move_toward(vis_hp, current, HP_BLEND_RATE * delta)

	# bar animation
	var scale = vis_hp/max
	scale = max(scale, 0.0)
	bar.scale.x = scale
