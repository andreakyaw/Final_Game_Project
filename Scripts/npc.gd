extends Node

#in theory, if it's photographable it will say photographable = true, id = 'RA', headline: "RA being an RA."
#something like that for people. 

@export var photographabl: bool
@export var id: String
@export var headline: String
@export var photoTriggeredDialogue: String
@export var objectType: String = "npc"
@export var spriteFrames: SpriteFrames
@export var staticSprite: Texture2D


@onready var animatedSprite2D: AnimatedSprite2D = $AnimatedSprite2D
@onready var sprite2D: Sprite2D = $Sprite2D



var dialogueResource: DialogueResource



func _ready() -> void:
	add_to_group("photographable")

	#we input what text we want to see and put it into the dialogueResource
	dialogueResource = DialogueManager.create_resource_from_text(
	"~ " + id + "\n" + photoTriggeredDialogue
)
	
	if spriteFrames == null:
		sprite2D.texture = staticSprite
		sprite2D.scale = Vector2(0.123, 0.123)
		sprite2D.texture = staticSprite
		
	
	else:
		animatedSprite2D.sprite_frames = spriteFrames

		if spriteFrames.has_animation("idle"):
			animatedSprite2D.play("idle")


	
func photoReaction():
	DialogueManager.show_dialogue_balloon_scene(
		"res://balloon.tscn",
		dialogueResource,
		id
	)




#function on how they react being photographed
