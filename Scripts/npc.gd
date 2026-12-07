extends Node

#in theory, if it's photographable it will say photographable = true, id = 'RA', headline: "RA being an RA."
#something like that for people. 

@export var photographabl: bool
@export var id: String
@export var headline: String
@export var photoTriggeredDialogue: String
@export var objectType: String = "npc"
@export var spriteFrames: SpriteFrames


@onready var animatedSprite2D: AnimatedSprite2D = $AnimatedSprite2D



func _ready() -> void:
	add_to_group("photographable")

	if spriteFrames:
		animatedSprite2D.sprite_frames = spriteFrames

		if spriteFrames.has_animation("idle"):
			animatedSprite2D.play("idle")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



#function on how they react being photographed
