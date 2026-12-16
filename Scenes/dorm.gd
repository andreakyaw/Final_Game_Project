extends Node2D

@export var dialogue: DialogueResource

# Called when the node enters the scene tree for the first time.
func _ready():
	if SceneChange.scene == 1:
		$Start.hide()
		$HUD.show()
		return
	$HUD.hide()

	#if they havent reached the interveiw yet
	DialogueManager.show_dialogue_balloon_scene(
		"res://balloon.tscn",
		dialogue,
		"start")
    
	#wait for the dialogue to finish
	await DialogueManager.dialogue_ended
	$Start.hide()
	$HUD.show()
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
