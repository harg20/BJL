extends Node

@onready var wildcardManager = $/root/Node3D/GameManager/WildCardHandler

# Called when the node enters the scene tree for the first time.


func _on_mouse_entered() -> void:
	var wildcardo = wildcardManager.get_wildcard(get_parent().wild_added_id).instantiate()
	print_debug(wildcardManager)
	var preview = get_node("wild_preview_hover_image/WildcardPreview")
	preview.visible = true
	preview.get_node("Description").text = wildcardo.DescriptionText
	wildcardo.queue_free()
	#preview.get_node("Description").text = "JEFF[font_size=100]"
	
	

	
	


func _on_mouse_exited() -> void:
	var preview = get_node("wild_preview_hover_image/WildcardPreview")
	preview.visible = false
	pass # Replace with function body.
