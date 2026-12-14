extends Node2D


@export var dialogue: DialogueResource

# Called when the node enters the scene tree for the first time.
func _ready():
	DialogueManager.show_dialogue_balloon_scene(
		"res://balloon.tscn",
		dialogue,
		"start"
	)
	await DialogueManager.dialogue_ended
	#$Start.hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
#	pass
