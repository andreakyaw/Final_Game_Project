extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	DialogueVariables.sceneStart = false
	print("Courtyard loaded!")
	print("Spawn: ", get_tree().get_meta("courtyard_spawn", "NOT SET"))

	if get_tree().has_meta("courtyard_spawn"):
		var spawn = get_tree().get_meta("courtyard_spawn")

		if spawn == "academy":
			$Gaby.global_position = $"academy spawn".global_position
		elif spawn == "dorm":
			$Gaby.global_position = $"dorm spawn".global_position

		get_tree().remove_meta("courtyard_spawn")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
