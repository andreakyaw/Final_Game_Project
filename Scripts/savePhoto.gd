extends Control

var pendingPhoto: Image
var pendingCount: int
@onready var photo = $"photo"
@onready var id = $"id"
@onready var situation = $"situation"
@onready var save:Button = $"save"
@onready var cancel:Button = $"cancel"


var dialogueActive: bool = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	add_to_group("ui")
	
	DialogueManager.dialogue_started.connect(_on_dialogue_started)
	DialogueManager.dialogue_ended.connect(_on_dialogue_ended)
	
	self.visible = false
	save.pressed.connect(savePhto)
	cancel.pressed.connect(cancelPhoto)


func showPhoto(croppedImg: Image,ssCount, cameraDeets: Node) -> void:
	self.visible = true
	pendingPhoto = croppedImg
	pendingCount = ssCount
	
	if(cameraDeets != null):
		id.text= str(cameraDeets.id)
		situation.text = str(cameraDeets.headline)
	else:
		id.text = "Nothing interesting"
		situation.text = "Nothing"
		
	photo.texture = ImageTexture.create_from_image(croppedImg)
	


func savePhto():
	pendingPhoto.save_png("user://screenshots/ss" + str(pendingCount) + ".png")
	PhotoAlbum.addPhoto(pendingPhoto)
	pendingCount += 1
	self.visible = false

func cancelPhoto():
	self.visible= false

func _on_dialogue_started(_resource: DialogueResource) -> void:
	dialogueActive = true

func _on_dialogue_ended(_resource: DialogueResource) -> void:
	dialogueActive = false
		
func uiInWay() -> bool:
	for ui in get_tree().get_nodes_in_group("ui"):
		if ui != self and ui.visible:
			return false

	return dialogueActive
