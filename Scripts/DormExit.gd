extends Area2D

var nearby = false

# Interview room scene
@export var InterviewRoom: PackedScene

# Courtyard scene (filler for now)
@export var courtyard: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("DormExit here")
	$Label.hide()
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	
func _on_body_entered(body):
	if body.name == "Gaby":
		nearby = true
		$Label.show()

	if body.name == "Gaby":
		nearby = true
		$Label.show()

func _on_body_exited(body):
	if body.name == "Gaby":
		nearby = false
		$Label.hide()
