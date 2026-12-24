extends Node3D

@export var speed: float = 3.0
@export var angle_degrees: float = 65.0
@export var gravity: float = 9.81
@export var rot_speed: float = 400

@export var card_to_flip: Node3D
@export var opp_card_to_flip: Node3D

var is_flipping := false # flip animation state

var velocity: Vector3
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_velocities()


func set_velocities() -> void:
	var angle_rad = deg_to_rad(angle_degrees)
	var horizontal_speed = speed * cos(angle_rad)
	var vertical_speed = speed * sin(angle_rad)
	
	velocity = transform.basis.x * horizontal_speed
	velocity.y = vertical_speed

func begin_flip(card: Node3D) -> void:
	is_flipping = true
	card_to_flip = card
	speed += 0.2
	angle_degrees -= 1

func begin_flip_opp(card: Node3D) -> void:
	is_flipping = true
	opp_card_to_flip = card
	speed += 0.2
	angle_degrees -= 1
	
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	
	if card_to_flip && card_to_flip.position.y > -0.8|| opp_card_to_flip && opp_card_to_flip.position.y > -0.8:
		velocity.y -= gravity * delta
		if card_to_flip:
			card_to_flip.position += velocity * delta
		if opp_card_to_flip:
			opp_card_to_flip.position += velocity * delta
		
		if card_to_flip && card_to_flip.rotation_degrees.x >= -90|| opp_card_to_flip &&opp_card_to_flip.rotation_degrees.x >= -90:
			if card_to_flip:
				card_to_flip.rotation_degrees.x -= rot_speed * delta
				card_to_flip.rotation_degrees.y -= rot_speed * delta
			
			if opp_card_to_flip:
				opp_card_to_flip.rotation_degrees.x -= rot_speed * delta
				opp_card_to_flip.rotation_degrees.y -= rot_speed * delta
			
	else:
		
		if card_to_flip && card_to_flip.rotation_degrees.x <= -90 || opp_card_to_flip && opp_card_to_flip.rotation_degrees.x <= -90:
			#EventBus.cards_flipped.emit(card_to_flip,opp_card_to_flip)
			
			if card_to_flip:
				card_to_flip.Played = true
			if opp_card_to_flip:
				opp_card_to_flip.Played = true
			print_debug("flipped")
			is_flipping = false
			EventBus.cards_flipped.emit(card_to_flip,opp_card_to_flip)
			
		card_to_flip = null
		opp_card_to_flip = null
		set_velocities()


func punch_scale(card: Node3D) -> void:
	var tween = get_tree().create_tween()
	var orig_scale = card.scale
	tween.tween_property(card, "scale", orig_scale*2.0, 0.2).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_IN)
	tween.chain().tween_property(card, "scale", orig_scale, 0.2).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
	
func punch_attack(card: Node3D, is_opp: bool) -> void:
	var distance = .3
	var tween = get_tree().create_tween()
	var orig_position = card.position.z
	var target_z = orig_position + distance if is_opp else orig_position - distance
	tween.tween_property(card, "position:z", target_z, 0.7).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_IN)
	tween.chain().tween_property(card, "position:z", orig_position, 0.4).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
