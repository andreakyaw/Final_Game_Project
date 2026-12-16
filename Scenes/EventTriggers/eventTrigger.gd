extends Area2D

var nearby = false
var dialogueActive = false
#place the dialogue file for the clue
@export var dialogue_resource: DialogueResource
#elect which dialogue to display
@export var dialogue_title: String
var inspecting = false

@export var Gaby : CharacterBody2D

# Called when the node enters the scene tree for the first time.
func _ready():
	$Label.hide()
	$Label.add_to_group("photographable")
	body_entered.connect(on_body_entered)
	body_exited.connect(on_body_exited)
	DialogueManager.dialogue_started.connect(_on_dialogue_started)
	DialogueManager.dialogue_ended.connect(_on_dialogue_ended)
		
func on_body_entered(body):
	if body.name == "Gaby":
		nearby = true
		if not dialogueActive: #don't show label if there is dialogue presently playing
			$Label.show()
			
func on_body_exited(body):
	if body.name == "Gaby":
		nearby = false
		$Label.hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if dialogueActive: #if active just ignore this process altogether
		$Label.hide() #KEEP HIDING. SHAME SSHAME
		return
		
		#AHHHHHHHHHH in summary if an active inspection is on, DONT play dialogue
	if nearby and Input.is_action_just_pressed("inspect") and not inspecting and DialogueVariables.sceneStart:
		if dialogue_resource == null:
			return
		DialogueVariables.dialogueLocked = true
		Gaby.canMove = false #can't move during this scene
		inspecting = true
		$Label.hide()
		#dialogue using our custom balloon
		DialogueManager.show_dialogue_balloon_scene(
			"res://balloon.tscn",
			dialogue_resource,
			dialogue_title
		)
		#wait for dialogue to ffinih
		await DialogueManager.dialogue_ended
		DialogueVariables.sceneStart = false
		DialogueVariables.dialogueLocked = false
		inspecting = false
		#diplay again if Gaby is near
		self.visible = false #i want it to LEAVE
		Gaby.canMove = true #permit her to move
			
			

#copying method from the camera. If other dialogue active, don't activate this balloon	
func _on_dialogue_started(_resource: DialogueResource) -> void:
	dialogueActive = true
	$Label.hide()

func _on_dialogue_ended(_resource: DialogueResource) -> void:
	dialogueActive = false
