extends Node

#in theory, if it's photographable it will say photographable = true, id = 'RA', headline: "RA being an RA."
#something like that for people. 

@export var photographabl: bool
@export var id: String
@export var headline: String
@export var photoTriggeredDialogue: String
@export var objectType: String = "npc"
@export var spriteFrames: SpriteFrames
@export var staticSprite: Texture2D:
	set(value):
			staticSprite = value
			if is_node_ready() and sprite2D:
				sprite2D.texture = value


@onready var animatedSprite2D: AnimatedSprite2D = $AnimatedSprite2D
@onready var sprite2D: Sprite2D = $Sprite2D



var dialogueResource: DialogueResource



func _ready() -> void:
	if photographabl:
		add_to_group("photographable")

	#we input what text we want to see and put it into the dialogueResource
	dialogueResource = DialogueManager.create_resource_from_text(
	"~ start\n" + id + ": " + photoTriggeredDialogue

)
	
	if spriteFrames == null:
		sprite2D.texture = staticSprite
		
	
	else:
		animatedSprite2D.sprite_frames = spriteFrames

		if spriteFrames.has_animation("idle"):
			animatedSprite2D.play("idle")


	
func photoReaction():
	DialogueManager.show_dialogue_balloon_scene(
		"res://balloon.tscn",
		dialogueResource, 
		"start"
	)




#function on how they react being photographed
