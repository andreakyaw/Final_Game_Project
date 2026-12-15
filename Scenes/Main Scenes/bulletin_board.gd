extends Area2D
var nearby = false
var dialogueActive = false

@export var dialogue_resource: DialogueResource
@export var dialogue_title: String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.hide()
	DialogueManager.dialogue_started.connect(_on_dialogue_started)
	DialogueManager.dialogue_ended.connect(_on_dialogue_ended)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if dialogueActive:
		$Label.hide()
		return
	nearby = false
	for body in get_overlapping_bodies():
		if body.name == "Gaby":
			nearby = true
	if nearby:
		$Label.show()
		if Input.is_action_just_pressed("inspect"):
			if dialogue_resource != null:
				DialogueManager.show_dialogue_balloon_scene(
					"res://balloon.tscn",
					dialogue_resource,
					dialogue_title)
	else:
		$Label.hide()
func _on_dialogue_started(_resource: DialogueResource):
	dialogueActive = true
	$Label.hide()
func _on_dialogue_ended(_resource: DialogueResource):
	dialogueActive = false
