extends Node

#in theory, if it's photographable it will say photographable = true, id = 'RA', headline: "RA being an RA."
#something like that for people. 

@export var photographabl: bool
@export var id: String
@export var headline: String
@export var photoTriggeredDialogue: String
@export var objectType: String = "npc"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("photographable")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



#function on how they react being photographed
