extends Area2D
var nearby = false

@export var InterviewRoom: PackedScene
@export var Courtyard: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.hide()
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


func _process(delta: float) -> void:
	if nearby and Input.is_action_just_pressed("inspect"):
		if SceneChange.scene == 0:
			get_tree().change_scene_to_packed(InterviewRoom)
		elif SceneChange.scene == 1:
			get_tree().change_scene_to_packed(Courtyard)

func _on_body_entered(body):
	if body.name == "Gaby":
		nearby = true
		$Label.show()

func _on_body_exited(body):
	if body.name == "Gaby":
		nearby = false
		$Label.hide()
