extends Node2D

@onready var steph = $"Steph"
@onready var interact = $"Steph/Interact"
@onready var label = $"Steph/Interact/Label"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	DialogueVariables.sceneStart = false
	
	if get_tree().has_meta("hallway"):
		var spawn = get_tree().get_meta("hallway")

		if spawn == "room":
			$Gaby.global_position = $"room spawn".global_position
		elif spawn == "courtyard":
			$Gaby.global_position = $"courtyard spawn".global_position

		get_tree().remove_meta("hallway")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if DialogueVariables.hasSchedule:
		steph.visible = true
		interact.visible = true

	if DialogueVariables.talkedToSteph:
		steph.visible = false
		interact.visible = false
		
	
