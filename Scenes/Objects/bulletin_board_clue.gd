extends Area2D

var nearby = false
var dialogueActive = false
#place the dialogue file for the clue
@export var dialogue_resource: DialogueResource
#elect which dialogue to display
@export var dialogue_title: String
var inspecting = false



@export var photographabl: bool
@export var id: String
@export var headline: String
@export var photoTriggeredDialogue: String
@export var objectType: String = "object"


var dialogueResource: DialogueResource

# Called when the node enters the scene tree for the first time.
func _ready():
	if photographabl:
		add_to_group("photographable")
	
	$Label.hide()
	$Label.add_to_group("photographable")
	
	body_entered.connect(on_body_entered)
	body_exited.connect(on_body_exited)
	DialogueManager.dialogue_started.connect(_on_dialogue_started)
	DialogueManager.dialogue_ended.connect(_on_dialogue_ended)
	
		#we input what text we want to see and put it into the dialogueResource
	dialogueResource = DialogueManager.create_resource_from_text("~ start\n" + photoTriggeredDialogue)
	
	
		
func on_body_entered(body):
	if body.name == "Gaby":
		nearby = true
		if not dialogueActive and not DialogueVariables.sceneStart: #don't show label if there is dialogue presently playing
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
		
		#check for if gaby is already interacting with objects
	#if nearby and not DialogueVariables.sceneStart:
	#	$Label.show()
		#AHHHHHHHHHH in summary if an active inspection is on, DONT play dialogue
	if nearby and Input.is_action_just_pressed("inspect") and not inspecting and not DialogueVariables.dialogueLocked and not DialogueVariables.sceneStart:
		if dialogue_resource == null:
			return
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
		DialogueVariables.dialogueLocked = false
		inspecting = false
		#diplay again if Gaby is near
		if nearby:
			$Label.show()

#copying method from the camera. If other dialogue active, don't activate this balloon	
func _on_dialogue_started(_resource: DialogueResource) -> void:
	dialogueActive = true
	$Label.hide()

func _on_dialogue_ended(_resource: DialogueResource) -> void:
	dialogueActive = false
	
func photoReaction():
	DialogueManager.show_dialogue_balloon_scene(
		"res://balloon.tscn",
		dialogueResource,
		"start"
	)
