extends Node2D

@onready var janitor = $"Janitor"
@export var janitorNoKeys : Texture2D
@onready var usb = $"Interact/USB"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	DialogueVariables.sceneStart = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if DialogueVariables.hasKeys:
		janitor.staticSprite = janitorNoKeys
		
	if DialogueVariables.hasUSB:
		usb.visible = visible
		await get_tree().create_timer(1).timeout
		usb.visible = !visible
