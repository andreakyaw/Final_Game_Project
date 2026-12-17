extends Area2D
var nearby = false

@export var InterviewRoom: PackedScene = preload("res://Scenes/Main Scenes/InterviewRoom.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.hide()
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


func _process(delta: float) -> void:
	if nearby and Input.is_action_just_pressed("Door") and !TimeManager.currentDay == 0:
		if (!DialogueVariables.morning and DialogueVariables.interviewed and !TimeManager.diaryFound):
			return
		if SceneChange.scene == 0:
			get_tree().change_scene_to_packed(InterviewRoom)
			#get_tree().change_scene_to_file("res://Scenes/Main Scenes/InterviewRoom.tscn")
		elif SceneChange.scene == 1:
			get_tree().set_meta("courtyard_spawn", "dorm")
			get_tree().change_scene_to_file("res://Scenes/Main Scenes/Hallway.tscn")
			

func _on_body_entered(body):
	if body.name == "Gaby" and !TimeManager.currentDay == 0:
		if (!DialogueVariables.morning and DialogueVariables.interviewed and !TimeManager.diaryFound):
			return
		nearby = true
		$Label.show()

func _on_body_exited(body):
	if body.name == "Gaby" and !TimeManager.currentDay == 0:
		if (!DialogueVariables.morning and DialogueVariables.interviewed and !TimeManager.diaryFound):
			return
		nearby = false
		$Label.hide()
