extends Area2D

var nearby = false

# Interview room scene
@export var InterviewRoom: PackedScene

# Courtyard scene (filler for now)
@export var courtyard: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.hide()
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if nearby and Input.is_action_just_pressed("inspect"):
		if SceneChange.scene == 0:
			get_tree().change_scene_to_packed(InterviewRoom)
		#when she gets to the interview
		elif SceneChange.scene == 1:
			#if courtyard != null:
				get_tree().change_scene_to_file("res://Scenes/Main Scenes/Courtyard.tscn")
				
func _on_body_entered(body):
	if body.name == "Gaby":
		nearby = true
		$Label.show()

func _on_body_exited(body):
	if body.name == "Gaby":
		nearby = false
		$Label.hide()
