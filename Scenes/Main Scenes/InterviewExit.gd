extends Area2D

var nearby = false

func _ready() -> void:
	$Label.hide()
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


func _process(delta: float) -> void:
	if nearby and Input.is_action_just_pressed("inspect") and TimeManager.canReadDiary:
		SceneChange.scene = 1
		get_tree().change_scene_to_file("res://Scenes/Main Scenes/GabysDorm.tscn")


func _on_body_entered(body):
	if body.name == "Gaby" and TimeManager.canReadDiary:
		nearby = true
		$Label.show()


func _on_body_exited(body):
	if body.name == "Gaby" and TimeManager.canReadDiary:
		nearby = false
		$Label.hide()
