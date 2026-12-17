extends Node2D

@onready var steph = $"Steph"
@onready var interact = $"Steph/Interact"
@onready var label = $"Steph/Interact/Label"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	DialogueVariables.sceneStart = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if DialogueVariables.hasSchedule:
		steph.visible = true
		interact.visible = true

	if DialogueVariables.talkedToSteph:
		steph.visible = false
		interact.visible = false
