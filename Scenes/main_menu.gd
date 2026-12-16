extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

#got this from signals then click on pressed()
func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Main Scenes/GabysDorm.tscn")


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_credits_pressed() -> void:
	$CreditsPopup.popup_centered()
