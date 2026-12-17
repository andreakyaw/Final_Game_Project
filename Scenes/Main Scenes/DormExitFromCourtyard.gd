extends Area2D
var nearby = false

#const Dorm: PackedScene = preload("res://Scenes/Main Scenes/GabysDorm.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.hide()
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


func _process(delta: float) -> void:
	if nearby and Input.is_action_just_pressed("Door"):
		get_tree().set_meta("hallway", "courtyard")
		get_tree().change_scene_to_file("res://Scenes/Main Scenes/Hallway.tscn")

func _on_body_entered(body):
	if body.name == "Gaby":
		nearby = true
		$Label.show()

func _on_body_exited(body):
	if body.name == "Gaby":
		nearby = false
		$Label.hide()
