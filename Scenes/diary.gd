extends Area2D

@export var dialogue_resource: DialogueResource

var reading = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !TimeManager.canReadDiary:
		return
		
	var nearby = false
	for body in get_overlapping_bodies():
		if body.name == "Gaby":
			nearby = true #checks if Gaby is near
	$Label.visible = nearby and not reading #shows the interaction
	if nearby and not reading:
		#IMPORTANT: uses dialogue display, and dialogue file
		if Input.is_action_just_pressed("inspect"):
			reading = true
			DialogueManager.show_dialogue_balloon_scene(
				"res://balloon.tscn",
				dialogue_resource,
				"start"
			)
			
			await DialogueManager.dialogue_ended
			reading = false

func _on_diary_pressed():
	if TimeManager.canReadDiary:
		self.reading = true
		DialogueManager.show_dialogue_balloon_scene(
			"res://balloon.tscn",
			self.dialogue_resource,
			"start"
		)
		await DialogueManager.dialogue_ended
		self.reading = false
