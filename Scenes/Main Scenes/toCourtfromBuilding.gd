extends Area2D
var nearby = false

#const Courtyard: PackedScene = preload("res://Scenes/Main Scenes/Courtyard.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.hide()
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


func _process(delta: float) -> void:
	if nearby and Input.is_action_just_pressed("Door"):
		get_tree().set_meta("courtyard_spawn", "academy")
		get_tree().change_scene_to_file("res://Scenes/Main Scenes/Courtyard.tscn")

func _on_body_entered(body):
	if body.name == "Gaby":
		print("Gaby entered door area!")
		nearby = true
		$Label.show()
		
func _on_body_exited(body):
	if body.name == "Gaby":
		nearby = false
		$Label.hide()
